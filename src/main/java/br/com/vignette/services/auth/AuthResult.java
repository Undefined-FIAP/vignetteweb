package br.com.vignette.services.auth;

public class AuthResult {
    private final String email;
    private final String accessToken;

    public AuthResult(String email, String accessToken) {
        this.email = email;
        this.accessToken = accessToken;
    }

    public String getEmail() {
        return email;
    }

    public String getAccessToken() {
        return accessToken;
    }
}
