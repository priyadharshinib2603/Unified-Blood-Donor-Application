package com.smartblood.backend.exception;

public class RequestDeadlineExpiredException
        extends RuntimeException {

    public RequestDeadlineExpiredException(
            String message) {

        super(message);
    }
}