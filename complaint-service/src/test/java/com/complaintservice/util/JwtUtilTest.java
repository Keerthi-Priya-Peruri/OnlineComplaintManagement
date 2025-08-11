package com.complaintservice.util;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test class for JwtUtil functionality
 */
class JwtUtilTest {

    private JwtUtil jwtUtil;
    private SecretKey secretKey;
    private String testSecret = "test_secret_key_for_unit_tests_at_least_256_bits_long";

    @BeforeEach
    void setUp() {
        jwtUtil = new JwtUtil(testSecret);
        secretKey = Keys.hmacShaKeyFor(testSecret.getBytes(StandardCharsets.UTF_8));
    }

    @Test
    void testValidTokenValidation() throws Exception {
        // Create a valid test token
        String token = Jwts.builder()
                .setSubject("test@example.com")
                .claim("userId", 1L)
                .claim("name", "Test User")
                .claim("roles", List.of("CITIZEN"))
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + 3600000)) // 1 hour
                .signWith(secretKey)
                .compact();

        // Validate token and extract claims
        Claims claims = jwtUtil.validateTokenAndGetClaims(token);

        assertNotNull(claims);
        assertEquals("test@example.com", claims.getSubject());
        assertEquals(1L, jwtUtil.extractUserId(claims));
        assertEquals("Test User", jwtUtil.extractName(claims));
        assertEquals(List.of("CITIZEN"), jwtUtil.extractRoles(claims));
    }

    @Test
    void testExpiredTokenValidation() {
        // Create an expired token
        String expiredToken = Jwts.builder()
                .setSubject("test@example.com")
                .claim("userId", 1L)
                .claim("name", "Test User")
                .claim("roles", List.of("CITIZEN"))
                .setIssuedAt(new Date(System.currentTimeMillis() - 7200000)) // 2 hours ago
                .setExpiration(new Date(System.currentTimeMillis() - 3600000)) // 1 hour ago
                .signWith(secretKey)
                .compact();

        // Should throw exception for expired token
        assertThrows(JwtUtil.JwtValidationException.class, () -> {
            jwtUtil.validateTokenAndGetClaims(expiredToken);
        });
    }

    @Test
    void testInvalidSignatureValidation() {
        // Create token with different secret
        SecretKey wrongKey = Keys.hmacShaKeyFor("wrong_secret_key_for_testing_purposes_at_least_256_bits".getBytes(StandardCharsets.UTF_8));
        String invalidToken = Jwts.builder()
                .setSubject("test@example.com")
                .claim("userId", 1L)
                .claim("name", "Test User")
                .claim("roles", List.of("CITIZEN"))
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + 3600000))
                .signWith(wrongKey)
                .compact();

        // Should throw exception for invalid signature
        assertThrows(JwtUtil.JwtValidationException.class, () -> {
            jwtUtil.validateTokenAndGetClaims(invalidToken);
        });
    }

    @Test
    void testMissingClaimsValidation() throws Exception {
        // Create token without required claims
        String tokenWithoutUserId = Jwts.builder()
                .setSubject("test@example.com")
                .claim("name", "Test User")
                .claim("roles", List.of("CITIZEN"))
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + 3600000))
                .signWith(secretKey)
                .compact();

        Claims claims = jwtUtil.validateTokenAndGetClaims(tokenWithoutUserId);

        // Should throw exception when trying to extract missing userId
        assertThrows(JwtUtil.JwtValidationException.class, () -> {
            jwtUtil.extractUserId(claims);
        });
    }

    @Test
    void testRoleChecking() throws Exception {
        // Create token with multiple roles
        String token = Jwts.builder()
                .setSubject("admin@example.com")
                .claim("userId", 2L)
                .claim("name", "Admin User")
                .claim("roles", List.of("ADMIN", "STAFF"))
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + 3600000))
                .signWith(secretKey)
                .compact();

        Claims claims = jwtUtil.validateTokenAndGetClaims(token);
        List<String> roles = jwtUtil.extractRoles(claims);

        assertTrue(jwtUtil.hasRole(roles, "ADMIN"));
        assertTrue(jwtUtil.hasRole(roles, "STAFF"));
        assertFalse(jwtUtil.hasRole(roles, "CITIZEN"));
    }

    @Test
    void testSingleRoleAsString() throws Exception {
        // Create token with single role as string instead of list
        String token = Jwts.builder()
                .setSubject("staff@example.com")
                .claim("userId", 3L)
                .claim("name", "Staff User")
                .claim("roles", "STAFF") // Single role as string
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + 3600000))
                .signWith(secretKey)
                .compact();

        Claims claims = jwtUtil.validateTokenAndGetClaims(token);
        List<String> roles = jwtUtil.extractRoles(claims);

        assertEquals(List.of("STAFF"), roles);
        assertTrue(jwtUtil.hasRole(roles, "STAFF"));
    }
}