<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- 
PERBAIKAN:
Kita akan meng-comment-kan import Java untuk sementara.
Eclipse error karena Ferel (Backend) belum membuat file "Pin.java".
Kita akan uncomment ini lagi di Hari 4-5.
--%>
<%-- 
<%@ page import="java.util.List" %>
<%@ page import="com.example.pinboard.model.Pin" %> 
--%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>PinBoard - Modern Visuals</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <jsp:include page="navbar.jsp" />

    <main class="container">
        
        <div class="pin-grid">
            
            <%-- 
            PERBAIKAN:
            Seluruh blok logika Java ini kita comment-kan dulu
            sampai Ferel (Backend) siap mengirimkan data "pinList".
            Fokus Anda sekarang adalah mendesain "DATA STATIS" di bawah.
            --%>
            <%-- 
            <%
              // KONTRAK UNTUK FEREL: Kirim data pin ke halaman ini dengan nama "pinList"
              // List<Pin> pinList = (List<Pin>) request.getAttribute("pinList");
              if (false) { // Ganti 'false' dengan 'pinList != null && !pinList.isEmpty()' nanti
                  // for (Pin pin : pinList) {
            %>
                    <a href="pin-detail.jsp?id=<%= pin.getId() %>" class="pin-card-link">
                        <div class="pin-card">
                            <img src="<%= pin.getImagePath() %>" alt="<%= pin.getTitle() %>">
                        </div>
                    </a>
            <%
                  // }
              } else {
            %>
                <p>No pins found. Be the first to upload!</p>
            <%
              }
            %>
            --%>
            
            <!-- DATA STATIS (FOKUS ANDA DI SINI) - Gunakan ini untuk mendesain -->
            <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1517849845537-4d257902454a?w=400&q=80" alt="Contoh Pin 1">
                    <h3 class="pin-title">A Dog</h3>
                </div>
            </a>
            <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&q=80" alt="Contoh Pin 2">
                    <h3 class="pin-title">A Man</h3>
                </div>
            </a>
            <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=400&q=80" alt="Contoh Pin 3">
                    <h3 class="pin-title">Another Dog</h3>
                </div>
            </a>
             <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1583512603805-3d6094c83693?w=400&q=80" alt="Contoh Pin 4">
                    <h3 class="pin-title">Happy Dog</h3>
                </div>
            </a>
            <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&q=80" alt="Contoh Pin 5">
                    <h3 class="pin-title">A Woman</h3>
                </div>
            </a>
            <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1530281700549-e82e7bf110d6?w=400&q=80" alt="Contoh Pin 6">
                    <h3 class="pin-title">Dog Looking Away</h3>
                </div>
            </a>
            <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1598128556708-1591a32049d5?w=400&q=80" alt="Contoh Pin 7">
                    <h3 class="pin-title">Architecture</h3>
                </div>
            </a>
            <a href="pin-detail.jsp" class="pin-card-link">
                <div class="pin-card">
                    <img src="https://images.unsplash.com/photo-1519014816548-bf58b35ba69a?w=400&q=80" alt="Contoh Pin 8">
                    <h3 class="pin-title">Vintage Car</h3>
                </div>
            </a>
            <!-- Akhir Data Statis -->
        </div>
    </main>
</body>
</html>