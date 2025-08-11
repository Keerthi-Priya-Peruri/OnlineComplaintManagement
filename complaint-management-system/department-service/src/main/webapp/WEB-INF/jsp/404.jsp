<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Page Not Found - Department Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error-container {
            text-align: center;
            color: white;
            max-width: 600px;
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
        .btn-back {
            background: transparent;
            border: 2px solid rgba(255,255,255,0.3);
            color: white;
            padding: 0.75rem 2rem;
            font-size: 1.1rem;
            margin-left: 1rem;
            transition: all 0.3s ease;
        }
        .btn-back:hover {
            background: rgba(255,255,255,0.1);
            border-color: rgba(255,255,255,0.5);
            color: white;
        }
        .search-box {
            background: rgba(255,255,255,0.1);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 25px;
            padding: 0.75rem 1.5rem;
            color: white;
            margin-bottom: 2rem;
            width: 100%;
            max-width: 400px;
        }
        .search-box::placeholder {
            color: rgba(255,255,255,0.7);
        }
        .search-box:focus {
            outline: none;
            background: rgba(255,255,255,0.2);
            border-color: rgba(255,255,255,0.4);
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
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-code">404</div>
        <div class="error-message">Oops! Page Not Found</div>
        <div class="error-description">
            The page you're looking for doesn't exist or has been moved to a different location.
        </div>
        
        <!-- Search Box -->
        <div class="mb-4">
            <input type="text" class="search-box" placeholder="Search for pages..." id="searchInput">
        </div>
        
        <!-- Action Buttons -->
        <div class="mb-4">
            <a href="/" class="btn btn-home">
                <i class="fas fa-home me-2"></i>Go Home
            </a>
            <button type="button" class="btn btn-back" onclick="goBack()">
                <i class="fas fa-arrow-left me-2"></i>Go Back
            </button>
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
        
        <!-- Technical Details (for developers) -->
        <div class="mt-4" style="opacity: 0.6; font-size: 0.9rem;">
            <p>Requested URL: <code id="requestedUrl"></code></p>
            <p>Timestamp: <span id="timestamp"></span></p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Set timestamp
        document.getElementById('timestamp').textContent = new Date().toLocaleString();
        
        // Set requested URL
        document.getElementById('requestedUrl').textContent = window.location.href;
        
        // Go back functionality
        function goBack() {
            if (document.referrer) {
                window.history.back();
            } else {
                window.location.href = '/';
            }
        }
        
        // Search functionality
        document.getElementById('searchInput').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                const query = this.value.trim();
                if (query) {
                    // Redirect to search results or departments page with search
                    window.location.href = `/departments?search=${encodeURIComponent(query)}`;
                }
            }
        });
        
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
    </script>
</body>
</html>