<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - ${errorTitle}</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .error-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .error-header {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 100%);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .error-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
        }
        .error-body {
            padding: 2rem;
        }
        .error-code {
            font-size: 6rem;
            font-weight: bold;
            color: #ff6b6b;
            text-align: center;
            margin-bottom: 1rem;
        }
        .error-message {
            font-size: 1.2rem;
            color: #666;
            text-align: center;
            margin-bottom: 2rem;
        }
        .error-details {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 2rem;
            font-family: monospace;
            font-size: 0.9rem;
        }
        .action-buttons {
            text-align: center;
        }
        .btn-custom {
            border-radius: 25px;
            padding: 0.75rem 2rem;
            margin: 0 0.5rem;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-xl-6">
                <div class="error-container">
                    <div class="error-header">
                        <div class="error-icon">
                            <i class="fas fa-exclamation-triangle"></i>
                        </div>
                        <h1 class="h3 mb-0">Oops! Something went wrong</h1>
                        <p class="mb-0">We encountered an unexpected error</p>
                    </div>
                    
                    <div class="error-body">
                        <div class="error-code">${errorCode}</div>
                        
                        <div class="error-message">
                            <c:choose>
                                <c:when test="${not empty errorMessage}">
                                    ${errorMessage}
                                </c:when>
                                <c:otherwise>
                                    An unexpected error occurred while processing your request. 
                                    Please try again or contact support if the problem persists.
                                </c:otherwise>
                            </c:choose>
                        </div>
                        
                        <c:if test="${not empty errorDetails and sessionScope.userRole == 'ADMIN'}">
                            <div class="error-details">
                                <strong>Error Details (Admin Only):</strong><br>
                                ${errorDetails}
                            </div>
                        </c:if>
                        
                        <c:if test="${not empty errorTimestamp}">
                            <div class="text-center text-muted mb-3">
                                <small>
                                    <i class="fas fa-clock me-1"></i>
                                    Error occurred at: ${errorTimestamp}
                                </small>
                            </div>
                        </c:if>
                        
                        <div class="action-buttons">
                            <a href="javascript:history.back()" class="btn btn-outline-secondary btn-custom">
                                <i class="fas fa-arrow-left me-2"></i>Go Back
                            </a>
                            
                            <a href="/" class="btn btn-primary btn-custom">
                                <i class="fas fa-home me-2"></i>Go Home
                            </a>
                            
                            <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                <a href="/admin/dashboard" class="btn btn-info btn-custom">
                                    <i class="fas fa-tachometer-alt me-2"></i>Admin Dashboard
                                </a>
                            </c:if>
                        </div>
                        
                        <div class="text-center mt-4">
                            <p class="text-muted mb-2">Need help? Contact our support team</p>
                            <div class="d-flex justify-content-center gap-3">
                                <a href="mailto:support@company.com" class="text-decoration-none">
                                    <i class="fas fa-envelope me-1"></i>Email Support
                                </a>
                                <a href="tel:+1234567890" class="text-decoration-none">
                                    <i class="fas fa-phone me-1"></i>Call Support
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Additional Help Section -->
                <div class="card mt-4 border-0 shadow-sm">
                    <div class="card-body text-center">
                        <h6 class="card-title text-muted mb-3">
                            <i class="fas fa-lightbulb me-2"></i>Quick Troubleshooting
                        </h6>
                        <div class="row text-start">
                            <div class="col-md-6">
                                <ul class="list-unstyled small">
                                    <li><i class="fas fa-check text-success me-2"></i>Check your internet connection</li>
                                    <li><i class="fas fa-check text-success me-2"></i>Clear your browser cache</li>
                                    <li><i class="fas fa-check text-success me-2"></i>Try refreshing the page</li>
                                </ul>
                            </div>
                            <div class="col-md-6">
                                <ul class="list-unstyled small">
                                    <li><i class="fas fa-check text-success me-2"></i>Use a different browser</li>
                                    <li><i class="fas fa-check text-success me-2"></i>Check if the service is down</li>
                                    <li><i class="fas fa-check text-success me-2"></i>Contact technical support</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Auto-refresh after 30 seconds if it's a temporary error
        <c:if test="${errorCode == 503 or errorCode == 502}">
        setTimeout(function() {
            location.reload();
        }, 30000);
        </c:if>
        
        // Log error to console for debugging
        console.error('Error ${errorCode}: ${errorMessage}');
        <c:if test="${not empty errorDetails}">
        console.error('Error Details:', `${errorDetails}`);
        </c:if>
        
        // Track error in analytics (if available)
        if (typeof gtag !== 'undefined') {
            gtag('event', 'exception', {
                'description': '${errorMessage}',
                'fatal': ${errorCode >= 500}
            });
        }
    </script>
</body>
</html>