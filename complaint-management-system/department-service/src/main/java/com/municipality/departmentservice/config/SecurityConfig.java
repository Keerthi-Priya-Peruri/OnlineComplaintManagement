package com.municipality.departmentservice.config;

import com.municipality.departmentservice.security.JwtAuthenticationFilter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

@Configuration
@EnableWebSecurity
public class SecurityConfig {
    
    @Autowired
    private JwtAuthenticationFilter jwtAuthenticationFilter;
    
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .csrf(csrf -> csrf.disable())
            .authorizeHttpRequests(authz -> authz
                // Public endpoints
                .requestMatchers("/api/departments/public/**").permitAll()
                .requestMatchers("/api/departments/categories").permitAll()
                
                // Staff endpoints - require STAFF or ADMIN role
                .requestMatchers("/api/staff/**").hasAnyRole("STAFF", "ADMIN")
                .requestMatchers("/api/departments/staff/**").hasAnyRole("STAFF", "ADMIN")
                
                // Admin endpoints - require ADMIN role
                .requestMatchers("/api/departments/admin/**").hasRole("ADMIN")
                .requestMatchers("/api/staff/admin/**").hasRole("ADMIN")
                
                // All other department endpoints require authentication
                .requestMatchers("/api/departments/**").authenticated()
                
                // JSP pages
                .requestMatchers("/departments/**").authenticated()
                .requestMatchers("/staff/**").hasAnyRole("STAFF", "ADMIN")
                .requestMatchers("/admin/**").hasRole("ADMIN")
                
                .anyRequest().authenticated()
            )
            .sessionManagement(session -> session
                .sessionCreationPolicy(SessionCreationPolicy.STATELESS)
            )
            .addFilterBefore(jwtAuthenticationFilter, UsernamePasswordAuthenticationFilter.class);
        
        return http.build();
    }
}