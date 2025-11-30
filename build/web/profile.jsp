<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Profile Details</title>
    <link rel="stylesheet" href="resources/css/styles.css" />
    <style>
        .card { 
            padding:18px; 
            border-radius:10px; 
            background:linear-gradient(180deg,#fff,#fbfdff); 
            box-shadow:0 6px 16px rgba(20,30,60,0.06); 
        }
        .profile-header { display:flex; gap:16px; align-items:center; }
        .avatar { 
            width:88px; 
            height:88px; 
            border-radius:50%; 
            background:#e9efff; 
            display:flex; 
            align-items:center; 
            justify-content:center; 
            font-weight:700; 
            color:#1f51a1; 
            font-size:20px; 
        }
        .field { margin-top:12px; }
        .field h4 { margin:0 0 6px 0; font-size:14px; color:#1f3b80; }
        .field p { margin:0; }
        .badge { 
            display:inline-block; 
            padding:6px 10px; 
            margin:6px 6px 0 0; 
            border-radius:16px; 
            background:#eef2ff; 
            color:#1f51a1; 
            font-weight:600; 
        }
    </style>
</head>
<body>
<div class="container">
    <header>
        <h1>Submitted Profile</h1>
    </header>

    <div class="card">

        <!-- Avatar (initials from name) -->
        <div class="profile-header">
            <div class="avatar">
                <%
                    String name = (String) request.getAttribute("name");
                    String initials = "";
                    if (name != null && !name.isEmpty()) {
                        String[] parts = name.split("\\s+");
                        for (int i = 0; i < Math.min(parts.length, 2); i++) {
                            initials += parts[i].substring(0, 1).toUpperCase();
                        }
                    }
                %>
                <%= initials %>
            </div>

            <div>
                <h2><%= name %></h2>
                <p><strong>Student ID:</strong> <%= request.getAttribute("studentId") %></p>
                <p><strong>Program:</strong> <%= request.getAttribute("program") %></p>
            </div>
        </div>

        <div class="field">
            <h4>Contact</h4>
            <p><a href="mailto:<%= request.getAttribute("email") %>"><%= request.getAttribute("email") %></a></p>
        </div>

        <div class="field">
            <h4>Hobbies</h4>
            <%
                String[] hobbies = (String[]) request.getAttribute("hobbies");
                if (hobbies != null && hobbies.length > 0) {
                    for (String h : hobbies) {
            %>
                        <span class="badge"><%= h %></span>
            <%
                    }
                } else {
            %>
                    <p>No hobbies provided.</p>
            <%
                }
            %>
        </div>

        <div class="field">
            <h4>Self Introduction</h4>
            <p><%= request.getAttribute("intro") %></p>
        </div>

        <div style="margin-top:14px;">
            <form action="index.html" method="get">
                <button type="submit">Back</button>
            </form>
        </div>
    </div>

    <footer>
        <small>Profile page generated using Servlet → JSP.</small>
    </footer>
</div>
</body>
</html>

