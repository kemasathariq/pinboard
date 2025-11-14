<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - PinBoard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <main class="form-container">
        <h2>Log In</h2>
        
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        - URL Servlet: "login"
        - Method: "POST"
        - Input 1: name="email"
        - Input 2: name="password"
        --%>
        
        <form action="login" method="POST" class="auth-form">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <div class="form-group">
                <button type="submit" class="btn-primary">Log In</button>
            </div>
        </form>
        
        <p class="form-switch-link">Don't have an account? <a href="register.jsp">Sign up</a></p>
    </main>

</body>
</html>