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

public class CognitoAuthProvider implements AuthProvider {
    private final String clientId = AppConfig.required("COGNITO_APP_CLIENT_ID");
    private final String clientSecret = AppConfig.required("COGNITO_APP_CLIENT_SECRET");
    private final CognitoIdentityProviderClient client = CognitoIdentityProviderClient.builder()
            .region(Region.of(AppConfig.required("AWS_REGION")))
            .credentialsProvider(AnonymousCredentialsProvider.create())
            .build();

    @Override
    public void register(String email, String password) {
        try {
            client.signUp(SignUpRequest.builder()
                    .clientId(clientId).secretHash(secretHash(email))
                    .username(email).password(password)
                    .userAttributes(AttributeType.builder().name("email").value(email).build())
                    .build());
        } catch (UsernameExistsException exception) {
            throw new AuthException("Este e-mail já está cadastrado.");
        } catch (InvalidPasswordException exception) {
            throw new AuthException("A senha não atende às regras configuradas no Cognito.");
        } catch (CognitoIdentityProviderException exception) {
            throw new AuthException("Não foi possível criar a conta no Cognito. Confira a configuração do grupo de usuários.");
        } catch (SdkClientException exception) {
            throw new AuthException("Não foi possível conectar ao Cognito. Tente novamente.");
        }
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
