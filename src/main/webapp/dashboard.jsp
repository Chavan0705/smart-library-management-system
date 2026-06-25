<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Library Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-container">
        <!-- Sidebar Navigation -->
        <aside class="sidebar">
            <div class="sidebar-logo">
                <span>Antigravity</span> Library
            </div>
            <ul class="sidebar-menu">
                <li class="active"><a href="${pageContext.request.contextPath}/dashboard" id="nav-dashboard"><span>Dashboard</span></a></li>
                <li><a href="${pageContext.request.contextPath}/books" id="nav-books"><span>Books</span></a></li>
                <li><a href="${pageContext.request.contextPath}/users" id="nav-users"><span>Users</span></a></li>
                <li><a href="${pageContext.request.contextPath}/issueBook" id="nav-issue"><span>Issue Book</span></a></li>
                <li><a href="${pageContext.request.contextPath}/returnBook" id="nav-return"><span>Return Book</span></a></li>
            </ul>
            <div class="sidebar-footer">
                <a href="${pageContext.request.contextPath}/logout" class="logout-btn" id="btn-logout">
                    <span>Logout</span>
                </a>
            </div>
        </aside>

        <!-- Main Dashboard View -->
        <main class="main-content">
            <div class="header-container">
                <h1 class="page-title">Library Dashboard</h1>
                <div class="admin-badge" id="admin-badge-info">Admin: ${sessionScope.adminUser}</div>
            </div>

            <!-- Stats Grid -->
            <div class="stats-grid">
                <div class="stat-card card-blue" id="stat-books">
                    <span class="stat-title">Total Books</span>
                    <span class="stat-value">${totalBooks}</span>
                </div>
                
                <div class="stat-card card-purple" id="stat-users">
                    <span class="stat-title">Registered Users</span>
                    <span class="stat-value">${totalUsers}</span>
                </div>

                <div class="stat-card card-yellow" id="stat-issued">
                    <span class="stat-title">Currently Issued</span>
                    <span class="stat-value">${issuedCount}</span>
                </div>

                <div class="stat-card card-green" id="stat-returned">
                    <span class="stat-title">Returned Records</span>
                    <span class="stat-value">${returnedCount}</span>
                </div>
                
                <div class="stat-card card-blue" id="stat-fines">
                    <span class="stat-title">Pending Fines</span>
                    <span class="stat-value">₹${pendingFines}</span>
                </div>
            </div>

            <!-- Welcome Message / System Details -->
            <div class="glass-card">
                <h2 style="margin-bottom: 0.75rem; font-weight: 600;">Welcome to your Library Console</h2>
                <p style="color: var(--text-secondary); max-width: 700px;">
                    Use the sidebar menu options to search, add, edit, or delete items in the book catalog and user database. 
                    You can check out books, process returns, and view real-time estimates of overdue fines.
                </p>
            </div>
        </main>
    </div>
</body>
</html>
