<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Complaint Management System</title>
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
            background: linear-gradient(135deg, #e53e3e 0%, #c53030 100%);
            color: white;
            padding: 1.5rem 0;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .header-content {
            max-width: 1400px;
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
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }

        .welcome-card {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            border-left: 4px solid #e53e3e;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            text-align: center;
            transition: transform 0.3s ease;
            border-top: 4px solid;
        }

        .stat-card:hover {
            transform: translateY(-2px);
        }

        .stat-card.total {
            border-top-color: #667eea;
        }

        .stat-card.pending {
            border-top-color: #d69e2e;
        }

        .stat-card.progress {
            border-top-color: #3182ce;
        }

        .stat-card.resolved {
            border-top-color: #38a169;
        }

        .stat-card.rejected {
            border-top-color: #e53e3e;
        }

        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            color: #718096;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .main-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
        }

        .section {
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
            background: #e53e3e;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            text-decoration: none;
            font-size: 0.9rem;
            transition: background 0.3s ease;
        }

        .view-all-btn:hover {
            background: #c53030;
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
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .complaint-title {
            font-size: 1rem;
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 0.5rem;
        }

        .complaint-id {
            font-size: 0.8rem;
            color: #718096;
        }

        .status-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.7rem;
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

        .complaint-meta {
            font-size: 0.8rem;
            color: #718096;
            margin-bottom: 1rem;
        }

        .complaint-actions {
            display: flex;
            gap: 0.5rem;
            justify-content: space-between;
            align-items: center;
        }

        .btn {
            padding: 0.4rem 0.8rem;
            border: none;
            border-radius: 6px;
            font-size: 0.8rem;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: #e53e3e;
            color: white;
        }

        .btn-primary:hover {
            background: #c53030;
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #4a5568;
        }

        .btn-secondary:hover {
            background: #cbd5e0;
        }

        .assign-form {
            display: flex;
            gap: 0.5rem;
            align-items: center;
        }

        .assign-select {
            padding: 0.4rem;
            border: 1px solid #e2e8f0;
            border-radius: 4px;
            font-size: 0.8rem;
        }

        .empty-state {
            text-align: center;
            padding: 2rem 1rem;
            color: #718096;
        }

        .empty-state-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            opacity: 0.5;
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

        @media (max-width: 1024px) {
            .main-content {
                grid-template-columns: 1fr;
            }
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

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .complaint-header {
                flex-direction: column;
                gap: 0.5rem;
            }

            .complaint-actions {
                flex-direction: column;
                gap: 1rem;
            }

            .assign-form {
                flex-direction: column;
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            .stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <h1>👑 Admin Dashboard</h1>
            <div class="user-info">
                <div class="user-avatar">👨‍💼</div>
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
            <p>Monitor system-wide complaint statistics and manage department assignments from your admin dashboard.</p>
        </div>

        <!-- Statistics -->
        <div class="stats-grid">
            <div class="stat-card total">
                <div class="stat-icon">📊</div>
                <div class="stat-number" style="color: #667eea;">${statistics.totalComplaints}</div>
                <div class="stat-label">Total Complaints</div>
            </div>
            
            <div class="stat-card pending">
                <div class="stat-icon">⏳</div>
                <div class="stat-number" style="color: #d69e2e;">${statistics.pendingComplaints}</div>
                <div class="stat-label">Pending</div>
            </div>
            
            <div class="stat-card progress">
                <div class="stat-icon">🔄</div>
                <div class="stat-number" style="color: #3182ce;">${statistics.inProgressComplaints}</div>
                <div class="stat-label">In Progress</div>
            </div>
            
            <div class="stat-card resolved">
                <div class="stat-icon">✅</div>
                <div class="stat-number" style="color: #38a169;">${statistics.resolvedComplaints}</div>
                <div class="stat-label">Resolved</div>
            </div>
            
            <div class="stat-card rejected">
                <div class="stat-icon">❌</div>
                <div class="stat-number" style="color: #e53e3e;">${statistics.rejectedComplaints}</div>
                <div class="stat-label">Rejected</div>
            </div>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <!-- Unassigned Complaints -->
            <div class="section">
                <div class="section-header">
                    <h2>Unassigned Complaints</h2>
                    <span class="view-all-btn" style="cursor: default;">
                        ${fn:length(unassignedComplaints)} Total
                    </span>
                </div>

                <c:choose>
                    <c:when test="${empty unassignedComplaints}">
                        <div class="empty-state">
                            <div class="empty-state-icon">✅</div>
                            <h3>All complaints assigned!</h3>
                            <p>Great job! All complaints have been assigned to departments.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${unassignedComplaints}" var="complaint" begin="0" end="4">
                            <div class="complaint-card">
                                <div class="complaint-header">
                                    <div>
                                        <div class="complaint-title">${complaint.title}</div>
                                        <div class="complaint-id">Complaint #${complaint.id}</div>
                                    </div>
                                    <span class="status-badge status-${fn:toLowerCase(complaint.status)}">
                                        ${complaint.status}
                                    </span>
                                </div>
                                
                                <div class="complaint-meta">
                                    🏷️ Type: <strong>${complaint.type}</strong> • 
                                    📅 Filed: <strong>${complaint.createdAt}</strong>
                                </div>

                                <div class="complaint-actions">
                                    <a href="/complaints/${complaint.id}" class="btn btn-secondary">View Details</a>
                                    <form action="/complaints/${complaint.id}/assign" method="post" class="assign-form">
                                        <select name="departmentId" class="assign-select" required>
                                            <option value="">Select Department</option>
                                            <option value="1">Water & Sanitation</option>
                                            <option value="2">Roads & Infrastructure</option>
                                            <option value="3">Electricity</option>
                                            <option value="4">Public Services</option>
                                        </select>
                                        <button type="submit" class="btn btn-primary">Assign</button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                        
                        <c:if test="${fn:length(unassignedComplaints) > 5}">
                            <div style="text-align: center; margin-top: 1rem;">
                                <a href="/complaints/unassigned" class="view-all-btn">
                                    View ${fn:length(unassignedComplaints) - 5} more unassigned
                                </a>
                            </div>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Recent Activity -->
            <div class="section">
                <div class="section-header">
                    <h2>System Overview</h2>
                </div>

                <div style="display: grid; gap: 1.5rem;">
                    <!-- Performance Metrics -->
                    <div style="border: 1px solid #e2e8f0; border-radius: 8px; padding: 1rem;">
                        <h3 style="color: #4a5568; margin-bottom: 1rem; font-size: 1.1rem;">📈 Performance Metrics</h3>
                        <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 1rem; font-size: 0.9rem;">
                            <div>
                                <div style="color: #718096;">Resolution Rate</div>
                                <div style="font-weight: bold; color: #38a169;">
                                    <c:choose>
                                        <c:when test="${statistics.totalComplaints > 0}">
                                            ${(statistics.resolvedComplaints * 100) / statistics.totalComplaints}%
                                        </c:when>
                                        <c:otherwise>0%</c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <div>
                                <div style="color: #718096;">Active Cases</div>
                                <div style="font-weight: bold; color: #3182ce;">
                                    ${statistics.pendingComplaints + statistics.inProgressComplaints}
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Quick Actions -->
                    <div style="border: 1px solid #e2e8f0; border-radius: 8px; padding: 1rem;">
                        <h3 style="color: #4a5568; margin-bottom: 1rem; font-size: 1.1rem;">⚡ Quick Actions</h3>
                        <div style="display: grid; gap: 0.5rem;">
                            <a href="/reports/daily" class="btn btn-secondary" style="text-align: center;">Generate Daily Report</a>
                            <a href="/departments/manage" class="btn btn-secondary" style="text-align: center;">Manage Departments</a>
                            <a href="/users/manage" class="btn btn-secondary" style="text-align: center;">Manage Users</a>
                        </div>
                    </div>

                    <!-- Department Status -->
                    <div style="border: 1px solid #e2e8f0; border-radius: 8px; padding: 1rem;">
                        <h3 style="color: #4a5568; margin-bottom: 1rem; font-size: 1.1rem;">🏢 Department Status</h3>
                        <div style="font-size: 0.85rem; color: #718096;">
                            <div style="margin-bottom: 0.5rem;">✅ Water & Sanitation: Active</div>
                            <div style="margin-bottom: 0.5rem;">✅ Roads & Infrastructure: Active</div>
                            <div style="margin-bottom: 0.5rem;">✅ Electricity: Active</div>
                            <div>✅ Public Services: Active</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>