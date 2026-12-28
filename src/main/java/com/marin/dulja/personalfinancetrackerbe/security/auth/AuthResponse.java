package com.marin.dulja.personalfinancetrackerbe.security.auth;

public class AuthResponse {

    private final String username;
    private final String accessToken;
    private final String refreshToken;
    private final long expiresIn;

    public AuthResponse(String username, String accessToken, String refreshToken, long expiresIn) {
        this.username = username;
        this.accessToken = accessToken;
        this.refreshToken = refreshToken;
        this.expiresIn = expiresIn;
    }

    public String getUsername() {
        return username;
    }

    public String getAccessToken() {
        return accessToken;
    }

    public String getRefreshToken() {
        return refreshToken;
    }

    public long getExpiresIn() {
        return expiresIn;
    }
}

