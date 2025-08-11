package com.complaintservice.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

/**
 * Interceptor to protect routes and ensure user authentication via session
 */
@Component
public class SessionInterceptor implements HandlerInterceptor {

    private static final Logger logger = LoggerFactory.getLogger(SessionInterceptor.class);

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String requestURI = request.getRequestURI();
        String method = request.getMethod();
        
        logger.debug("SessionInterceptor: {} {}", method, requestURI);

        // Allow access to token entry page and session creation
        if (requestURI.equals("/") || 
            requestURI.equals("/session/token") ||
            requestURI.startsWith("/error") ||
            requestURI.startsWith("/static/") ||
            requestURI.startsWith("/css/") ||
            requestURI.startsWith("/js/") ||
            requestURI.startsWith("/images/")) {
            return true;
        }

        // Check if user is authenticated (has valid session)
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            logger.debug("No valid session found, redirecting to token entry page");
            response.sendRedirect("/");
            return false;
        }

        // Add user information to request attributes for JSP access
        request.setAttribute("userId", session.getAttribute("userId"));
        request.setAttribute("userEmail", session.getAttribute("userEmail"));
        request.setAttribute("userName", session.getAttribute("userName"));
        request.setAttribute("userRoles", session.getAttribute("userRoles"));

        logger.debug("Session valid for user: {}", session.getAttribute("userEmail"));
        return true;
    }
}