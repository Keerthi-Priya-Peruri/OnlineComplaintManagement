<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Server Error - Department Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error-container {
            text-align: center;
            color: white;
            max-width: 700px;
            padding: 2rem;
        }
        .error-code {
            font-size: 8rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            margin-bottom: 1rem;
        }
        .error-message {
            font-size: 1.5rem;
            margin-bottom: 2rem;
            opacity: 0.9;
        }
        .error-description {
            font-size: 1.1rem;
            margin-bottom: 2rem;
            opacity: 0.8;
        }
        .btn-home {
            background: rgba(255,255,255,0.2);
            border: 2px solid rgba(255,255,255,0.3);
            color: white;
            padding: 0.75rem 2rem;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }
        .btn-home:hover {
            background: rgba(255,255,255,0.3);
            border-color: rgba(255,255,255,0.5);
            color: white;
            transform: translateY(-2px);
        }
        .btn-refresh {
            background: transparent;
            border: 2px solid rgba(255,255,255,0.3);
            color: white;
            padding: 0.75rem 2rem;
            font-size: 1.1rem;
            margin-left: 1rem;
            transition: all 0.3s ease;
        }
        .btn-refresh:hover {
            background: rgba(255,255,255,0.1);
            border-color: rgba(255,255,255,0.5);
            color: white;
        }
        .error-details {
            background: rgba(255,255,255,0.1);
            border-radius: 10px;
            padding: 1.5rem;
            margin: 2rem 0;
            text-align: left;
        }
        .error-details h6 {
            color: rgba(255,255,255,0.9);
            margin-bottom: 1rem;
        }
        .error-details p {
            margin-bottom: 0.5rem;
            font-family: monospace;
            font-size: 0.9rem;
        }
        .helpful-links {
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255,255,255,0.2);
        }
        .helpful-links a {
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            margin: 0 1rem;
            transition: color 0.3s ease;
        }
        .helpful-links a:hover {
            color: white;
        }
        .status-indicator {
            display: inline-block;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #ff6b6b;
            margin-right: 8px;
            animation: pulse 2s infinite;
        }
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.5; }
            100% { opacity: 1; }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-code">500</div>
        <div class="error-message">Internal Server Error</div>
        <div class="error-description">
            Something went wrong on our end. We're working to fix the issue.
        </div>
        
        <!-- Action Buttons -->
        <div class="mb-4">
            <a href="/" class="btn btn-home">
                <i class="fas fa-home me-2"></i>Go Home
            </a>
            <button type="button" class="btn btn-refresh" onclick="refreshPage()">
                <i class="fas fa-sync-alt me-2"></i>Try Again
            </button>
        </div>
        
        <!-- Error Details (for developers) -->
        <div class="error-details">
            <h6><i class="fas fa-bug me-2"></i>Error Details</h6>
            <p><strong>Error Code:</strong> 500 Internal Server Error</p>
            <p><strong>Timestamp:</strong> <span id="timestamp"></span></p>
            <p><strong>Request URL:</strong> <code id="requestedUrl"></code></p>
            <p><strong>Server Status:</strong> <span class="status-indicator"></span>Investigating</p>
        </div>
        
        <!-- Helpful Links -->
        <div class="helpful-links">
            <a href="/departments">
                <i class="fas fa-building me-1"></i>Departments
            </a>
            <a href="/staff">
                <i class="fas fa-users me-1"></i>Staff
            </a>
            <a href="/admin/dashboard">
                <i class="fas fa-tachometer-alt me-1"></i>Dashboard
            </a>
            <a href="/admin/reports">
                <i class="fas fa-chart-bar me-1"></i>Reports
            </a>
        </div>
        
        <!-- Contact Information -->
        <div class="mt-4" style="opacity: 0.7; font-size: 0.9rem;">
            <p>If this problem persists, please contact the system administrator.</p>
            <p>Error ID: <code id="errorId"></code></p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Generate error ID
        function generateErrorId() {
            return 'ERR_' + Date.now() + '_' + Math.random().toString(36).substr(2, 9).toUpperCase();
        }
        
        // Set timestamp
        document.getElementById('timestamp').textContent = new Date().toLocaleString();
        
        // Set requested URL
        document.getElementById('requestedUrl').textContent = window.location.href;
        
        // Set error ID
        document.getElementById('errorId').textContent = generateErrorId();
        
        // Refresh page functionality
        function refreshPage() {
            window.location.reload();
        }
        
        // Auto-refresh after 30 seconds (optional)
        setTimeout(() => {
            const refreshBtn = document.querySelector('.btn-refresh');
            refreshBtn.innerHTML = '<i class="fas fa-sync-alt me-2"></i>Auto-refresh in 10s';
            refreshBtn.disabled = true;
            
            let countdown = 10;
            const countdownInterval = setInterval(() => {
                countdown--;
                refreshBtn.innerHTML = `<i class="fas fa-sync-alt me-2"></i>Auto-refresh in ${countdown}s`;
                
                if (countdown <= 0) {
                    clearInterval(countdownInterval);
                    refreshPage();
                }
            }, 1000);
        }, 20000);
        
        // Add some animation on page load
        document.addEventListener('DOMContentLoaded', function() {
            const errorCode = document.querySelector('.error-code');
            const errorMessage = document.querySelector('.error-message');
            const errorDescription = document.querySelector('.error-description');
            
            // Animate elements
            errorCode.style.opacity = '0';
            errorMessage.style.opacity = '0';
            errorDescription.style.opacity = '0';
            
            setTimeout(() => {
                errorCode.style.transition = 'opacity 1s ease';
                errorCode.style.opacity = '1';
            }, 200);
            
            setTimeout(() => {
                errorMessage.style.transition = 'opacity 1s ease';
                errorMessage.style.opacity = '1';
            }, 600);
            
            setTimeout(() => {
                errorDescription.style.transition = 'opacity 1s ease';
                errorDescription.style.opacity = '1';
            }, 1000);
        });
        
        // Log error for debugging
        console.error('500 Internal Server Error occurred at:', new Date().toISOString());
        console.error('Requested URL:', window.location.href);
        console.error('User Agent:', navigator.userAgent);
    </script>
</body>
</html>