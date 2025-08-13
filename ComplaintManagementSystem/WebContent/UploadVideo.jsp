<%@ page import="java.io.*, java.util.*, javax.servlet.http.*, javax.servlet.ServletException" %>
<%@ page import="org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.DiskFileItemFactory, org.apache.commons.fileupload.servlet.ServletFileUpload" %>

<% 
// Directory to store uploaded videos
String uploadPath = application.getRealPath("") + File.separator + "videos";
File uploadDir = new File(uploadPath);
if (!uploadDir.exists()) {
    uploadDir.mkdir();
}

if (ServletFileUpload.isMultipartContent(request)) {
    try {
        List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
        
        for (FileItem item : multiparts) {
            if (!item.isFormField()) {
                String fileName = new File(item.getName()).getName();
                String filePath = uploadPath + File.separator + fileName;
                File storeFile = new File(filePath);
                item.write(storeFile);
                out.println("<h3>Video uploaded successfully: <a href='videos/" + fileName + "' target='_blank'>" + fileName + "</a></h3>");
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
</head>
<body>
    <h2>Upload a Video File</h2>
    <form action="upload.jsp" method="post" enctype="multipart/form-data">
        <input type="file" name="videoFile" accept="video/*" required>
        <button type="submit">Upload</button>
    </form>
</body>
</html>
