<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f6f9;
            color: #333;
        }

        /* ===== HEADER ===== */
        .header {
            height: 70px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 50px;

            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.15);
        }

        .header h2 {
            font-size: 24px;
        }

        .header-user {
            font-size: 15px;
        }

        /* ===== CONTAINER ===== */
        .container {
            width: 90%;
            max-width: 1100px;
            margin: 35px auto;
        }

        /* ===== WELCOME ===== */
        .welcome {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;

            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
        }

        .welcome h3 {
            margin-bottom: 15px;
            color: #444;
        }

        .welcome p {
            margin: 8px 0;
            color: #666;
        }

        .welcome strong {
            color: #667eea;
        }

        /* ===== STATISTICS ===== */
        .section-title {
            margin-bottom: 15px;
            color: #333;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;

            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;

            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);

            text-align: center;
        }

        .stat-card .icon {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .stat-card h4 {
            color: #777;
            margin-bottom: 10px;
        }

        .stat-card .number {
            font-size: 30px;
            font-weight: bold;
            color: #667eea;
        }

        /* ===== TABLE ===== */
        .table-card {
            background: white;
            padding: 25px;
            border-radius: 12px;

            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);

            margin-bottom: 30px;
        }

        .table-card h3 {
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #667eea;
            color: white;
            padding: 13px;
            text-align: left;
        }

        td {
            padding: 13px;
            border-bottom: 1px solid #eee;
        }

        tr:hover td {
            background: #f8f9ff;
        }

        /* ===== BUTTONS ===== */
        .actions {
            display: flex;
            gap: 15px;

            background: white;
            padding: 25px;
            border-radius: 12px;

            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
        }

        .btn {
            display: inline-block;
            padding: 12px 20px;

            border-radius: 8px;

            text-decoration: none;
            font-weight: bold;

            transition: 0.3s;
        }

        .btn-student {
            background: #667eea;
            color: white;
        }

        .btn-student:hover {
            background: #5568d8;
            transform: translateY(-2px);
        }

        .btn-logout {
            background: #f1f1f1;
            color: #d93025;
        }

        .btn-logout:hover {
            background: #fdecea;
            transform: translateY(-2px);
        }

        /* ===== FOOTER ===== */
        .footer {
            text-align: center;
            padding: 25px;
            color: #888;
            font-size: 14px;
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 700px) {

            .header {
                padding: 0 20px;
            }

            .header-user {
                display: none;
            }

            .container {
                width: 94%;
            }

            .stats {
                grid-template-columns: 1fr;
            }

            .actions {
                flex-direction: column;
            }

            .btn {
                text-align: center;
            }
        }
    </style>
</head>

<body>

<!-- ===== HEADER ===== -->
<div class="header">

    <h2>📊 Dashboard</h2>

    <div class="header-user">
        Xin chào, <strong>${username}</strong>
    </div>

</div>


<!-- ===== MAIN CONTENT ===== -->
<div class="container">

    <!-- Thông tin người dùng -->
    <div class="welcome">

        <h3>👋 Thông tin người dùng</h3>

        <p>
            Xin chào:
            <strong>${username}</strong>
        </p>

        <p>
            Thời gian đăng nhập:
            <strong>${loginTime}</strong>
        </p>

    </div>


    <!-- Thống kê -->
    <h3 class="section-title">📈 Thống kê sinh viên</h3>

    <div class="stats">

        <div class="stat-card">

            <div class="icon">👨‍🎓</div>

            <h4>Tổng số sinh viên</h4>

            <div class="number">
                ${totalStudents}
            </div>

        </div>

        <div class="stat-card">

            <div class="icon">🏫</div>

            <h4>Số lớp</h4>

            <div class="number">
                ${studentsByClass.size()}
            </div>

        </div>

        <div class="stat-card">

            <div class="icon">📚</div>

            <h4>Quản lý</h4>

            <div class="number">
                ${totalStudents}
            </div>

        </div>

    </div>


    <!-- Sinh viên theo lớp -->
    <div class="table-card">

        <h3>🏫 Số sinh viên theo từng lớp</h3>

        <table>

            <thead>
            <tr>
                <th>Lớp</th>
                <th>Số sinh viên</th>
            </tr>
            </thead>

            <tbody>

            <c:forEach var="item" items="${studentsByClass}">

                <tr>

                    <td>
                            ${item.key}
                    </td>

                    <td>
                        <strong>${item.value}</strong>
                    </td>

                </tr>

            </c:forEach>

            </tbody>

        </table>

    </div>


    <!-- Chức năng -->
    <div class="actions">

        <a class="btn btn-student"
           href="${pageContext.request.contextPath}/students">

            👨‍🎓 Quản lý sinh viên

        </a>

        <a class="btn btn-logout"
           href="${pageContext.request.contextPath}/logout">

            🚪 Đăng xuất

        </a>

    </div>

</div>


<!-- ===== FOOTER ===== -->
<div class="footer">
    © 2026 - Hệ thống quản lý sinh viên
</div>

</body>
</html>