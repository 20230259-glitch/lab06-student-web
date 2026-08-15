<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>403 - Không có quyền</title>
</head>

<body>

<h2 style="color: red;">
    403 - Forbidden
</h2>

<p>
    Bạn không có quyền thực hiện chức năng này.
</p>

<a href="${pageContext.request.contextPath}/dashboard">
    Quay về Dashboard
</a>

<br><br>

<a href="${pageContext.request.contextPath}/students">
    Xem danh sách sinh viên
</a>

</body>
</html>