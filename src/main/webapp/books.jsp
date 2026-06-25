<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Management - Library System</title>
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
                <li class="active"><a href="${pageContext.request.contextPath}/books" id="nav-books"><span>Books</span></a></li>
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

        <!-- Main Content -->
        <main class="main-content">
            <div class="header-container">
                <h1 class="page-title">Manage Books Catalog</h1>
                <div class="admin-badge" id="admin-badge-info">Admin: ${sessionScope.adminUser}</div>
            </div>

            <div class="content-grid">
                <!-- Left: Catalog List and Search -->
                <div class="glass-card" style="padding-top: 1rem;">
                    <div class="action-bar">
                        <h2 style="font-size: 1.25rem; font-weight: 600;">Book Inventory</h2>
                        <form action="${pageContext.request.contextPath}/books" method="get" class="search-box" id="book-search-form">
                            <input type="hidden" name="action" value="search"/>
                            <input type="text" name="keyword" placeholder="Search by title, author, ISBN, category..." value="${searchTerm}" id="search-keyword"/>
                            <button type="submit" class="btn btn-primary btn-sm" id="btn-search-submit">Search</button>
                            <c:if test="${not empty searchTerm}">
                                <a href="${pageContext.request.contextPath}/books" class="btn btn-secondary btn-sm" id="btn-search-clear">Clear</a>
                            </c:if>
                        </form>
                    </div>

                    <div class="table-responsive">
                        <table id="books-table">
                            <thead>
                                <tr>
                                    <th>Title</th>
                                    <th>Author</th>
                                    <th>ISBN</th>
                                    <th>Category</th>
                                    <th style="text-align: center;">Qty</th>
                                    <th style="text-align: center;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty books}">
                                        <c:forEach var="b" items="${books}">
                                            <tr>
                                                <td style="font-weight: 500; color: #fff;">${b.title}</td>
                                                <td>${b.author}</td>
                                                <td><code>${b.isbn}</code></td>
                                                <td><span class="badge badge-warning">${b.category}</span></td>
                                                <td style="text-align: center;">
                                                    <c:choose>
                                                        <c:when test="${b.quantity > 0}">
                                                            <span class="badge badge-success" style="min-width: 40px; justify-content: center;">${b.quantity}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge badge-danger" style="min-width: 40px; justify-content: center;">0</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td style="text-align: center;">
                                                    <div style="display: flex; gap: 0.5rem; justify-content: center;">
                                                        <a href="${pageContext.request.contextPath}/books?action=edit&id=${b.id}" class="btn btn-secondary btn-sm" id="edit-book-${b.id}">Edit</a>
                                                        <a href="${pageContext.request.contextPath}/books?action=delete&id=${b.id}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this book?');" id="delete-book-${b.id}">Delete</a>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" style="text-align: center; color: var(--text-secondary); padding: 2rem;">
                                                No books found in inventory.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Right: Add / Edit Form -->
                <div class="glass-card">
                    <h2 style="font-size: 1.25rem; font-weight: 600; margin-bottom: 1.25rem;" id="form-heading">
                        <c:choose>
                            <c:when test="${not empty book}">Edit Book Details</c:when>
                            <c:otherwise>Add New Book</c:otherwise>
                        </c:choose>
                    </h2>

                    <form action="${pageContext.request.contextPath}/books" method="post" id="book-form">
                        <input type="hidden" name="id" value="${book.id}"/>

                        <div class="form-group" style="margin-bottom: 1rem;">
                            <label for="title">Book Title</label>
                            <input type="text" id="title" name="title" value="${book.title}" required placeholder="e.g. The Great Gatsby"/>
                        </div>

                        <div class="form-group" style="margin-bottom: 1rem;">
                            <label for="author">Author</label>
                            <input type="text" id="author" name="author" value="${book.author}" required placeholder="e.g. F. Scott Fitzgerald"/>
                        </div>

                        <div class="form-group" style="margin-bottom: 1rem;">
                            <label for="isbn">ISBN</label>
                            <input type="text" id="isbn" name="isbn" value="${book.isbn}" required placeholder="e.g. 9780743273565"/>
                        </div>

                        <div class="form-group" style="margin-bottom: 1rem;">
                            <label for="category">Category</label>
                            <input type="text" id="category" name="category" value="${book.category}" required placeholder="e.g. Classic Literature"/>
                        </div>

                        <div class="form-group" style="margin-bottom: 1.5rem;">
                            <label for="quantity">Quantity in Stock</label>
                            <input type="number" id="quantity" name="quantity" value="${book.quantity != null ? book.quantity : 1}" min="0" required/>
                        </div>

                        <div style="display: flex; gap: 0.5rem;">
                            <button type="submit" class="btn btn-primary" style="flex: 1;" id="btn-submit-book">
                                <c:choose>
                                    <c:when test="${not empty book}">Update Book</c:when>
                                    <c:otherwise>Save Book</c:otherwise>
                                </c:choose>
                            </button>
                            <c:if test="${not empty book}">
                                <a href="${pageContext.request.contextPath}/books" class="btn btn-secondary" style="flex: 1;" id="btn-cancel-book">Cancel</a>
                            </c:if>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
