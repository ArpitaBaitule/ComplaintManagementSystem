<%@ page import="java.io.*, java.util.*, javax.servlet.http.*, javax.servlet.ServletException" %>
<%@ page import="org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.DiskFileItemFactory, org.apache.commons.fileupload.servlet.ServletFileUpload" %>

<% 
// Directory to store uploaded videos
String uploadPath = application.getRealPath("") + File.separator + "videos";
File uploadDir = new File(uploadPath);
if (!uploadDir.exists()) {
    uploadDir.mkdir();
}

String fileName = null;
String filePath = null;

if (ServletFileUpload.isMultipartContent(request)) {
    try {
        List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
        
        for (FileItem item : multiparts) {
            if (!item.isFormField()) {
                fileName = new File(item.getName()).getName();
                filePath = uploadPath + File.separator + fileName;
                File storeFile = new File(filePath);
                item.write(storeFile);
            }
        }
    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Upload failed: " + e.getMessage() + "</h3>");
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Upload Video</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
</head>
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            color: #333;
            margin: 0;
            padding: 0;
            background-image: url('images/5.jpg'); /* Replace with your image path */
            background-size: cover; /* Cover the entire body */
            background-position: center; /* Center the background */
            background-repeat: no-repeat; /* Prevent repeating */
        }

        /* Header Styles */
        .header {
            background: rgba(0, 0, 0, 0.7);
            padding: 20px 20px; /* Increased top and bottom padding for height */
            display: flex; /* Flexbox for horizontal layout */
            align-items: center; /* Center items vertically */
            justify-content: space-between; /* Space between logo and nav */
        }

        .header .logo img {
            width: 100px;
        }

        /* Navigation Styles */
        nav .navbar-nav {
            display: flex; /* Make nav items horizontal */
            list-style: none;
            padding: 0;
            margin: 0;
        }

        nav .navbar-nav .nav-link {
            color: #fff;
            padding: 10px 15px; /* Add some padding for better spacing */
            text-decoration: none;
        }

        /* Form Styles */
        .container {
            max-width: 550px;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.8); /* White background with transparency */
            border-radius: 8px; /* Rounded corners */
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.6); /* Subtle shadow */
            margin: 50px auto; /* Center horizontally with auto margins and add some top margin */
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
            font-size: 2rem;
            color: #333;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-weight: bold; /* Bold labels */
        }

        .form-control {
            width: 100%; /* Full-width input fields */
            padding: 10px; /* Padding for inputs */
            border: 1px solid #ccc; /* Light border */
            border-radius: 4px; /* Rounded input fields */
            box-sizing: border-box; /* Include padding in width */
        }

        .form-control:focus {
            border-color: #007bff; /* Highlight border on focus */
            outline: none; /* Remove default outline */
        }

        .btn {
            background-color: #007bff; /* Primary button color */
            color: white; /* Text color */
            padding: 10px 20px; /* Button padding */
            border: none; /* Remove default border */
            border-radius: 4px; /* Rounded button */
            cursor: pointer; /* Pointer cursor on hover */
            font-size: 1rem; /* Button text size */
            transition: background-color 0.3s; /* Transition for hover effect */
        }

        .btn:hover {
            background-color: #0056b3; /* Darker shade on hover */
        }
    </style>
<body>

   <header>
        <div class="header">
            <div class="logo">
                <a href="index.jsp"><img src="images/logo.png" alt="#" /></a>
            </div>
            <nav class="navbar navbar-expand-md navbar-dark">
                <ul class="navbar-nav">
                    <li class="nav-item active"><a class="nav-link" href="User_Dashboard.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="My_Complaint.jsp">My Complaint</a></li>
                    <li class="nav-item"><a class="nav-link" href="My_Solve_Complaint.jsp">Solved Complaint</a></li>
                    <li class="nav-item"><a class="nav-link" href="My_Sending_complaint.jsp">Pending Complaint</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
                </ul>
            </nav>
        </div>
    </header>
    <!-- end header -->
<div class="container">
    <h2>Upload a Video File</h2>
    <form action="upload.jsp" method="post" enctype="multipart/form-data">
        <input type="file" name="videoFile" accept="video/*" required>
        <button type="submit">Upload</button>
    </form>

    <% if (fileName != null) { %>
        <h3>Video Uploaded!
        
        <br/>Video Details:</h3>
        <p><strong>File Name:</strong> <%= fileName %></p>
      <!--   <p><strong>File Path:</strong> <%= filePath %></p>-->
      <!--  <p><strong>Download Link:</strong> <a href="videos/<%= fileName %>" download>Click Here</a></p> --> 

        <h3>Preview:</h3>
        <video width="400" controls>
            <source src="videos/<%= fileName %>" type="video/mp4">
            Your browser does not support the video tag.
        </video>
        <%@ page import="java.sql.*" %>
        <%
        try {
        	  Connection con = null;
              Statement stmt = null;
              ResultSet rs = null;
        	
            Class.forName("com.mysql.cj.jdbc.Driver"); // Update if necessary
            con = DriverManager.getConnection("jdbc:mysql://localhost:3307/student_complaint_management_system?useSSL=false&serverTimezone=UTC", "root", "root");
          
            
            HttpSession hs=request.getSession();
            String id= session.getAttribute("id").toString();
            String name= session.getAttribute("name").toString();
            
            PreparedStatement prstm=con.prepareStatement("insert into videos (video,name,uid)values(?,?,?)");
            prstm.setString(1,fileName);
            prstm.setString(2,name);
            prstm.setString(3,id);
            prstm.executeUpdate();
           
        
        
        }catch(Exception e){
        	out.println(""+e);
        }
        %>
    <% } %>	
    
    </div>

</body>
</html>
