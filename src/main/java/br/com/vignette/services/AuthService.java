package br.com.vignette.services;

import br.com.vignette.services.auth.AuthResult;
import br.com.vignette.services.auth.LocalAuthProvider;

/**
 * Facade for authentication. Replace LocalAuthProvider with the Cognito
 * provider when the AWS account properties are available.
 */
public class AuthService {
    private static final AuthProvider DEFAULT_PROVIDER = new LocalAuthProvider();
    private final AuthProvider provider;

    public AuthService() {
        this(DEFAULT_PROVIDER);
    }

    AuthService(AuthProvider provider) {
        this.provider = provider;
    }

    public void register(String name, String email, String password) {
        provider.register(name, email, password);
    }

    public AuthResult login(String email, String password) {
        return provider.login(email, password);
    }
}
