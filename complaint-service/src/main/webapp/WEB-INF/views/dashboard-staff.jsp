<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Dashboard - Complaint Management System</title>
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
            background: linear-gradient(135deg, #38b2ac 0%, #319795 100%);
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
            border-left: 4px solid #38b2ac;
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
        }

        .stat-card:hover {
            transform: translateY(-2px);
        }

        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .stat-number {
            font-size: 2rem;
            font-weight: bold;
            color: #38b2ac;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            color: #718096;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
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

        .filter-buttons {
            display: flex;
            gap: 0.5rem;
        }

        .filter-btn {
            padding: 0.5rem 1rem;
            border: 2px solid #e2e8f0;
            background: white;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 0.85rem;
        }

        .filter-btn.active,
        .filter-btn:hover {
            border-color: #38b2ac;
            background: #38b2ac;
            color: white;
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
            font-size: 1.1rem;
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 0.5rem;
        }

        .priority-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 500;
            text-transform: uppercase;
        }

        .priority-high {
            background: #fed7d7;
            color: #c53030;
        }

        .priority-medium {
            background: #fef5e7;
            color: #d69e2e;
        }

        .priority-low {
            background: #c6f6d5;
            color: #2f855a;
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
            justify-content: space-between;
            align-items: center;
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
            background: #38b2ac;
            color: white;
        }

        .btn-primary:hover {
            background: #319795;
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #4a5568;
        }

        .btn-secondary:hover {
            background: #cbd5e0;
        }

        .quick-actions {
            display: flex;
            gap: 0.5rem;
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

            .stats-grid {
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

            .complaint-actions {
                flex-direction: column;
                gap: 1rem;
            }

            .filter-buttons {
                flex-wrap: wrap;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <h1>🛠️ Staff Dashboard</h1>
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
            <p>Review and manage complaints assigned to your department. Take action to resolve citizen issues efficiently.</p>
        </div>

        <!-- Statistics -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">📋</div>
                <div class="stat-number">${fn:length(assignedComplaints)}</div>
                <div class="stat-label">Assigned Complaints</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon">⏳</div>
                <div class="stat-number">
                    <c:set var="pendingCount" value="0"/>
                    <c:forEach items="${assignedComplaints}" var="complaint">
                        <c:if test="${complaint.status == 'PENDING'}">
                            <c:set var="pendingCount" value="${pendingCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${pendingCount}
                </div>
                <div class="stat-label">Pending Review</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon">🔄</div>
                <div class="stat-number">
                    <c:set var="inProgressCount" value="0"/>
                    <c:forEach items="${assignedComplaints}" var="complaint">
                        <c:if test="${complaint.status == 'IN_PROGRESS'}">
                            <c:set var="inProgressCount" value="${inProgressCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${inProgressCount}
                </div>
                <div class="stat-label">In Progress</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon">✅</div>
                <div class="stat-number">
                    <c:set var="resolvedCount" value="0"/>
                    <c:forEach items="${assignedComplaints}" var="complaint">
                        <c:if test="${complaint.status == 'RESOLVED'}">
                            <c:set var="resolvedCount" value="${resolvedCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${resolvedCount}
                </div>
                <div class="stat-label">Resolved</div>
            </div>
        </div>

        <!-- Assigned Complaints -->
        <div class="complaints-section">
            <div class="section-header">
                <h2>Assigned Complaints</h2>
                <div class="filter-buttons">
                    <button class="filter-btn active" onclick="filterComplaints('all')">All</button>
                    <button class="filter-btn" onclick="filterComplaints('PENDING')">Pending</button>
                    <button class="filter-btn" onclick="filterComplaints('IN_PROGRESS')">In Progress</button>
                    <button class="filter-btn" onclick="filterComplaints('RESOLVED')">Resolved</button>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty assignedComplaints}">
                    <div class="empty-state">
                        <div class="empty-state-icon">📋</div>
                        <h3>No complaints assigned</h3>
                        <p>There are currently no complaints assigned to your department.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${assignedComplaints}" var="complaint">
                        <div class="complaint-card" data-status="${complaint.status}">
                            <div class="complaint-header">
                                <div>
                                    <div class="complaint-title">${complaint.title}</div>
                                    <div style="font-size: 0.85rem; color: #718096;">
                                        Complaint #${complaint.id} • Filed by Citizen #${complaint.citizenId}
                                    </div>
                                </div>
                                <div class="priority-badge priority-medium">Medium Priority</div>
                            </div>
                            
                            <div class="complaint-meta">
                                <span>🏷️ Type: <strong>${complaint.type}</strong></span>
                                <span>📅 Filed: <strong>${complaint.createdAt}</strong></span>
                                <span>🕒 Updated: <strong>${complaint.updatedAt}</strong></span>
                            </div>

                            <div class="complaint-description">
                                <c:choose>
                                    <c:when test="${fn:length(complaint.description) > 200}">
                                        ${fn:substring(complaint.description, 0, 200)}...
                                    </c:when>
                                    <c:otherwise>
                                        ${complaint.description}
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="complaint-actions">
                                <span class="status-badge status-${fn:toLowerCase(complaint.status)}">
                                    ${complaint.status}
                                </span>
                                <div class="quick-actions">
                                    <a href="/complaints/${complaint.id}" class="btn btn-primary">View Details</a>
                                    <c:if test="${complaint.status == 'PENDING'}">
                                        <form action="/complaints/${complaint.id}/status" method="post" style="display: inline;">
                                            <input type="hidden" name="status" value="IN_PROGRESS"/>
                                            <button type="submit" class="btn btn-secondary">Start Working</button>
                                        </form>
                                    </c:if>
                                    <c:if test="${complaint.status == 'IN_PROGRESS'}">
                                        <form action="/complaints/${complaint.id}/status" method="post" style="display: inline;">
                                            <input type="hidden" name="status" value="RESOLVED"/>
                                            <button type="submit" class="btn btn-primary">Mark Resolved</button>
                                        </form>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script>
        function filterComplaints(status) {
            const cards = document.querySelectorAll('.complaint-card');
            const buttons = document.querySelectorAll('.filter-btn');
            
            // Update active button
            buttons.forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            
            // Filter cards
            cards.forEach(card => {
                if (status === 'all' || card.dataset.status === status) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        }
    </script>
</body>
</html>