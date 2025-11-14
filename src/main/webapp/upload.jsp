<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upload Pin - PinBoard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <main class="form-container">
        <h2>Upload your Pin</h2>
        
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        - URL Servlet: "upload"
        - Method: "POST"
        - Tipe Form: "multipart/form-data" (PENTING untuk file upload!)
        - Input 1: name="image" (tipe file)
        - Input 2: name="title"
        - Input 3: name="description"
        --%>
        
        <form action="upload" method="POST" enctype="multipart/form-data" class="auth-form">
            <div class="form-group">
                <label for="image">Choose a file (jpg, png)</label>
                <input type="file" id="image" name="image" accept="image/*" required style="padding: 10px 0; border: none; background: none;">
            </div>
            <div class="form-group">
                <label for="title">Title</label>
                <input type="text" id="title" name="title" required>
            </div>
            <div class="form-group">
                <label for="description">Description (Optional)</label>
                <textarea id="description" name="description"></textarea>
            </div>
            <div class="form-group">
                <button type="submit" class="btn-primary">Save Pin</button>
            </div>
        </form>
    </main>

</body>
</html>