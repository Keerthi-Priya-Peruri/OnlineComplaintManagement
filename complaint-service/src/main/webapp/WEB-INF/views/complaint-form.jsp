<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>File New Complaint - Complaint Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8fafc;
            color: #2d3748;
            line-height: 1.6;
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 1.5rem 0;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 1.8rem;
            font-weight: 600;
        }

        .nav-link {
            color: rgba(255, 255, 255, 0.9);
            text-decoration: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            transition: background 0.3s ease;
        }

        .nav-link:hover {
            background: rgba(255, 255, 255, 0.2);
            color: white;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 2rem;
        }

        .form-card {
            background: white;
            border-radius: 12px;
            padding: 2.5rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            border-left: 4px solid #667eea;
        }

        .form-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .form-header h2 {
            color: #4a5568;
            font-size: 1.8rem;
            margin-bottom: 0.5rem;
        }

        .form-header p {
            color: #718096;
            font-size: 1.1rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #4a5568;
            font-weight: 600;
            font-size: 0.95rem;
        }

        .required {
            color: #e53e3e;
        }

        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
            background: #fafafa;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            background: white;
        }

        .form-control.error {
            border-color: #e53e3e;
            background: #fef5f5;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 120px;
        }

        .form-select {
            width: 100%;
            padding: 0.75rem;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 1rem;
            background: #fafafa;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }

        .form-select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            background: white;
        }

        .error-message {
            color: #e53e3e;
            font-size: 0.85rem;
            margin-top: 0.25rem;
            display: flex;
            align-items: center;
            gap: 0.25rem;
        }

        .help-text {
            color: #718096;
            font-size: 0.85rem;
            margin-top: 0.25rem;
        }

        .form-actions {
            display: flex;
            gap: 1rem;
            justify-content: center;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid #e2e8f0;
        }

        .btn {
            padding: 0.75rem 2rem;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #4a5568;
        }

        .btn-secondary:hover {
            background: #cbd5e0;
        }

        .alert {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            font-weight: 500;
        }

        .alert-success {
            background-color: #c6f6d5;
            color: #2f855a;
            border: 1px solid #9ae6b4;
        }

        .alert-error {
            background-color: #fed7d7;
            color: #c53030;
            border: 1px solid #feb2b2;
        }

        .char-counter {
            text-align: right;
            font-size: 0.8rem;
            color: #718096;
            margin-top: 0.25rem;
        }

        .char-counter.warning {
            color: #d69e2e;
        }

        .char-counter.error {
            color: #e53e3e;
        }

        .type-descriptions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-top: 0.5rem;
        }

        .type-card {
            border: 1px solid #e2e8f0;
            border-radius: 6px;
            padding: 0.75rem;
            font-size: 0.85rem;
            transition: border-color 0.3s ease;
        }

        .type-card.selected {
            border-color: #667eea;
            background: rgba(102, 126, 234, 0.05);
        }

        .type-card h4 {
            color: #4a5568;
            margin-bottom: 0.25rem;
        }

        .type-card p {
            color: #718096;
        }

        @media (max-width: 768px) {
            .container {
                padding: 1rem;
            }

            .form-card {
                padding: 1.5rem;
            }

            .form-actions {
                flex-direction: column;
            }

            .type-descriptions {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <h1>📝 File New Complaint</h1>
            <a href="/dashboard" class="nav-link">← Back to Dashboard</a>
        </div>
    </div>

    <div class="container">
        <!-- Flash Messages -->
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <div class="form-card">
            <div class="form-header">
                <h2>Submit Your Complaint</h2>
                <p>Help us understand and resolve your issue by providing detailed information below.</p>
            </div>

            <form action="/complaints" method="post" id="complaintForm">
                <!-- Title Field -->
                <div class="form-group">
                    <label for="title">
                        Complaint Title <span class="required">*</span>
                    </label>
                    <input type="text" 
                           id="title" 
                           name="title" 
                           class="form-control ${not empty bindingResult && bindingResult.hasFieldErrors('title') ? 'error' : ''}"
                           placeholder="Brief description of your issue"
                           value="${complaintRequest.title}"
                           maxlength="100"
                           required>
                    <c:if test="${not empty bindingResult && bindingResult.hasFieldErrors('title')}">
                        <div class="error-message">
                            ⚠️ <c:forEach items="${bindingResult.getFieldErrors('title')}" var="error">${error.defaultMessage}</c:forEach>
                        </div>
                    </c:if>
                    <div class="char-counter" id="titleCounter">0/100 characters</div>
                </div>

                <!-- Type Field -->
                <div class="form-group">
                    <label for="type">
                        Complaint Type <span class="required">*</span>
                    </label>
                    <select id="type" 
                            name="type" 
                            class="form-select ${not empty bindingResult && bindingResult.hasFieldErrors('type') ? 'error' : ''}"
                            required
                            onchange="updateTypeDescription()">
                        <option value="">Select complaint type...</option>
                        <option value="WATER" ${complaintRequest.type == 'WATER' ? 'selected' : ''}>Water & Sanitation</option>
                        <option value="SANITATION" ${complaintRequest.type == 'SANITATION' ? 'selected' : ''}>Sanitation Services</option>
                        <option value="ROADS" ${complaintRequest.type == 'ROADS' ? 'selected' : ''}>Roads & Infrastructure</option>
                        <option value="ELECTRICITY" ${complaintRequest.type == 'ELECTRICITY' ? 'selected' : ''}>Electricity & Power</option>
                        <option value="OTHER" ${complaintRequest.type == 'OTHER' ? 'selected' : ''}>Other Services</option>
                    </select>
                    <c:if test="${not empty bindingResult && bindingResult.hasFieldErrors('type')}">
                        <div class="error-message">
                            ⚠️ <c:forEach items="${bindingResult.getFieldErrors('type')}" var="error">${error.defaultMessage}</c:forEach>
                        </div>
                    </c:if>
                    
                    <div class="type-descriptions">
                        <div class="type-card" data-type="WATER">
                            <h4>💧 Water & Sanitation</h4>
                            <p>Water supply issues, leaks, quality problems</p>
                        </div>
                        <div class="type-card" data-type="SANITATION">
                            <h4>🚽 Sanitation Services</h4>
                            <p>Sewage, waste collection, drainage issues</p>
                        </div>
                        <div class="type-card" data-type="ROADS">
                            <h4>🛣️ Roads & Infrastructure</h4>
                            <p>Road repairs, traffic lights, sidewalks</p>
                        </div>
                        <div class="type-card" data-type="ELECTRICITY">
                            <h4>⚡ Electricity & Power</h4>
                            <p>Power outages, streetlights, electrical safety</p>
                        </div>
                        <div class="type-card" data-type="OTHER">
                            <h4>🏢 Other Services</h4>
                            <p>Parks, public facilities, general services</p>
                        </div>
                    </div>
                </div>

                <!-- Description Field -->
                <div class="form-group">
                    <label for="description">
                        Detailed Description <span class="required">*</span>
                    </label>
                    <textarea id="description" 
                              name="description" 
                              class="form-control ${not empty bindingResult && bindingResult.hasFieldErrors('description') ? 'error' : ''}"
                              placeholder="Please provide a detailed description of the issue, including location, severity, and any other relevant information..."
                              maxlength="2000"
                              required>${complaintRequest.description}</textarea>
                    <c:if test="${not empty bindingResult && bindingResult.hasFieldErrors('description')}">
                        <div class="error-message">
                            ⚠️ <c:forEach items="${bindingResult.getFieldErrors('description')}" var="error">${error.defaultMessage}</c:forEach>
                        </div>
                    </c:if>
                    <div class="char-counter" id="descriptionCounter">0/2000 characters</div>
                    <div class="help-text">
                        💡 <strong>Tip:</strong> Include specific location details, when the issue started, and how it affects you to help us resolve it faster.
                    </div>
                </div>

                <!-- Form Actions -->
                <div class="form-actions">
                    <a href="/dashboard" class="btn btn-secondary">Cancel</a>
                    <button type="submit" class="btn btn-primary" id="submitBtn">
                        Submit Complaint
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Character counters
        function updateCharCounter(inputId, counterId, maxLength) {
            const input = document.getElementById(inputId);
            const counter = document.getElementById(counterId);
            const length = input.value.length;
            
            counter.textContent = `${length}/${maxLength} characters`;
            
            // Update styling based on length
            counter.classList.remove('warning', 'error');
            if (length > maxLength * 0.9) {
                counter.classList.add('error');
            } else if (length > maxLength * 0.7) {
                counter.classList.add('warning');
            }
        }

        // Type description highlighting
        function updateTypeDescription() {
            const selectedType = document.getElementById('type').value;
            const typeCards = document.querySelectorAll('.type-card');
            
            typeCards.forEach(card => {
                card.classList.remove('selected');
                if (card.dataset.type === selectedType) {
                    card.classList.add('selected');
                }
            });
        }

        // Form validation
        function validateForm() {
            const title = document.getElementById('title').value.trim();
            const type = document.getElementById('type').value;
            const description = document.getElementById('description').value.trim();
            
            let isValid = true;
            
            // Clear previous errors
            document.querySelectorAll('.form-control').forEach(el => {
                el.classList.remove('error');
            });
            
            // Validate title
            if (title.length < 5 || title.length > 100) {
                document.getElementById('title').classList.add('error');
                isValid = false;
            }
            
            // Validate type
            if (!type) {
                document.getElementById('type').classList.add('error');
                isValid = false;
            }
            
            // Validate description
            if (description.length < 10 || description.length > 2000) {
                document.getElementById('description').classList.add('error');
                isValid = false;
            }
            
            return isValid;
        }

        // Event listeners
        document.addEventListener('DOMContentLoaded', function() {
            const titleInput = document.getElementById('title');
            const descriptionInput = document.getElementById('description');
            const form = document.getElementById('complaintForm');
            const submitBtn = document.getElementById('submitBtn');
            
            // Character counters
            titleInput.addEventListener('input', () => {
                updateCharCounter('title', 'titleCounter', 100);
            });
            
            descriptionInput.addEventListener('input', () => {
                updateCharCounter('description', 'descriptionCounter', 2000);
            });
            
            // Initial counter update
            updateCharCounter('title', 'titleCounter', 100);
            updateCharCounter('description', 'descriptionCounter', 2000);
            updateTypeDescription();
            
            // Form submission
            form.addEventListener('submit', function(e) {
                if (!validateForm()) {
                    e.preventDefault();
                    alert('Please check your input and try again.');
                    return;
                }
                
                // Show loading state
                submitBtn.disabled = true;
                submitBtn.textContent = 'Submitting...';
            });
        });
    </script>
</body>
</html>