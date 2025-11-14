<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- 
PERBAIKAN: Comment-out import
<%-- 
<%@ page import="java.util.List" %>
<%@ page import="com.example.pinboard.model.Pin" %>
<%@ page import="com.example.pinboard.model.User" %>
--%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <main class="container">
        
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        Servlet untuk halaman ini (misal: ProfileServlet di URL "/profile")
        perlu mengambil data user dari session.
        Lalu, ambil DUA daftar pin dari database:
        1. Pin yang dibuat user (createdPins)
        2. Pin yang disimpan user (savedPins)
        Kirim semua data itu ke halaman ini.
        
        request.setAttribute("profileUser", userObject);
        request.setAttribute("createdPins", createdPinsList);
        request.setAttribute("savedPins", savedPinsList);
        --%>

        <!-- Data Statis (Placeholder) -->
        <div class="profile-header">
            <div class="profile-pic-large">T</div>
            <h1>Torik (Static)</h1>
            <p class="profile-email">torik@example.com (Static)</p>
            <a href="edit-profile.jsp" class="btn-edit-profile">Edit Profile</a>
        </div>
        
        <%-- 
        PERBAIKAN: Comment-out logika Java
        <%
            // User user = (User) request.getAttribute("profileUser");
            if (false) { // Ganti 'false' dengan 'user != null' nanti
        %>
            <div class="profile-header">
                <div class="profile-pic-large"><%= user.getName().substring(0, 1).toUpperCase() %></div>
                <h1><%= user.getName() %></h1>
                <p class="profile-email"><%= user.getEmail() %></p>
                <a href="edit-profile.jsp" class="btn-edit-profile">Edit Profile</a>
            </div>
        <% } %>
        --%>
        

        <div class="profile-tabs">
            <a href="javascript:void(0)" class="tab-link active" onclick="showTab('created')">Created</a>
            <a href="javascript:void(0)" class="tab-link" onclick="showTab('saved')">Saved</a>
        </div>
        
        <div class="tab-content">
            <!-- Grid untuk "Created Pins" -->
            <div id="created" class="pin-grid active">
                <%-- Nanti, Ferel akan mengisi "createdPins" di sini --%>
                
                <!-- Data Statis -->
                <a href="pin-detail.jsp" class="pin-card-link">
                    <div class="pin-card">
                        <img src="https://images.unsplash.com/photo-1530281700549-e82e7bf110d6?w=400&q=80" alt="Contoh Pin 1">
                        <h3 class="pin-title">My Created Pin 1</h3>
                    </div>
                </a>
                <!-- <p style="display:none;">No created pins yet.</p> -->
            </div>

            <!-- Grid untuk "Saved Pins" (tersembunyi dulu) -->
            <div id="saved" class="pin-grid">
                <%-- Nanti, Ferel akan mengisi "savedPins" di sini --%>
                
                <!-- Data Statis -->
                <a href="pin-detail.jsp" class="pin-card-link">
                    <div class="pin-card">
                        <img src="https://images.unsplash.com/photo-1519014816548-bf58b35ba69a?w=400&q=80" alt="Contoh Pin 2">
                        <h3 class="pin-title">My Saved Pin 1</h3>
                    </div>
                </a>
                <!-- <p style="display:none;">No saved pins yet.</p> -->
            </div>
        </div>

    </main>
    
    <script>
        // JavaScript sederhana untuk fungsionalitas tab
        function showTab(tabId) {
            document.querySelectorAll('.tab-content .pin-grid').forEach(grid => {
                grid.style.display = 'none';
                grid.classList.remove('active');
            });
            document.querySelectorAll('.profile-tabs .tab-link').forEach(link => {
                link.classList.remove('active');
            });
            
            document.getElementById(tabId).style.display = 'block';
            document.getElementById(tabId).classList.add('active');
            
            // Mencari link yang ber-onclick 'showTab('tabId')'
            document.querySelector(`.tab-link[onclick="showTab('${tabId}')"]`).classList.add('active');
        }
    </script>
</body>
</html>