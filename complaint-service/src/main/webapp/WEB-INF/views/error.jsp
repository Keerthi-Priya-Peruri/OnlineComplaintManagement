<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Complaint Management System</title>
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

        .error-container {
            background: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            max-width: 500px;
            width: 90%;
            text-align: center;
        }

        .error-icon {
            font-size: 4rem;
            margin-bottom: 1.5rem;
            color: #e53e3e;
        }

        .error-title {
            color: #4a5568;
            font-size: 2rem;
            margin-bottom: 1rem;
            font-weight: 600;
        }

        .error-message {
            color: #718096;
            font-size: 1.1rem;
            margin-bottom: 2rem;
            line-height: 1.6;
        }

        .error-details {
            background: #f7fafc;
            border-left: 4px solid #e53e3e;
            padding: 1rem;
            margin-bottom: 2rem;
            border-radius: 0 8px 8px 0;
            text-align: left;
        }

        .error-details h3 {
            color: #4a5568;
            margin-bottom: 0.5rem;
            font-size: 1rem;
        }

        .error-details p {
            color: #718096;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
        }

        .actions {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #4a5568;
        }

        .btn-secondary:hover {
            background: #cbd5e0;
        }

        .timestamp {
            margin-top: 2rem;
            padding-top: 1.5rem;
            border-top: 1px solid #e2e8f0;
            color: #718096;
            font-size: 0.85rem;
        }

        @media (max-width: 600px) {
            .error-container {
                padding: 2rem;
                margin: 1rem;
            }

            .error-title {
                font-size: 1.5rem;
            }

            .actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">❌</div>
        
        <h1 class="error-title">
            <c:choose>
                <c:when test="${not empty error}">
                    Oops! Something went wrong
                </c:when>
                <c:otherwise>
                    Page Not Found
                </c:otherwise>
            </c:choose>
        </h1>

        <div class="error-message">
            <c:choose>
                <c:when test="${not empty error}">
                    ${error}
                </c:when>
                <c:otherwise>
                    The page you're looking for doesn't exist or has been moved.
                </c:otherwise>
            </c:choose>
        </div>

        <c:if test="${not empty requestUri || not empty timestamp}">
            <div class="error-details">
                <h3>🔍 Error Details:</h3>
                <c:if test="${not empty requestUri}">
                    <p><strong>Requested URL:</strong> ${requestUri}</p>
                </c:if>
                <c:if test="${not empty timestamp}">
                    <p><strong>Time:</strong> 
                        <script>
                            document.write(new Date(${timestamp}).toLocaleString());
                        </script>
                    </p>
                </c:if>
                <p><strong>What can you do?</strong></p>
                <ul style="margin-left: 1.5rem; color: #718096;">
                    <li>Check the URL for typos</li>
                    <li>Go back to the previous page</li>
                    <li>Try accessing the dashboard</li>
                    <li>Contact support if the problem persists</li>
                </ul>
            </div>
        </c:if>

        <div class="actions">
            <button onclick="history.back()" class="btn btn-secondary">
                ← Go Back
            </button>
            <a href="/dashboard" class="btn btn-primary">
                Dashboard
            </a>
            <a href="/" class="btn btn-secondary">
                Home
            </a>
        </div>

        <c:if test="${not empty timestamp}">
            <div class="timestamp">
                Error occurred at: 
                <script>
                    document.write(new Date(${timestamp}).toLocaleString());
                </script>
            </div>
        </c:if>
    </div>

    <script>
        // Auto-redirect after 30 seconds if no user interaction
        let redirectTimer;
        
        function startRedirectTimer() {
            redirectTimer = setTimeout(() => {
                window.location.href = '/dashboard';
            }, 30000);
        }

        function resetRedirectTimer() {
            clearTimeout(redirectTimer);
            startRedirectTimer();
        }

        // Start timer on page load
        window.onload = startRedirectTimer;

        // Reset timer on any user interaction
        document.addEventListener('click', resetRedirectTimer);
        document.addEventListener('keypress', resetRedirectTimer);
        document.addEventListener('mousemove', resetRedirectTimer);
    </script>
</body>
</html>