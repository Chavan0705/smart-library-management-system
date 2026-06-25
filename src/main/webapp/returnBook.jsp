<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="com.library.dao.IssueBookDAO" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Return Book - Library System</title>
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
                <li><a href="${pageContext.request.contextPath}/users" id="nav-users"><span>Users</span></a></li>
                <li><a href="${pageContext.request.contextPath}/issueBook" id="nav-issue"><span>Issue Book</span></a></li>
                <li class="active"><a href="${pageContext.request.contextPath}/returnBook" id="nav-return"><span>Return Book</span></a></li>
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
                <h1 class="page-title">Return Book Processing</h1>
                <div class="admin-badge" id="admin-badge-info">Admin: ${sessionScope.adminUser}</div>
            </div>

            <!-- Toast alerts for return messages -->
            <c:if test="${not empty message}">
                <div class="alert <c:choose><c:when test='${message.contains("Fine charged: ₹0")}'>alert-success</c:when><c:when test='${message.contains("returned")}'>alert-warning</c:when><c:otherwise>alert-danger</c:otherwise></c:choose>" id="alert-response-message">
                    <span>${message}</span>
                </div>
            </c:if>

            <div class="content-grid">
                <!-- Left: List of Overdue/Active Loans with Live Fines -->
                <div class="glass-card" style="padding-top: 1.5rem;">
                    <div style="margin-bottom: 1.5rem;">
                        <h2 style="font-size: 1.25rem; font-weight: 600;">Active Checkouts Overview</h2>
                    </div>

                    <div class="table-responsive">
                        <table id="returns-overview-table">
                            <thead>
                                <tr>
                                    <th>Book Title</th>
                                    <th>User Name</th>
                                    <th style="text-align: center;">Due Date</th>
                                    <th style="text-align: center;">Days Overdue</th>
                                    <th style="text-align: center;">Est. Fine</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty issuedList}">
                                        <c:forEach var="ib" items="${issuedList}">
                                            <%-- Compute live overdue days and estimated fine --%>
                                            <jsp:useBean id="today" class="java.util.Date"/>
                                            <c:set var="due" value="${ib.dueDate}"/>
                                            <c:set var="now" value="<%= LocalDate.now() %>"/>
                                            <c:set var="isOverdue" value="${due.isBefore(now)}"/>
                                            
                                            <tr class="${isOverdue ? 'overdue-row' : ''}">
                                                <td style="font-weight: 500; color: #fff;">${ib.book.title}</td>
                                                <td>${ib.user.name}</td>
                                                <td style="text-align: center;">${ib.dueDate}</td>
                                                <td style="text-align: center;">
                                                    <c:choose>
                                                        <c:when test="${isOverdue}">
                                                            <span style="color: var(--danger); font-weight: 600;">
                                                                <%= java.time.temporal.ChronoUnit.DAYS.between((java.time.LocalDate)pageContext.getAttribute("due"), (java.time.LocalDate)pageContext.getAttribute("now")) %> days
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color: var(--text-secondary);">On Time</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td style="text-align: center;">
                                                    <c:choose>
                                                        <c:when test="${isOverdue}">
                                                            <span class="badge badge-danger">
                                                                ₹<%= IssueBookDAO.calculateFine((java.time.LocalDate)pageContext.getAttribute("due"), (java.time.LocalDate)pageContext.getAttribute("now")) %>
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge badge-success">₹0.00</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="5" style="text-align: center; color: var(--text-secondary); padding: 2rem;">
                                                No books are currently checked out.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Right: Check In Form -->
                <div class="glass-card">
                    <h2 style="font-size: 1.25rem; font-weight: 600; margin-bottom: 1.25rem;">Check In Book</h2>

                    <form action="${pageContext.request.contextPath}/returnBook" method="post" id="return-form">
                        <div class="form-group" style="margin-bottom: 1.5rem;">
                            <label for="issuedBookId">Select Book to Return</label>
                            <select id="issuedBookId" name="issuedBookId" required>
                                <option value="" disabled selected>-- Select Issued Book --</option>
                                <c:forEach var="ib" items="${issuedList}">
                                    <option value="${ib.id}">
                                        ${ib.book.title} → ${ib.user.name} (Due: ${ib.dueDate})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-primary" style="width: 100%;" id="btn-submit-return">Process Return</button>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
