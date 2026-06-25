<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Issue Book - Library System</title>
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
                <li class="active"><a href="${pageContext.request.contextPath}/issueBook" id="nav-issue"><span>Issue Book</span></a></li>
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
                <h1 class="page-title">Issue Book Transactions</h1>
                <div class="admin-badge" id="admin-badge-info">Admin: ${sessionScope.adminUser}</div>
            </div>

            <!-- Toast alert for operation responses -->
            <c:if test="${not empty message}">
                <div class="alert <c:choose><c:when test='${message.contains("successfully")}'>alert-success</c:when><c:otherwise>alert-danger</c:otherwise></c:choose>" id="alert-response-message">
                    <span>${message}</span>
                </div>
            </c:if>

            <div class="content-grid">
                <!-- Left: Currently Issued Books List -->
                <div class="glass-card" style="padding-top: 1.5rem;">
                    <div style="margin-bottom: 1.5rem;">
                        <h2 style="font-size: 1.25rem; font-weight: 600;">Active Loans</h2>
                    </div>

                    <div class="table-responsive">
                        <table id="issued-table">
                            <thead>
                                <tr>
                                    <th>Book Title</th>
                                    <th>Issued To</th>
                                    <th style="text-align: center;">Issue Date</th>
                                    <th style="text-align: center;">Due Date</th>
                                    <th style="text-align: center;">Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty issuedList}">
                                        <c:forEach var="ib" items="${issuedList}">
                                            <tr>
                                                <td style="font-weight: 500; color: #fff;">${ib.book.title}</td>
                                                <td>${ib.user.name}</td>
                                                <td style="text-align: center;">${ib.issueDate}</td>
                                                <td style="text-align: center;">${ib.dueDate}</td>
                                                <td style="text-align: center;">
                                                    <span class="badge badge-danger">${ib.status}</span>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="5" style="text-align: center; color: var(--text-secondary); padding: 2rem;">
                                                No active book loans. Set up a new loan on the right.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Right: Issue Form -->
                <div class="glass-card">
                    <h2 style="font-size: 1.25rem; font-weight: 600; margin-bottom: 1.25rem;">New Book Loan</h2>

                    <form action="${pageContext.request.contextPath}/issueBook" method="post" id="issue-form">
                        <div class="form-group" style="margin-bottom: 1.25rem;">
                            <label for="userId">Select User</label>
                            <select id="userId" name="userId" required>
                                <option value="" disabled selected>-- Select a Member --</option>
                                <c:forEach var="u" items="${users}">
                                    <option value="${u.id}">${u.name} (${u.email})</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group" style="margin-bottom: 1.25rem;">
                            <label for="bookId">Select Book</label>
                            <select id="bookId" name="bookId" required>
                                <option value="" disabled selected>-- Select a Book --</option>
                                <c:forEach var="bk" items="${books}">
                                    <option value="${bk.id}">${bk.title} (Available: ${bk.quantity})</option>
                                </c:forEach>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-primary" style="width: 100%;" id="btn-submit-issue">Issue Book</button>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
