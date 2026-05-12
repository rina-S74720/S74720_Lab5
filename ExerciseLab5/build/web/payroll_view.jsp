<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Employee Payroll System</title>
    </head>

    <body>

        <h2>Employee Payroll List</h2>

        <table border="1" cellpadding="8">

            <thead>
                <tr style="background-color: lightgray;">
                    <th>No</th>
                    <th>Employee ID</th>
                    <th>Name</th>
                    <th>Department</th>
                    <th>Basic Salary (RM)</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach items="${employeeList}" var="emp" varStatus="status">

                    <tr>
                        <td>${status.count}</td>
                        <td>${emp.empId}</td>
                        <td>${emp.name}</td>
                        <td>${emp.department}</td>
                        <td>${emp.basicSalary}</td>

                        <td>
                            <c:choose>

                                <c:when test="${emp.basicSalary >= 3000}">
                                    Senior
                                </c:when>

                                <c:otherwise>
                                    Junior
                                </c:otherwise>

                            </c:choose>
                        </td>

                    </tr>

                </c:forEach>

            </tbody>

        </table>

    </body>
</html>