package br.com.vignette.services;

public interface AuthProvider {
    boolean register(String email, String password);

    void confirm(String email, String code);

    void login(String email, String password);
}
