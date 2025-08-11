package com.complaintservice.exception;

import com.complaintservice.util.JwtUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;

/**
 * Global exception handler for the application
 */
@ControllerAdvice
public class GlobalExceptionHandler {

    private static final Logger logger = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    /**
     * Handle JWT validation exceptions
     */
    @ExceptionHandler(JwtUtil.JwtValidationException.class)
    public String handleJwtValidationException(JwtUtil.JwtValidationException e, 
                                             RedirectAttributes redirectAttributes) {
        logger.warn("JWT validation error: {}", e.getMessage());
        redirectAttributes.addFlashAttribute("error", "Authentication failed: " + e.getMessage());
        return "redirect:/";
    }

    /**
     * Handle illegal argument exceptions (business logic errors)
     */
    @ExceptionHandler(IllegalArgumentException.class)
    public String handleIllegalArgumentException(IllegalArgumentException e,
                                                HttpServletRequest request,
                                                RedirectAttributes redirectAttributes) {
        logger.warn("Business logic error: {}", e.getMessage());
        
        String referer = request.getHeader("Referer");
        if (referer != null && referer.contains("/complaints/")) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:" + referer.substring(referer.indexOf("/complaints/"));
        }
        
        redirectAttributes.addFlashAttribute("error", e.getMessage());
        return "redirect:/dashboard";
    }

    /**
     * Handle general exceptions
     */
    @ExceptionHandler(Exception.class)
    @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
    public String handleGeneralException(Exception e, Model model, HttpServletRequest request) {
        logger.error("Unexpected error occurred: {}", e.getMessage(), e);
        
        model.addAttribute("error", "An unexpected error occurred. Please try again.");
        model.addAttribute("requestUri", request.getRequestURI());
        model.addAttribute("timestamp", System.currentTimeMillis());
        
        return "error";
    }

    /**
     * Handle 404 errors
     */
    @ExceptionHandler(org.springframework.web.servlet.NoHandlerFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public String handleNotFound(Model model, HttpServletRequest request) {
        logger.warn("Page not found: {}", request.getRequestURI());
        
        model.addAttribute("error", "Page not found");
        model.addAttribute("requestUri", request.getRequestURI());
        model.addAttribute("timestamp", System.currentTimeMillis());
        
        return "error";
    }
}