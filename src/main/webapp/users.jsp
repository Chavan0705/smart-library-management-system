<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Management - Library System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="sidebar-logo">
                <span>Antigravity</span> Library
            </div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/dashboard" id="nav-dashboard"><span>Dashboard</span></a></li>
                <li><a href="${pageContext.request.contextPath}/books" id="nav-books"><span>Books</span></a></li>
                <li class="active"><a href="${pageContext.request.contextPath}/users" id="nav-users"><span>Users</span></a></li>
                <li><a href="${pageContext.request.contextPath}/issueBook" id="nav-issue"><span>Issue Book</span></a></li>
                <li><a href="${pageContext.request.contextPath}/returnBook" id="nav-return"><span>Return Book</span></a></li>
            </ul>
            <div class="sidebar-footer">
                <a href="${pageContext.request.contextPath}/logout" class="logout-btn" id="btn-logout">
                    <span>Logout</span>
                </a>
            </div>
        </aside>

        <!-- Main Content -->
        <main class="main-content">
            <div class="header-container">
                <h1 class="page-title">Manage Registered Users</h1>
                <div class="admin-badge" id="admin-badge-info">Admin: ${sessionScope.adminUser}</div>
            </div>

            <div class="content-grid">
                <!-- Left: Users List -->
                <div class="glass-card" style="padding-top: 1.5rem;">
                    <div style="margin-bottom: 1.5rem;">
                        <h2 style="font-size: 1.25rem; font-weight: 600;">Registered Members</h2>
                    </div>

                    <div class="table-responsive">
                        <table id="users-table">
                            <thead>
                                <tr>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Phone</th>
                                    <th>Address</th>
                                    <th style="text-align: center;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty users}">
                                        <c:forEach var="u" items="${users}">
                                            <tr>
                                                <td style="font-weight: 500; color: #fff;">${u.name}</td>
                                                <td><a href="mailto:${u.email}" style="color: var(--accent); text-decoration: none;">${u.email}</a></td>
                                                <td>${u.phone}</td>
                                                <td style="max-width: 200px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">${u.address}</td>
                                                <td style="text-align: center;">
                                                    <div style="display: flex; gap: 0.5rem; justify-content: center;">
                                                        <a href="${pageContext.request.contextPath}/users?action=edit&id=${u.id}" class="btn btn-secondary btn-sm" id="edit-user-${u.id}">Edit</a>
                                                        <a href="${pageContext.request.contextPath}/users?action=delete&id=${u.id}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this user?');" id="delete-user-${u.id}">Delete</a>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="5" style="text-align: center; color: var(--text-secondary); padding: 2rem;">
                                                No users found. Register a new member on the right.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Right: Add / Edit User Form -->
                <div class="glass-card">
                    <h2 style="font-size: 1.25rem; font-weight: 600; margin-bottom: 1.25rem;" id="form-heading">
                        <c:choose>
                            <c:when test="${not empty user}">Edit User Details</c:when>
                            <c:otherwise>Register New User</c:otherwise>
                        </c:choose>
                    </h2>

                    <form action="${pageContext.request.contextPath}/users" method="post" id="user-form">
                        <input type="hidden" name="id" value="${user.id}"/>

                        <div class="form-group" style="margin-bottom: 1rem;">
                            <label for="name">Full Name</label>
                            <input type="text" id="name" name="name" value="${user.name}" required placeholder="e.g. John Doe"/>
                        </div>

                        <div class="form-group" style="margin-bottom: 1rem;">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" value="${user.email}" required placeholder="e.g. john.doe@example.com"/>
                        </div>

                        <div class="form-group" style="margin-bottom: 1rem;">
                            <label for="phone">Phone Number</label>
                            <input type="text" id="phone" name="phone" value="${user.phone}" placeholder="e.g. +1234567890"/>
                        </div>

                        <div class="form-group" style="margin-bottom: 1.5rem;">
                            <label for="address">Address</label>
                            <textarea id="address" name="address" placeholder="e.g. 123 Main St, New York">${user.address}</textarea>
                        </div>

                        <div style="display: flex; gap: 0.5rem;">
                            <button type="submit" class="btn btn-primary" style="flex: 1;" id="btn-submit-user">
                                <c:choose>
                                    <c:when test="${not empty user}">Update User</c:when>
                                    <c:otherwise>Register Member</c:otherwise>
                                </c:choose>
                            </button>
                            <c:if test="${not empty user}">
                                <a href="${pageContext.request.contextPath}/users" class="btn btn-secondary" style="flex: 1;" id="btn-cancel-user">Cancel</a>
                            </c:if>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
