package com.municipality.userservice.controller;

import com.municipality.userservice.dto.JwtResponseDto;
import com.municipality.userservice.dto.LoginDto;
import com.municipality.userservice.dto.UserRegistrationDto;
import com.municipality.userservice.model.User;
import com.municipality.userservice.service.JwtService;
import com.municipality.userservice.service.UserService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/api/auth")
public class AuthController {
    
    @Autowired
    private AuthenticationManager authenticationManager;
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private JwtService jwtService;
    
    @GetMapping("/login")
    public String showLoginForm(Model model) {
        model.addAttribute("loginDto", new LoginDto());
        return "login";
    }
    
    @PostMapping("/login")
    public String login(@Valid @ModelAttribute("loginDto") LoginDto loginDto, 
                       BindingResult result, 
                       RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "login";
        }
        
        try {
            Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(loginDto.getUsername(), loginDto.getPassword())
            );
            
            SecurityContextHolder.getContext().setAuthentication(authentication);
            
            User user = userService.findByUsername(loginDto.getUsername()).orElse(null);
            if (user != null) {
                String jwt = jwtService.generateToken(user.getUsername(), user.getId(), user.getRoles());
                redirectAttributes.addFlashAttribute("message", "Login successful!");
                redirectAttributes.addFlashAttribute("token", jwt);
                return "redirect:/dashboard";
            }
            
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Invalid username or password");
            return "redirect:/api/auth/login";
        }
        
        return "redirect:/api/auth/login";
    }
    
    @GetMapping("/register")
    public String showRegistrationForm(Model model) {
        model.addAttribute("userRegistrationDto", new UserRegistrationDto());
        return "register";
    }
    
    @PostMapping("/register")
    public String register(@Valid @ModelAttribute("userRegistrationDto") UserRegistrationDto registrationDto,
                          BindingResult result,
                          RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "register";
        }
        
        try {
            User user = userService.registerUser(registrationDto);
            redirectAttributes.addFlashAttribute("message", "Registration successful! Please login.");
            return "redirect:/api/auth/login";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/api/auth/register";
        }
    }
    
    @PostMapping("/login-api")
    @ResponseBody
    public ResponseEntity<?> loginApi(@Valid @RequestBody LoginDto loginDto) {
        try {
            Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(loginDto.getUsername(), loginDto.getPassword())
            );
            
            SecurityContextHolder.getContext().setAuthentication(authentication);
            
            User user = userService.findByUsername(loginDto.getUsername()).orElse(null);
            if (user != null) {
                String jwt = jwtService.generateToken(user.getUsername(), user.getId(), user.getRoles());
                JwtResponseDto response = new JwtResponseDto(jwt, user.getId(), user.getUsername(), 
                                                           user.getEmail(), user.getFullName(), user.getRoles());
                return ResponseEntity.ok(response);
            }
            
        } catch (Exception e) {
            return ResponseEntity.badRequest().body("Invalid username or password");
        }
        
        return ResponseEntity.badRequest().body("Login failed");
    }
    
    @PostMapping("/register-api")
    @ResponseBody
    public ResponseEntity<?> registerApi(@Valid @RequestBody UserRegistrationDto registrationDto) {
        try {
            User user = userService.registerUser(registrationDto);
            return ResponseEntity.ok("User registered successfully");
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }
    }
}