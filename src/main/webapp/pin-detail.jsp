<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- 
PERBAIKAN: Comment-out import
<%-- 
<%@ page import="com.example.pinboard.model.Pin" %>
--%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pin Detail</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <main class="container">
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        Servlet untuk halaman ini (misal: PinDetailServlet di URL "/pin-detail")
        perlu mengambil "id" dari URL (request.getParameter("id")).
        Lalu, kirim data pin ke halaman ini dengan nama attribute "pin".
        Dan kirim status apakah pin ini milik user, dengan nama "isOwner" (boolean)
        Dan kirim status apakah pin ini sudah di-save, dengan nama "isSaved" (boolean)
        
        request.setAttribute("pin", pinObject);
        request.setAttribute("isOwner", true/false);
        request.setAttribute("isSaved", true/false);
        --%>
        
        <%-- 
        PERBAIKAN: Comment-out logika Java
        <%
          // Pin pin = (Pin) request.getAttribute("pin");
          // Boolean isOwner = (Boolean) request.getAttribute("isOwner");
          // Boolean isSaved = (Boolean) request.getAttribute("isSaved");
          if (true) { // Ganti 'true' dengan 'pin != null'
        %>
        --%>
        <div class="pin-detail-container">
            <div class="pin-detail-image">
                <!-- Data Statis -->
                <img src="https://images.unsplash.com/photo-1517849845537-4d257902454a?w=800&q=80" alt="Pin Image">
                
                <!-- Data Dinamis (Gunakan ini nanti) -->
                <%-- <img src="<%= pin.getImagePath() %>" alt="<%= pin.getTitle() %>"> --%>
            </div>
            <div class="pin-detail-info">
                <!-- Data Statis -->
                <h1>A Dog (Static)</h1>
                <p>This is a static description for the pin. The real description will come from the backend. This dog is very cute and is looking at the camera.</p>
                
                <!-- Data Dinamis (Gunakan ini nanti) -->
                <%-- 
                <h1><%= pin.getTitle() %></h1>
                <p><%= pin.getDescription() %></p>
                --%>

                <div class="pin-detail-actions">
                    <%-- 
                    KONTRAK UNTUK FEREL (Backend):
                    - Tombol Save/Unsave: Kirim ke Servlet "save" dengan "pin_id" dan "action" (save/unsave)
                    - Tombol Download: Link langsung ke file gambar
                    - Tombol Edit/Delete: Hanya muncul jika "isOwner" == true
                    --%>
                    
                    <!-- Form untuk "Save Pin" (Statis) -->
                    <form action="save" method="POST">
                        <input type="hidden" name="action" value="save">
                        <input type="hidden" name="pin_id" value="1"> <%-- Ganti "1" dengan <%= pin.getId() %> --%>
                        <button type="submit" class="btn btn-primary-action">Save</button>
                    </form>
                    
                    <!-- Tombol Download (Statis) -->
                    <a href="https://images.unsplash.com/photo-1517849845537-4d257902454a?w=800&q=80" download="pin-image.jpg" class="btn btn-secondary-action">
                        Download
                    </a>
                    
                    <!-- Tombol Edit/Delete (Statis - pura2 kita owner) -->
                    <a href="edit-pin.jsp?id=1" class="btn btn-secondary-action">Edit</a> <%-- Ganti "1" dengan <%= pin.getId() %> --%>
                    <form action="delete" method="POST" style="display: inline;">
                        <input type="hidden" name="pin_id" value="1"> <%-- Ganti "1" dengan <%= pin.getId() %> --%>
                        <button type="submit" class="btn btn-danger-action">Delete</button>
                    </form>
                    
                </div>
            </div>
        </div>
        <%-- 
        <%
          } else {
        %>
            <h1 class="page-title">Pin not found.</h1>
        <%
          }
        %>
        --%>
    </main>

</body>
</html>