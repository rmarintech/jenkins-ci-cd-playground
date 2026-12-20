package com.rubenmarin.jenkinsplayground.controller;

import org.junit.jupiter.api.Test;

import org.junit.jupiter.api.Assertions;

class HelloControllerTest {

    @Test
    void shouldReturnHelloMessage() {
        HelloController controller = new HelloController();
        String response = controller.hello();
        Assertions.assertEquals("Incorrect message", response);
    }
}