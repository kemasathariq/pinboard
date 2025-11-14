<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign Up - PinBoard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <main class="form-container">
        <h2>Create Account</h2>
        
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        - URL Servlet: "register"
        - Method: "POST"
        - Input 1: name="name"
        - Input 2: name="email"
        - Input 3: name="password"
        --%>
        
        <form action="register" method="POST" class="auth-form">
            <div class="form-group">
                <label for="name">Your Name</label>
                <input type="text" id="name" name="name" required>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <div class="form-group">
                <button type="submit" class="btn-primary">Sign Up</button>
            </div>
        </form>
        
        <p class="form-switch-link">Already have an account? <a href="login.jsp">Log in</a></p>
    </main>

</body>
</html>