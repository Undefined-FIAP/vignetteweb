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
            throw new AuthException("A senha não atende aos requisitos de segurança. Tente uma senha diferente.");
        } catch (CognitoIdentityProviderException exception) {
            logFailure("cadastro", exception);
            throw new AuthException(registrationErrorMessage(errorCode(exception)));
        } catch (SdkClientException exception) {
            LOGGER.log(Level.WARNING, "Falha de conexão no cadastro", exception);
            throw new AuthException("Não foi possível concluir o cadastro agora. Tente novamente mais tarde.");
        }
    }

    private String registrationErrorMessage(String code) {
        if ("InvalidParameterException".equals(code)) {
            return "Confira os dados informados e tente novamente.";
        }
        if ("CodeDeliveryFailureException".equals(code)) {
            return "Não foi possível enviar o código de confirmação. Tente novamente mais tarde.";
        }
        if ("LimitExceededException".equals(code) || "TooManyRequestsException".equals(code)) {
            return "Muitas tentativas de cadastro. Aguarde um pouco e tente novamente.";
        }
        return "Não foi possível concluir o cadastro agora. Tente novamente mais tarde.";
    }

    private String errorCode(CognitoIdentityProviderException exception) {
        return exception.awsErrorDetails() == null
                ? exception.getClass().getSimpleName() : exception.awsErrorDetails().errorCode();
    }

    private void logFailure(String operation, CognitoIdentityProviderException exception) {
        LOGGER.log(Level.WARNING, "Falha no {0}: code={1}, status={2}, requestId={3}",
                new Object[] {operation, errorCode(exception), exception.statusCode(), exception.requestId()});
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
            logFailure("confirmação", exception);
            throw new AuthException("Não foi possível confirmar a conta agora. Tente novamente mais tarde.");
        } catch (SdkClientException exception) {
            LOGGER.log(Level.WARNING, "Falha de conexão na confirmação", exception);
            throw new AuthException("Não foi possível confirmar a conta agora. Tente novamente mais tarde.");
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
                throw new AuthException("Não foi possível concluir o acesso agora. Tente novamente mais tarde.");
            }
        } catch (UserNotConfirmedException exception) {
            throw new AuthException("Confirme seu e-mail antes de entrar.");
        } catch (NotAuthorizedException | UserNotFoundException exception) {
            throw new AuthException("E-mail ou senha inválidos.");
        } catch (CognitoIdentityProviderException exception) {
            logFailure("login", exception);
            throw new AuthException("Não foi possível entrar agora. Tente novamente mais tarde.");
        } catch (SdkClientException exception) {
            LOGGER.log(Level.WARNING, "Falha de conexão no login", exception);
            throw new AuthException("Não foi possível entrar agora. Tente novamente mais tarde.");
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
