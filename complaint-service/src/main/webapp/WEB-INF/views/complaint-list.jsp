<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Complaints - Complaint Management System</title>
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

        .header-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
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

        .btn-new {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s ease;
        }

        .btn-new:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        .page-header {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-header h2 {
            color: #4a5568;
            font-size: 1.6rem;
        }

        .page-header p {
            color: #718096;
            margin-top: 0.5rem;
        }

        .filters {
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .filter-btn {
            padding: 0.5rem 1rem;
            border: 2px solid #e2e8f0;
            background: white;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            text-decoration: none;
            color: #4a5568;
        }

        .filter-btn.active,
        .filter-btn:hover {
            border-color: #667eea;
            background: #667eea;
            color: white;
        }

        .complaints-grid {
            display: grid;
            gap: 1.5rem;
        }

        .complaint-card {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            border-left: 4px solid #e2e8f0;
        }

        .complaint-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
        }

        .complaint-card.pending {
            border-left-color: #d69e2e;
        }

        .complaint-card.in_progress {
            border-left-color: #3182ce;
        }

        .complaint-card.resolved {
            border-left-color: #38a169;
        }

        .complaint-card.rejected {
            border-left-color: #e53e3e;
        }

        .complaint-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .complaint-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 0.5rem;
        }

        .complaint-id {
            font-size: 0.85rem;
            color: #718096;
        }

        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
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
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 1.5rem;
            font-size: 0.9rem;
            color: #718096;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .complaint-description {
            color: #4a5568;
            line-height: 1.6;
            margin-bottom: 1.5rem;
        }

        .complaint-actions {
            display: flex;
            gap: 1rem;
            justify-content: space-between;
            align-items: center;
        }

        .btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 6px;
            font-size: 0.9rem;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .btn-primary {
            background: #667eea;
            color: white;
        }

        .btn-primary:hover {
            background: #5a67d8;
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #4a5568;
        }

        .btn-secondary:hover {
            background: #cbd5e0;
        }

        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }

        .empty-state-icon {
            font-size: 4rem;
            margin-bottom: 1.5rem;
            opacity: 0.5;
        }

        .empty-state h3 {
            color: #4a5568;
            margin-bottom: 1rem;
            font-size: 1.5rem;
        }

        .empty-state p {
            color: #718096;
            margin-bottom: 2rem;
            font-size: 1.1rem;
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

        .timeline {
            border-left: 2px solid #e2e8f0;
            padding-left: 1rem;
            margin-top: 1rem;
        }

        .timeline-item {
            position: relative;
            margin-bottom: 1rem;
        }

        .timeline-item::before {
            content: '';
            position: absolute;
            left: -1.5rem;
            top: 0.5rem;
            width: 0.75rem;
            height: 0.75rem;
            background: #667eea;
            border-radius: 50%;
        }

        .timeline-date {
            font-size: 0.8rem;
            color: #718096;
            font-weight: 500;
        }

        .timeline-content {
            color: #4a5568;
            font-size: 0.9rem;
        }

        @media (max-width: 768px) {
            .container {
                padding: 1rem;
            }

            .page-header {
                flex-direction: column;
                text-align: center;
                gap: 1rem;
            }

            .filters {
                flex-wrap: wrap;
                justify-content: center;
            }

            .complaint-header {
                flex-direction: column;
                gap: 1rem;
            }

            .complaint-meta {
                grid-template-columns: 1fr;
            }

            .complaint-actions {
                flex-direction: column;
                gap: 1rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <h1>📋 My Complaints</h1>
            <div class="header-actions">
                <a href="/complaints/new" class="btn-new">+ New Complaint</a>
                <a href="/dashboard" class="nav-link">← Dashboard</a>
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

        <!-- Page Header -->
        <div class="page-header">
            <div>
                <h2>Your Complaint History</h2>
                <p>Track the status and progress of all your submitted complaints</p>
            </div>
            <div style="text-align: right; color: #718096;">
                <div style="font-size: 2rem; font-weight: bold; color: #667eea;">${fn:length(complaints)}</div>
                <div style="font-size: 0.9rem;">Total Complaints</div>
            </div>
        </div>

        <!-- Filters -->
        <div class="filters">
            <button class="filter-btn active" onclick="filterComplaints('all')">
                All Complaints
            </button>
            <button class="filter-btn" onclick="filterComplaints('PENDING')">
                Pending
            </button>
            <button class="filter-btn" onclick="filterComplaints('IN_PROGRESS')">
                In Progress
            </button>
            <button class="filter-btn" onclick="filterComplaints('RESOLVED')">
                Resolved
            </button>
            <button class="filter-btn" onclick="filterComplaints('REJECTED')">
                Rejected
            </button>
        </div>

        <!-- Complaints Grid -->
        <c:choose>
            <c:when test="${empty complaints}">
                <div class="empty-state">
                    <div class="empty-state-icon">📝</div>
                    <h3>No complaints filed yet</h3>
                    <p>You haven't submitted any complaints yet. Start by filing your first complaint to track public service issues.</p>
                    <a href="/complaints/new" class="btn btn-primary">File Your First Complaint</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="complaints-grid">
                    <c:forEach items="${complaints}" var="complaint">
                        <div class="complaint-card ${fn:toLowerCase(complaint.status)}" data-status="${complaint.status}">
                            <div class="complaint-header">
                                <div>
                                    <div class="complaint-title">${complaint.title}</div>
                                    <div class="complaint-id">Complaint #${complaint.id}</div>
                                </div>
                                <div class="status-badge status-${fn:toLowerCase(complaint.status)}">
                                    ${complaint.status}
                                </div>
                            </div>

                            <div class="complaint-meta">
                                <div class="meta-item">
                                    <span>🏷️</span>
                                    <span><strong>Type:</strong> ${complaint.type}</span>
                                </div>
                                <div class="meta-item">
                                    <span>📅</span>
                                    <span><strong>Filed:</strong> ${complaint.createdAt}</span>
                                </div>
                                <div class="meta-item">
                                    <span>🕒</span>
                                    <span><strong>Updated:</strong> ${complaint.updatedAt}</span>
                                </div>
                                <c:if test="${not empty complaint.departmentId}">
                                    <div class="meta-item">
                                        <span>🏢</span>
                                        <span><strong>Department:</strong> ${complaint.departmentId}</span>
                                    </div>
                                </c:if>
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
                                <div class="timeline">
                                    <div class="timeline-item">
                                        <div class="timeline-date">Filed</div>
                                        <div class="timeline-content">${complaint.createdAt}</div>
                                    </div>
                                    <c:if test="${complaint.status != 'PENDING'}">
                                        <div class="timeline-item">
                                            <div class="timeline-date">Last Update</div>
                                            <div class="timeline-content">${complaint.updatedAt}</div>
                                        </div>
                                    </c:if>
                                </div>
                                <div>
                                    <a href="/complaints/${complaint.id}" class="btn btn-primary">
                                        View Details
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script>
        function filterComplaints(status) {
            const cards = document.querySelectorAll('.complaint-card');
            const buttons = document.querySelectorAll('.filter-btn');
            
            // Update active button
            buttons.forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            
            // Filter cards with animation
            cards.forEach(card => {
                if (status === 'all' || card.dataset.status === status) {
                    card.style.display = 'block';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'translateY(0)';
                    }, 10);
                } else {
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(-10px)';
                    setTimeout(() => {
                        card.style.display = 'none';
                    }, 300);
                }
            });
        }

        // Initialize cards with animation
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.complaint-card');
            cards.forEach((card, index) => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    card.style.transition = 'all 0.3s ease';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, index * 100);
            });
        });
    </script>
</body>
</html>