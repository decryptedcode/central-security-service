package com.avinta.central_security_service.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api/users")
public class UserController {


    @GetMapping("/welcome")
    public String welcome() {
        return "Welcome to the User API";
    }

}
