package br.com.vignette.services.auth;

import br.com.vignette.config.AppConfig;
import br.com.vignette.services.AuthProvider;
import software.amazon.awssdk.auth.credentials.AnonymousCredentialsProvider;
import software.amazon.awssdk.core.exception.SdkClientException;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.cognitoidentityprovider.CognitoIdentityProviderClient;
import software.amazon.awssdk.services.cognitoidentityprovider.model.*;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

public class CognitoAuthProvider implements AuthProvider {
    private static final Logger LOGGER = Logger.getLogger(CognitoAuthProvider.class.getName());
    private final String clientId = AppConfig.required("COGNITO_APP_CLIENT_ID");
    private final String clientSecret = AppConfig.required("COGNITO_APP_CLIENT_SECRET");
    private final CognitoIdentityProviderClient client = CognitoIdentityProviderClient.builder()
            .region(Region.of(AppConfig.required("AWS_REGION")))
            .credentialsProvider(AnonymousCredentialsProvider.create())
            .build();

    @Override
    public boolean register(String email, String password) {
        try {
            SignUpResponse result = client.signUp(SignUpRequest.builder()
                    .clientId(clientId).secretHash(secretHash(email))
                    .username(email).password(password)
                    .userAttributes(AttributeType.builder().name("email").value(email).build())
                    .build());
            return Boolean.TRUE.equals(result.userConfirmed());
        } catch (UsernameExistsException exception) {
            throw new AuthException("Este e-mail já está cadastrado.");
        } catch (InvalidPasswordException exception) {
            throw new AuthException("A senha não atende às regras configuradas no Cognito.");
        } catch (CognitoIdentityProviderException exception) {
            String code = exception.awsErrorDetails() == null
                    ? exception.getClass().getSimpleName() : exception.awsErrorDetails().errorCode();
            LOGGER.log(Level.WARNING, "Falha no cadastro Cognito: code={0}, status={1}, requestId={2}",
                    new Object[] {code, exception.statusCode(), exception.requestId()});
            throw new AuthException(registrationErrorMessage(code, exception));
        } catch (SdkClientException exception) {
            throw new AuthException("Não foi possível conectar ao Cognito. Tente novamente.");
        }
    }

    private String registrationErrorMessage(String code, CognitoIdentityProviderException exception) {
        if ("NotAuthorizedException".equals(code)) {
            String detail = exception.awsErrorDetails() == null ? "" : exception.awsErrorDetails().errorMessage();
            String normalizedDetail = detail == null ? "" : detail.toLowerCase(Locale.ROOT);
            if (normalizedDetail.contains("signup is not permitted")) {
                return "O grupo de usuários não permite cadastro pelos próprios usuários. Habilite a inscrição automática no Cognito.";
            }
            if (normalizedDetail.contains("secret hash")) {
                return "O Cognito rejeitou o segredo do cliente. Confira se COGNITO_APP_CLIENT_ID e COGNITO_APP_CLIENT_SECRET pertencem ao mesmo cliente.";
            }
            return "Cadastro não autorizado pelo Cognito. Confira se a inscrição pelos próprios usuários está habilitada e se o ID e o segredo pertencem ao mesmo cliente.";
        }
        if ("ResourceNotFoundException".equals(code)) {
            return "Cliente Cognito não encontrado na região configurada. Confira AWS_REGION e COGNITO_APP_CLIENT_ID.";
        }
        if ("InvalidParameterException".equals(code)) {
            return "O Cognito rejeitou os dados ou a configuração do cadastro. Confira os atributos obrigatórios e as opções de login do grupo de usuários.";
        }
        if ("CodeDeliveryFailureException".equals(code)) {
            return "O Cognito não conseguiu enviar o código de confirmação. Confira a configuração de e-mail do grupo de usuários.";
        }
        if ("InvalidLambdaResponseException".equals(code) || "UnexpectedLambdaException".equals(code)
                || "UserLambdaValidationException".equals(code)) {
            return "Um gatilho Lambda do Cognito impediu o cadastro. Confira os gatilhos do grupo de usuários.";
        }
        if ("ForbiddenException".equals(code)) {
            return "O cadastro foi bloqueado pela proteção do Cognito. Confira as regras do AWS WAF.";
        }
        if ("LimitExceededException".equals(code) || "TooManyRequestsException".equals(code)) {
            return "Muitas tentativas de cadastro. Aguarde um pouco e tente novamente.";
        }
        return "Não foi possível criar a conta no Cognito (" + code + "). Informe esse código ao administrador.";
    }

    @Override
    public void confirm(String email, String code) {
        try {
            client.confirmSignUp(ConfirmSignUpRequest.builder()
                    .clientId(clientId).secretHash(secretHash(email))
                    .username(email).confirmationCode(code).build());
        } catch (CodeMismatchException | ExpiredCodeException exception) {
            throw new AuthException("Código inválido ou expirado.");
        } catch (CognitoIdentityProviderException exception) {
            throw new AuthException("Não foi possível confirmar a conta no Cognito.");
        } catch (SdkClientException exception) {
            throw new AuthException("Não foi possível conectar ao Cognito. Tente novamente.");
        }
    }

    @Override
    public void login(String email, String password) {
        try {
            Map<String, String> params = new HashMap<String, String>();
            params.put("USERNAME", email);
            params.put("PASSWORD", password);
            params.put("SECRET_HASH", secretHash(email));
            InitiateAuthResponse response = client.initiateAuth(InitiateAuthRequest.builder()
                    .clientId(clientId).authFlow(AuthFlowType.USER_PASSWORD_AUTH)
                    .authParameters(params).build());
            if (response.authenticationResult() == null || response.authenticationResult().accessToken() == null) {
                throw new AuthException("O Cognito solicitou uma etapa adicional de autenticação. Ajuste o grupo de usuários para login com senha sem MFA.");
            }
        } catch (UserNotConfirmedException exception) {
            throw new AuthException("Confirme seu e-mail antes de entrar.");
        } catch (NotAuthorizedException | UserNotFoundException exception) {
            throw new AuthException("E-mail ou senha inválidos.");
        } catch (CognitoIdentityProviderException exception) {
            throw new AuthException("Não foi possível entrar pelo Cognito. Confira a configuração do cliente da aplicação.");
        } catch (SdkClientException exception) {
            throw new AuthException("Não foi possível conectar ao Cognito. Tente novamente.");
        }
    }

    private String secretHash(String username) {
        try {
            Mac mac = Mac.getInstance("HmacSHA256");
            mac.init(new SecretKeySpec(clientSecret.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
            byte[] bytes = mac.doFinal((username + clientId).getBytes(StandardCharsets.UTF_8));
            return Base64.getEncoder().encodeToString(bytes);
        } catch (Exception exception) {
            throw new IllegalStateException("Não foi possível calcular SECRET_HASH.", exception);
        }
    }
}
