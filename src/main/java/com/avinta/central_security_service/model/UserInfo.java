package com.avinta.central_security_service.model;


public record UserInfo(
        String id,
        String username,
        String password,
        String email,
        boolean status){



    }
