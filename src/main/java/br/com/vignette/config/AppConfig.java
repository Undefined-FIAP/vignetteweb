package br.com.vignette.config;

public final class AppConfig {
    private AppConfig() { }

    public static boolean isAws() {
        String mode = System.getenv("APP_MODE");
        if (mode == null || mode.trim().isEmpty()) {
            throw new IllegalStateException("Configure APP_MODE=aws ou APP_MODE=mock. Inicie com run-local.ps1 para carregar o .env.");
        }
        if ("mock".equalsIgnoreCase(mode.trim())) return false;
        if ("aws".equalsIgnoreCase(mode.trim())) return true;
        throw new IllegalStateException("APP_MODE deve ser mock ou aws.");
    }

    public static String required(String name) {
        String value = System.getenv(name);
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalStateException("Configure " + name + " no ambiente.");
        }
        return value.trim();
    }

    public static String optional(String name) {
        String value = System.getenv(name);
        return value == null ? "" : value.trim();
    }
}
