<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Profile - PinBoard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <main class="form-container">
        <h2>Edit Profile</h2>
        
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        - URL Servlet: "edit-profile"
        - Method: "POST"
        - Input 1: name="name"
        - Input 2: name="password" (isi password baru, biarkan kosong jika tidak ganti)
        --%>
        
        <form action="edit-profile" method="POST" class="auth-form">
            <div class="form-group">
                <label for="name">Your Name</label>
                <%-- Nanti, Ferel akan mengisi 'value' ini dengan data asli --%>
                <input type="text" id="name" name="name" value="Torik (Static)">
            </div>
            <div class="form-group">
                <label for="password">New Password</label>
                <input type="password" id="password" name="password" placeholder="Leave blank to keep current password">
            </div>
            <div class="form-group">
                <button type="submit" class="btn-primary">Save Changes</button>
            </div>
        </form>
    </main>

</body>
</html>