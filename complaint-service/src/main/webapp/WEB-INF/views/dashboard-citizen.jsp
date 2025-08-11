<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Citizen Dashboard - Complaint Management System</title>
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

        .user-info {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        .welcome-card {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            border-left: 4px solid #667eea;
        }

        .welcome-card h2 {
            color: #4a5568;
            margin-bottom: 0.5rem;
            font-size: 1.5rem;
        }

        .welcome-card p {
            color: #718096;
            font-size: 1.1rem;
        }

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .action-card {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            text-decoration: none;
            color: inherit;
            border: 2px solid transparent;
        }

        .action-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
            border-color: #667eea;
        }

        .action-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .action-card h3 {
            color: #4a5568;
            margin-bottom: 0.5rem;
            font-size: 1.25rem;
        }

        .action-card p {
            color: #718096;
            font-size: 0.95rem;
        }

        .complaints-section {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #f1f5f9;
        }

        .section-header h2 {
            color: #4a5568;
            font-size: 1.4rem;
        }

        .view-all-btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            text-decoration: none;
            font-size: 0.9rem;
            transition: background 0.3s ease;
        }

        .view-all-btn:hover {
            background: #5a67d8;
        }

        .complaint-card {
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            transition: all 0.3s ease;
        }

        .complaint-card:hover {
            border-color: #cbd5e0;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }

        .complaint-header {
            display: flex;
            justify-content: between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .complaint-title {
            flex: 1;
            font-size: 1.1rem;
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 0.5rem;
        }

        .complaint-meta {
            display: flex;
            gap: 1rem;
            font-size: 0.85rem;
            color: #718096;
            margin-bottom: 1rem;
        }

        .status-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 500;
            text-transform: uppercase;
        }

        .status-pending {
            background: #fef5e7;
            color: #d69e2e;
        }

        .status-in_progress {
            background: #ebf8ff;
            color: #3182ce;
        }

        .status-resolved {
            background: #f0fff4;
            color: #38a169;
        }

        .status-rejected {
            background: #fed7d7;
            color: #e53e3e;
        }

        .complaint-description {
            color: #718096;
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 1rem;
        }

        .complaint-actions {
            display: flex;
            gap: 0.5rem;
        }

        .btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 6px;
            font-size: 0.85rem;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: #667eea;
            color: white;
        }

        .btn-primary:hover {
            background: #5a67d8;
        }

        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: #718096;
        }

        .empty-state-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .empty-state h3 {
            margin-bottom: 0.5rem;
            color: #4a5568;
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

        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }

            .container {
                padding: 1rem;
            }

            .quick-actions {
                grid-template-columns: 1fr;
            }

            .complaint-header {
                flex-direction: column;
                gap: 0.5rem;
            }

            .complaint-meta {
                flex-direction: column;
                gap: 0.5rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <h1>📋 Citizen Dashboard</h1>
            <div class="user-info">
                <div class="user-avatar">👤</div>
                <div>
                    <div><strong>${userName}</strong></div>
                    <div style="font-size: 0.9rem; opacity: 0.8;">${userEmail}</div>
                </div>
                <form action="/logout" method="post" style="display: inline;">
                    <button type="submit" class="logout-btn">Logout</button>
                </form>
            </div>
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

        <!-- Welcome Card -->
        <div class="welcome-card">
            <h2>Welcome back, ${userName}! 👋</h2>
            <p>Manage your complaints and track their progress from your personal dashboard.</p>
        </div>

        <!-- Quick Actions -->
        <div class="quick-actions">
            <a href="/complaints/new" class="action-card">
                <div class="action-icon">📝</div>
                <h3>File New Complaint</h3>
                <p>Submit a new complaint about public services or infrastructure issues.</p>
            </a>
            
            <a href="/complaints/mine" class="action-card">
                <div class="action-icon">📊</div>
                <h3>View All Complaints</h3>
                <p>See all your submitted complaints and track their current status.</p>
            </a>
            
            <div class="action-card">
                <div class="action-icon">📈</div>
                <h3>Quick Stats</h3>
                <p>You have <strong>${fn:length(myComplaints)}</strong> complaint(s) on record.</p>
            </div>
        </div>

        <!-- Recent Complaints -->
        <div class="complaints-section">
            <div class="section-header">
                <h2>Recent Complaints</h2>
                <a href="/complaints/mine" class="view-all-btn">View All</a>
            </div>

            <c:choose>
                <c:when test="${empty myComplaints}">
                    <div class="empty-state">
                        <div class="empty-state-icon">📋</div>
                        <h3>No complaints yet</h3>
                        <p>You haven't filed any complaints yet. Click "File New Complaint" to get started.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${myComplaints}" var="complaint" begin="0" end="2">
                        <div class="complaint-card">
                            <div class="complaint-header">
                                <div class="complaint-title">${complaint.title}</div>
                            </div>
                            
                            <div class="complaint-meta">
                                <span>🏷️ Type: <strong>${complaint.type}</strong></span>
                                <span>📅 Filed: <strong>${complaint.createdAt}</strong></span>
                                <span>🕒 Updated: <strong>${complaint.updatedAt}</strong></span>
                            </div>

                            <div class="complaint-description">
                                <c:choose>
                                    <c:when test="${fn:length(complaint.description) > 150}">
                                        ${fn:substring(complaint.description, 0, 150)}...
                                    </c:when>
                                    <c:otherwise>
                                        ${complaint.description}
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div style="display: flex; justify-content: space-between; align-items: center;">
                                <span class="status-badge status-${fn:toLowerCase(complaint.status)}">
                                    ${complaint.status}
                                </span>
                                <div class="complaint-actions">
                                    <a href="/complaints/${complaint.id}" class="btn btn-primary">View Details</a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <c:if test="${fn:length(myComplaints) > 3}">
                        <div style="text-align: center; margin-top: 1rem;">
                            <a href="/complaints/mine" class="view-all-btn">
                                View ${fn:length(myComplaints) - 3} more complaints
                            </a>
                        </div>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>