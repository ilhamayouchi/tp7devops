package com.example;

import java.util.logging.Logger;

public final class App {
    private static final Logger LOG = Logger.getLogger(App.class.getName());

    private App() {
        // Classe utilitaire.
    }

    public static String greeting(String name) {
        return "Bonjour " + name;
    }

    public static int divide(int dividend, int divisor) {
        if (divisor == 0) {
            throw new IllegalArgumentException("Le diviseur doit être non nul");
        }
        return dividend / divisor;
    }

    public static void main(String[] args) {
        LOG.info(() -> greeting("Java"));
        LOG.info(() -> "10 / 2 = " + divide(10, 2));
        LOG.info("Au revoir");
    }
}
