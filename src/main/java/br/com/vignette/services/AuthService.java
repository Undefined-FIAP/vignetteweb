package br.com.vignette.services;

import br.com.vignette.services.auth.LocalAuthProvider;
import br.com.vignette.services.auth.CognitoAuthProvider;
import br.com.vignette.config.AppConfig;

/**
 * Selects the mock or Cognito provider once per application process.
 */
public class AuthService {
    private static final AuthProvider DEFAULT_PROVIDER = AppConfig.isAws()
            ? new CognitoAuthProvider() : new LocalAuthProvider();
    private final AuthProvider provider;

    public AuthService() {
        this(DEFAULT_PROVIDER);
    }

    AuthService(AuthProvider provider) {
        this.provider = provider;
    }

    public boolean register(String email, String password) {
        return provider.register(email, password);
    }

    public void login(String email, String password) {
        provider.login(email, password);
    }

    public void confirm(String email, String code) {
        provider.confirm(email, code);
    }
}
