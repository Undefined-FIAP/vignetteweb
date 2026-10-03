package br.com.vignette.services.auth;

import br.com.vignette.services.AuthProvider;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Simple in-memory provider for APP_MODE=mock.
 */
public class LocalAuthProvider implements AuthProvider {
    private final Map<String, LocalUser> users = new ConcurrentHashMap<String, LocalUser>();

    @Override
    public boolean register(String email, String password) {
        String normalizedEmail = email.toLowerCase();
        if (users.putIfAbsent(normalizedEmail,
                new LocalUser(hash(password))) != null) {
            throw new AuthException("Este e-mail já está cadastrado.");
        }
        return true;
    }

    @Override
    public void confirm(String email, String code) {
        // Mock accounts are active immediately.
    }

    @Override
    public void login(String email, String password) {
        String normalizedEmail = email.toLowerCase();
        LocalUser user = users.get(normalizedEmail);
        if (user == null || !user.passwordHash.equals(hash(password))) {
            throw new AuthException("E-mail ou senha inválidos.");
        }
    }

    private String hash(String value) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] bytes = digest.digest(value.getBytes(StandardCharsets.UTF_8));
            StringBuilder result = new StringBuilder();
            for (byte current : bytes) {
                result.append(String.format("%02x", current));
            }
            return result.toString();
        } catch (NoSuchAlgorithmException exception) {
            throw new IllegalStateException("Não foi possível preparar a autenticação local.", exception);
        }
    }

    private static class LocalUser {
        private final String passwordHash;

        private LocalUser(String passwordHash) {
            this.passwordHash = passwordHash;
        }
    }
}
