package com.municipal.userservice.web;

import com.municipal.userservice.model.Role;
import com.municipal.userservice.model.User;
import com.municipal.userservice.security.JwtService;
import com.municipal.userservice.service.UserService;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.Set;

@Controller
@RequestMapping("/api/auth")
@Validated
public class AuthController {

    private final UserService userService;
    private final JwtService jwtService;
    private final PasswordEncoder passwordEncoder;

    public AuthController(UserService userService, JwtService jwtService, PasswordEncoder passwordEncoder) {
        this.userService = userService;
        this.jwtService = jwtService;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping("/login")
    public String loginPage() { return "login"; }

    @GetMapping("/register")
    public String registerPage() { return "register"; }

    @PostMapping("/register")
    @ResponseBody
    public ResponseEntity<?> register(@RequestParam @Email String email,
                                      @RequestParam @Size(min = 6) String password,
                                      @RequestParam @NotBlank String fullName,
                                      @RequestParam String phone,
                                      @RequestParam(defaultValue = "CITIZEN") String role) {
        Role selected = Role.valueOf(role.toUpperCase());
        User user = userService.register(email, password, fullName, phone, Set.of(selected));
        String token = jwtService.generateToken(user.getId(), user.getEmail(), user.getRoles());
        return ResponseEntity.ok(Map.of("token", token, "userId", user.getId()));
    }

    @PostMapping("/login")
    @ResponseBody
    public ResponseEntity<?> login(@RequestParam @Email String email,
                                   @RequestParam String password) {
        return userService.findByEmail(email)
                .filter(u -> passwordEncoder.matches(password, u.getPassword()))
                .map(u -> ResponseEntity.ok(Map.of(
                        "token", jwtService.generateToken(u.getId(), u.getEmail(), u.getRoles()),
                        "userId", u.getId()
                )))
                .orElse(ResponseEntity.status(401).body(Map.of("error", "Invalid credentials")));
    }
}