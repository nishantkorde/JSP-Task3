<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Slip Summary</title>
</head>
<body>
<center>
  <h2>Employee Slip Summary</h2>

  <%
    String emp_name = request.getParameter("empname");
    int emp_id = Integer.parseInt(request.getParameter("empid"));

    int basic_sal = Integer.parseInt(request.getParameter("basicsal"));
    int allowance = Integer.parseInt(request.getParameter("allow"));
    int deduction = Integer.parseInt(request.getParameter("deduct"));

    int gross_sal = basic_sal + allowance;
    int net_sal = gross_sal - deduction;

  %>

  <table border="1" cellpadding="10">
    <tr>
      <th>Employee Name</th>
      <td><%= emp_name %></td>
    </tr>
    <tr>
      <th>Employee ID</th>
      <td><%= emp_id %></td>
    </tr>
    <tr>
      <th>Basic Salary</th>
      <td><%= basic_sal %></td>
    </tr>
    <tr>
      <th>Allowance</th>
      <td><%= allowance %></td>
    </tr>
    <tr>
      <th>Deduction Amount</th>
      <td><%= deduction %></td>
    </tr>
    <tr>
      <th>Gross Salary</th>
      <td><%= gross_sal %></td>
    </tr>
    <tr>
      <th>Net Salary</th>
      <td><%= net_sal %></td>
    </tr>
  </table>
</center>
</body>
</html>
