<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Library Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="login-container">
        <div class="login-card">
            <h1 class="login-logo"><span>Antigravity</span> Library</h1>
            <p class="login-subtitle">Sign in to manage books and users</p>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger" id="login-error-alert">
                    <span>${error}</span>
                </div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/login" method="post" class="login-form" id="login-form">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="e.g. admin" required autocomplete="username"/>
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="••••••••" required autocomplete="current-password"/>
                </div>
                
                <button type="submit" class="btn btn-primary" style="margin-top: 1rem;" id="login-submit-btn">Sign In</button>
            </form>
        </div>
    </div>
</body>
</html>
