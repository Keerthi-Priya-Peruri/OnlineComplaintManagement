<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Management System - Login</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #333;
        }

        .container {
            background: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            max-width: 500px;
            width: 90%;
            text-align: center;
        }

        .header {
            margin-bottom: 2rem;
        }

        .header h1 {
            color: #4a5568;
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .header p {
            color: #718096;
            font-size: 1.1rem;
        }

        .icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: #667eea;
        }

        .form-group {
            margin-bottom: 1.5rem;
            text-align: left;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #4a5568;
            font-weight: 600;
        }

        .token-input-container {
            position: relative;
        }

        .token-input {
            width: 100%;
            min-height: 120px;
            padding: 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 0.9rem;
            font-family: 'Courier New', monospace;
            resize: vertical;
            transition: border-color 0.3s ease;
        }

        .token-input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .token-toggle {
            position: absolute;
            top: 1rem;
            right: 1rem;
            background: none;
            border: none;
            color: #718096;
            cursor: pointer;
            font-size: 1.2rem;
            padding: 0.25rem;
            border-radius: 4px;
            transition: color 0.3s ease;
        }

        .token-toggle:hover {
            color: #4a5568;
        }

        .sample-text {
            font-size: 0.85rem;
            color: #718096;
            margin-top: 0.5rem;
            font-style: italic;
        }

        .instructions {
            background: #f7fafc;
            border-left: 4px solid #667eea;
            padding: 1rem;
            margin-bottom: 1.5rem;
            border-radius: 0 8px 8px 0;
        }

        .instructions h3 {
            color: #4a5568;
            margin-bottom: 0.5rem;
            font-size: 1rem;
        }

        .instructions ul {
            margin-left: 1.5rem;
            color: #718096;
        }

        .instructions li {
            margin-bottom: 0.25rem;
            font-size: 0.9rem;
        }

        .submit-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 100%;
            position: relative;
            overflow: hidden;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        .submit-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .alert {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            font-weight: 500;
        }

        .alert-error {
            background-color: #fed7d7;
            color: #c53030;
            border: 1px solid #feb2b2;
        }

        .alert-success {
            background-color: #c6f6d5;
            color: #2f855a;
            border: 1px solid #9ae6b4;
        }

        .footer {
            margin-top: 2rem;
            padding-top: 1.5rem;
            border-top: 1px solid #e2e8f0;
            color: #718096;
            font-size: 0.9rem;
        }

        @media (max-width: 600px) {
            .container {
                padding: 2rem;
                margin: 1rem;
            }

            .header h1 {
                font-size: 1.5rem;
            }

            .token-input {
                min-height: 100px;
                font-size: 0.8rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="icon">🎫</div>
            <h1>Complaint Management System</h1>
            <p>Enter your JWT token to access the system</p>
        </div>

        <!-- Error/Success Messages -->
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                ${error}
            </div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">
                ${success}
            </div>
        </c:if>

        <!-- Instructions -->
        <div class="instructions">
            <h3>🔐 Token Requirements:</h3>
            <ul>
                <li>JWT token must be HMAC-signed</li>
                <li>Must contain: userId, email (subject), name, roles</li>
                <li>Must include valid iat and exp timestamps</li>
                <li>Roles: CITIZEN, STAFF, or ADMIN</li>
            </ul>
        </div>

        <!-- Token Entry Form -->
        <form action="/session/token" method="post" id="tokenForm">
            <div class="form-group">
                <label for="token">JWT Token:</label>
                <div class="token-input-container">
                    <textarea id="token" name="token" class="token-input" 
                              placeholder="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJ1c2VyQGV4YW1wbGUuY29tIiwidXNlcklkIjoxLCJuYW1lIjoiSm9obiBEb2UiLCJyb2xlcyI6WyJDSVRJWkVOIl0sImlhdCI6MTcwMDAwMDAwMCwiZXhwIjoxNzAwMDg2NDAwfQ..."
                              required spellcheck="false"></textarea>
                    <button type="button" class="token-toggle" onclick="toggleTokenVisibility()" title="Toggle visibility">
                        👁️
                    </button>
                </div>
                <div class="sample-text">
                    Paste your Bearer JWT token here (with or without "Bearer " prefix)
                </div>
            </div>

            <button type="submit" class="submit-btn" id="submitBtn">
                Enter System
            </button>
        </form>

        <div class="footer">
            Secure authentication via JWT tokens<br>
            <small>Make sure your token is valid and not expired</small>
        </div>
    </div>

    <script>
        let isTokenVisible = false;

        function toggleTokenVisibility() {
            const tokenInput = document.getElementById('token');
            const toggleBtn = document.querySelector('.token-toggle');
            
            if (isTokenVisible) {
                tokenInput.style.filter = 'blur(4px)';
                toggleBtn.innerHTML = '👁️';
                toggleBtn.title = 'Show token';
            } else {
                tokenInput.style.filter = 'none';
                toggleBtn.innerHTML = '🙈';
                toggleBtn.title = 'Hide token';
            }
            isTokenVisible = !isTokenVisible;
        }

        // Initialize with blurred token for security
        document.addEventListener('DOMContentLoaded', function() {
            const tokenInput = document.getElementById('token');
            tokenInput.style.filter = 'blur(4px)';
        });

        // Form submission handling
        document.getElementById('tokenForm').addEventListener('submit', function(e) {
            const submitBtn = document.getElementById('submitBtn');
            const token = document.getElementById('token').value.trim();
            
            if (!token) {
                e.preventDefault();
                alert('Please enter a JWT token');
                return;
            }

            // Disable button and show loading state
            submitBtn.disabled = true;
            submitBtn.innerHTML = 'Validating Token...';
        });

        // Auto-resize textarea
        document.getElementById('token').addEventListener('input', function() {
            this.style.height = 'auto';
            this.style.height = Math.max(120, this.scrollHeight) + 'px';
        });
    </script>
</body>
</html>