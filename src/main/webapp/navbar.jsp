<%-- 
Ini adalah komponen navbar. 
PERHATIAN: Bagian Java (JSP) di bawah ini sengaja di-comment
agar tidak menyebabkan error 500 sebelum Ferel (Backend) membuat class User.
--%>
<nav class="navbar">
    <a href="index.jsp" class="logo">PinBoard</a>
    
    <div class="nav-links">
        <a href="index.jsp" class="active">Home</a>
        <a href="upload.jsp">Create</a>
    </div>

    <div class="nav-auth">
        <%-- 
        KONTRAK UNTUK FEREL (Backend):
        Saat login, simpan object User di session dengan nama "loggedInUser".
        (contoh: session.setAttribute("loggedInUser", userObject))
        
        TUGAS ANDA (TORIK):
        Nanti, uncomment (hapus <%-- dan --%>) blok JSP ini untuk
        mengganti tombol Login/Register dengan info profil.
        --%>

        <%-- 
        BLOK DINAMIS (DI-COMMENT DULU UNTUK FIX ERROR 500)
        
        <%@ page import="com.example.pinboard.model.User" %> 
        <% 
          User loggedInUser = (User) session.getAttribute("loggedInUser");
          if (loggedInUser != null) { 
        %>
            <a href="profile.jsp" class="profile-pic">
                 <%= loggedInUser.getName().substring(0, 1).toUpperCase() %>
            </a>
            <form action="logout" method="POST" style="display: inline;">
                 <button type="submit" class="auth-link login-btn">Log Out</button>
            </form>
        <% 
          } else {
        %> 
        --%>
            <!-- Tampilan default (statis) jika belum login -->
            <a href="login.jsp" class="auth-link login-btn">Log In</a>
            <a href="register.jsp" class="auth-link register-btn">Sign Up</a>
        <%--
        <% 
          } 
        %>
        --%>
    </div>
</nav>