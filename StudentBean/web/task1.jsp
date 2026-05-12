<%-- 
    Document   : task1
    Created on : 12 May 2026, 2:17:30 pm
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Task 1 : Scriplet & Bean</title>
    </head>
    <body>
        <h2>Student Information (Using Scriplet)</h2>
        
        <%
            StudentBean student = new StudentBean();
            student.setName("Ahmad Ali");
            student.setMatricNo("S123456");
        %>
        
        <p><strong>Name : </strong> <%=student.getName()%></p>
        <p><strong>Matric No : </strong> <%=student.getMatricNo()%></p>
    </body>
</html>
