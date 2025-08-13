<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>CMS_PROJECT-BY ARPITA</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/responsive.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
    <style>
        body {
            background-image: url('images/back.jpeg'); /* Replace with your background image path */
            background-size: cover;
            background-position: center;
        }
         .complaint-box {
        background-color: rgba(255, 255, 255, 0.3);
        border-radius: 12px;
        padding: 15px;
        max-height: 600px;
        overflow-y: auto;
        width: 50%; /* Adjusted width */
        margin: 20px auto; /* Center the box vertically */
        float: right; /* Align to the right */
    }
        .suggestion-input {
            display: none;
            margin-top: 10px;
            width: 100%;
            max-width: 200px;
            height: 30px;
        }
    </style>
    <script>
        function toggleSuggestionInput(complaintId) {
            const input = document.getElementById('suggestion-' + complaintId);
            input.style.display = input.style.display === 'none' ? 'inline' : 'none';
            if (input.style.display === 'inline') {
                input.focus();
            }
        }

        function submitSuggestion(type, description, suggestionInputId) {
            const suggestion = document.getElementById(suggestionInputId).value;
            if (suggestion) {
                const xhr = new XMLHttpRequest();
                xhr.open("POST", "", true);
                xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                xhr.onreadystatechange = function () {
                    if (xhr.readyState === 4 && xhr.status === 200) {
                        alert("Suggestion submitted successfully!");
                        location.reload();
                    }
                };
                xhr.send("type=" + encodeURIComponent(type) + "&description=" + encodeURIComponent(description) + "&suggestion=" + encodeURIComponent(suggestion));
            } else {
                alert("Please enter a suggestion.");
            }
        }
    </script>
</head>
<body class="main-layout" style="background-color:#ffffff;">
    <header>
        <div class="header">
            <div class="container-fluid">
                <div class="row d_flex">
                    <div class="col-md-2 col-sm-3 col logo_section">
                        <div class="full">
                            <div class="center-desk">
                                <div class="logo">
                                    <a href="index.jsp"><img src="images/logo.png" alt="#" /></a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-8 col-sm-9">
                        <nav class="navigation navbar navbar-expand-md navbar-dark">
                            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarsExample04" aria-controls="navbarsExample04" aria-expanded="false" aria-label="Toggle navigation">
                                <span class="navbar-toggler-icon"></span>
                            </button>
                            <div class="collapse navbar-collapse" id="navbarsExample04">
                                <ul class="navbar-nav mr-auto">
                                    <li class="nav-item active"><a class="nav-link" href="index.jsp">Home</a></li>
                                    <li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
                                    <li class="nav-item"><a class="nav-link" href="Registration.jsp">Registration</a></li>
                                    <li class="nav-item"><a class="nav-link" href="User_Login.jsp">User Login</a></li>
                                    <li class="nav-item"><a class="nav-link" href="Admin_Login.jsp">Admin Login</a></li>
                                </ul>
                            </div>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </header>
    
    <br/><br/><br/><br/><br/><br/>
    
    <div class="row">
    <div class="col-md-6">
    
   <h2>Complaints</h2>
            <table class="table">
                <thead>
                    <tr>
                        <th>Type</th>
                        <th>Subject/Issue</th>
                        <th>Description</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        String url = "jdbc:mysql://localhost:3307/student_complaint_management_system?useSSL=false&serverTimezone=UTC";
                        String user = "root";
                        String password = "root";
                        Connection conn = null;
                        Statement stmt = null;
                        ResultSet rs = null;

                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            conn = DriverManager.getConnection(url, user, password);
                            stmt = conn.createStatement();

                            // Unified query for both student and faculty complaints
                            String query = "SELECT 'Student' AS type, issue_type AS subject, description FROM complaints " +
                                           "UNION ALL " +
                                           "SELECT 'Faculty' AS type, subject, description FROM faculty_complaint";
                            rs = stmt.executeQuery(query);

                            if (!rs.isBeforeFirst()) {
                                out.println("<tr><td colspan='4'>No complaints found.</td></tr>");
                            } else {
                                int complaintId = 0;
                                while (rs.next()) {
                                    complaintId++;
                    %>
                    <tr>
                        <td><%= rs.getString("type") %></td>
                        <td><%= rs.getString("subject") %></td>
                        <td><%= rs.getString("description") %></td>
                        <td>
                           <button class="btn btn-primary" onclick="toggleSuggestionInput(<%= complaintId %>)">Suggest</button>
                            <input type="text" id="suggestion-<%= complaintId %>" class="suggestion-input" placeholder="Enter suggestion..." /><br/><br/>
                            <button class="btn btn-success" onclick="submitSuggestion('<%= rs.getString("type") %>', '<%= rs.getString("description") %>', 'suggestion-<%= complaintId %>')">Submit</button>
                        </td>
                    </tr>
                    <%
                                }
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
                            if (stmt != null) try { stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                            if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                        }
                    %>
                </tbody>
            </table>
    
    
    </div>
    <div class="col-md-6">
    <br/>
    <br/>
    <br/>
    <h1 style="font-size:80px;">
    
    Complaint 
    <br/>
    Management 
        <br/>
    System</h1>
    
    
    
    </div>
    </div>
    
    
        <div class="container mt-4">
        
        <%
            // Handle suggestion submission
            String type = request.getParameter("type");
            String description = request.getParameter("description");
            String suggestion = request.getParameter("suggestion");

            if (type != null && description != null && suggestion != null) {
                try {
                    conn = DriverManager.getConnection(url, user, password);
                    String sql = "INSERT INTO suggestions (type, description, suggestion) VALUES (?, ?, ?)";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, type);
                    pstmt.setString(2, description);
                    pstmt.setString(3, suggestion);
                    pstmt.executeUpdate();
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
            }
        %>
    </div>

    <script src="js/jquery.min.js"></script>
    <script src="js/bootstrap.bundle.min.js"></script>
    <script src="js/custom.js"></script>
</body>
</html>
