package com.example;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;

class AppTest {
    @Test
    void shouldSayHello() {
        assertEquals("Bonjour Java", App.greeting("Java"));
    }

    @Test
    void shouldDivideIntegers() {
        assertEquals(5, App.divide(10, 2));
        assertEquals(-3, App.divide(-7, 2));
    }

    @Test
    void shouldRejectZeroDivisor() {
        assertThrows(IllegalArgumentException.class, () -> App.divide(10, 0));
    }

    @Test
    void shouldRunDemo() {
        assertDoesNotThrow(() -> App.main(new String[0]));
    }
}
