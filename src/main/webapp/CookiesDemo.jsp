<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cookie Result</title>
</head>
<body>
    <%
        // 1. Get the username from the form input
        String name = request.getParameter("username");

        if (name != null && !name.trim().isEmpty()) {
            // 2. Create a new Cookie object (Name, Value)
            Cookie userCookie = new Cookie("user_name", name);

            // 3. Set expiry time (e.g., 24 hours in seconds)
            userCookie.setMaxAge(60 * 60 * 24);

            // 4. Add the cookie to the response header
            response.addCookie(userCookie);
            
            out.println("<h2>Hello, " + name + "!</h2>");
            out.println("<p>Your name has been saved in a cookie.</p>");
        } else {
            out.println("<h2>No name provided!</h2>");
        }
    %>
    
    <br>
    <a href="your_form_page.jsp">Go Back</a>
</body>
</html>