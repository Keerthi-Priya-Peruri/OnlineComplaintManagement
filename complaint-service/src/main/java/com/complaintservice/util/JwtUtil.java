package com.complaintservice.util;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.MalformedJwtException;
import io.jsonwebtoken.security.Keys;
import io.jsonwebtoken.security.SignatureException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.List;

/**
 * Utility class for JWT token validation and claims extraction
 */
@Component
public class JwtUtil {

    private static final Logger logger = LoggerFactory.getLogger(JwtUtil.class);

    private final SecretKey secretKey;

    public JwtUtil(@Value("${security.jwt.secret}") String secret) {
        this.secretKey = Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
    }

    /**
     * Validates JWT token and extracts claims
     * @param token the JWT token (without "Bearer " prefix)
     * @return Claims object containing token data
     * @throws JwtValidationException if token is invalid or expired
     */
    public Claims validateTokenAndGetClaims(String token) throws JwtValidationException {
        try {
            Claims claims = Jwts.parserBuilder()
                    .setSigningKey(secretKey)
                    .build()
                    .parseClaimsJws(token)
                    .getBody();

            // Check if token is expired
            if (claims.getExpiration().before(new Date())) {
                throw new JwtValidationException("Token has expired");
            }

            return claims;
        } catch (ExpiredJwtException e) {
            logger.warn("JWT token has expired: {}", e.getMessage());
            throw new JwtValidationException("Token has expired");
        } catch (SignatureException e) {
            logger.warn("JWT signature validation failed: {}", e.getMessage());
            throw new JwtValidationException("Invalid token signature");
        } catch (MalformedJwtException e) {
            logger.warn("JWT token is malformed: {}", e.getMessage());
            throw new JwtValidationException("Malformed token");
        } catch (Exception e) {
            logger.error("Error validating JWT token: {}", e.getMessage());
            throw new JwtValidationException("Token validation failed: " + e.getMessage());
        }
    }

    /**
     * Extract user ID from JWT claims
     * @param claims JWT claims
     * @return user ID
     * @throws JwtValidationException if userId claim is missing or invalid
     */
    public Long extractUserId(Claims claims) throws JwtValidationException {
        Object userIdClaim = claims.get("userId");
        if (userIdClaim == null) {
            throw new JwtValidationException("Token missing required claim: userId");
        }
        
        try {
            if (userIdClaim instanceof Number) {
                return ((Number) userIdClaim).longValue();
            } else if (userIdClaim instanceof String) {
                return Long.valueOf((String) userIdClaim);
            } else {
                throw new JwtValidationException("Invalid userId claim type");
            }
        } catch (NumberFormatException e) {
            throw new JwtValidationException("Invalid userId claim format");
        }
    }

    /**
     * Extract email from JWT claims (subject)
     * @param claims JWT claims
     * @return email address
     * @throws JwtValidationException if subject is missing
     */
    public String extractEmail(Claims claims) throws JwtValidationException {
        String email = claims.getSubject();
        if (email == null || email.trim().isEmpty()) {
            throw new JwtValidationException("Token missing required claim: subject (email)");
        }
        return email;
    }

    /**
     * Extract name from JWT claims
     * @param claims JWT claims
     * @return user name
     * @throws JwtValidationException if name claim is missing
     */
    public String extractName(Claims claims) throws JwtValidationException {
        String name = claims.get("name", String.class);
        if (name == null || name.trim().isEmpty()) {
            throw new JwtValidationException("Token missing required claim: name");
        }
        return name;
    }

    /**
     * Extract roles from JWT claims
     * @param claims JWT claims
     * @return list of roles
     * @throws JwtValidationException if roles claim is missing or invalid
     */
    @SuppressWarnings("unchecked")
    public List<String> extractRoles(Claims claims) throws JwtValidationException {
        Object rolesClaim = claims.get("roles");
        if (rolesClaim == null) {
            throw new JwtValidationException("Token missing required claim: roles");
        }

        try {
            if (rolesClaim instanceof List) {
                return (List<String>) rolesClaim;
            } else if (rolesClaim instanceof String) {
                return List.of((String) rolesClaim);
            } else {
                throw new JwtValidationException("Invalid roles claim type");
            }
        } catch (ClassCastException e) {
            throw new JwtValidationException("Invalid roles claim format");
        }
    }

    /**
     * Check if user has a specific role
     * @param roles list of user roles
     * @param requiredRole the role to check for
     * @return true if user has the role
     */
    public boolean hasRole(List<String> roles, String requiredRole) {
        return roles != null && roles.contains(requiredRole);
    }

    /**
     * Extract issued at timestamp
     * @param claims JWT claims
     * @return issued at date
     */
    public Date extractIssuedAt(Claims claims) {
        return claims.getIssuedAt();
    }

    /**
     * Extract expiration timestamp
     * @param claims JWT claims
     * @return expiration date
     */
    public Date extractExpiration(Claims claims) {
        return claims.getExpiration();
    }

    /**
     * Custom exception for JWT validation errors
     */
    public static class JwtValidationException extends Exception {
        public JwtValidationException(String message) {
            super(message);
        }

        public JwtValidationException(String message, Throwable cause) {
            super(message, cause);
        }
    }
}