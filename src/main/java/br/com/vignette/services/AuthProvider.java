package br.com.vignette.services;

import br.com.vignette.services.auth.AuthResult;

public interface AuthProvider {
    void register(String name, String email, String password);

    AuthResult login(String email, String password);
}
