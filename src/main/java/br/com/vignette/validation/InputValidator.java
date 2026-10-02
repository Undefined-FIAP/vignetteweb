package br.com.vignette.validation;

import java.util.regex.Pattern;

public final class InputValidator {
    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");

    private InputValidator() {
    }

    public static String required(String value, String field) {
        String normalized = value == null ? "" : value.trim();
        if (normalized.isEmpty()) {
            throw new ValidationException(field + " é obrigatório.");
        }
        return normalized;
    }

    public static String email(String value) {
        String email = required(value, "E-mail").toLowerCase();
        if (email.length() > 254 || !EMAIL_PATTERN.matcher(email).matches()) {
            throw new ValidationException("Informe um e-mail válido.");
        }
        return email;
    }

    public static String name(String value) {
        String name = required(value, "Nome");
        if (name.length() < 2 || name.length() > 100) {
            throw new ValidationException("O nome deve ter entre 2 e 100 caracteres.");
        }
        return name;
    }

    public static String password(String value) {
        if (value == null || value.length() < 8 || value.length() > 128) {
            throw new ValidationException("A senha deve ter entre 8 e 128 caracteres.");
        }
        return value;
    }
}
