<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Pin - PinBoard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <main class="form-container">
        <h2>Edit your Pin</h2>
        
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        - URL Servlet: "edit-pin"
        - Method: "POST"
        - Input 1: name="pin_id" (HIDDEN)
        - Input 2: name="title"
        - Input 3: name="description"
        
        Ferel, Anda juga perlu Servlet "GET" untuk halaman ini
        yang mengambil data pin dan mengisinya ke 'value' di bawah.
        --%>
        
        <form action="edit-pin" method="POST" class="auth-form">
            <%-- Nanti, Ferel akan mengisi 'value' ini dengan ID pin asli --%>
            <input type="hidden" name="pin_id" value="1"> 
            
            <div class="form-group">
                <label for="title">Title</label>
                <%-- Nanti, Ferel akan mengisi 'value' ini dengan data asli --%>
                <input type="text" id="title" name="title" value="A Dog (Static)" required>
            </div>
            <div class="form-group">
                <label for="description">Description (Optional)</label>
                <%-- Nanti, Ferel akan mengisi 'value' ini dengan data asli --%>
                <textarea id="description" name="description">This is a static description...</textarea>
            </div>
            <div class="form-group">
                <button type="submit" class="btn-primary">Save Changes</button>
            </div>
        </form>
    </main>

</body>
</html>