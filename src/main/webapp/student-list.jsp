<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách sinh viên</title>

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

        /* ================= HEADER ================= */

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

        .header-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .header-right span {
            font-size: 14px;
        }

        .header-right a {
            color: white;
            text-decoration: none;
        }

        .header-right a:hover {
            text-decoration: underline;
        }


        /* ================= CONTAINER ================= */

        .container {
            width: 90%;
            max-width: 1150px;

            margin: 35px auto;
        }


        /* ================= PAGE TITLE ================= */

        .page-title {
            display: flex;
            align-items: center;
            justify-content: space-between;

            margin-bottom: 25px;
        }

        .page-title h2 {
            color: #333;
        }


        /* ================= BUTTON ================= */

        .btn {
            display: inline-block;

            padding: 11px 18px;

            border-radius: 8px;

            text-decoration: none;

            font-weight: bold;

            border: none;

            cursor: pointer;

            transition: 0.3s;
        }

        .btn-add {
            background: #28a745;
            color: white;
        }

        .btn-add:hover {
            background: #218838;
            transform: translateY(-2px);
        }

        .btn-search {
            background: #667eea;
            color: white;
        }

        .btn-search:hover {
            background: #5568d8;
        }

        .btn-all {
            background: #6c757d;
            color: white;
        }

        .btn-all:hover {
            background: #5a6268;
        }

        .btn-edit {
            background: #ffc107;
            color: #333;

            padding: 7px 12px;
        }

        .btn-edit:hover {
            background: #e0a800;
        }

        .btn-delete {
            background: #dc3545;
            color: white;

            padding: 7px 12px;
        }

        .btn-delete:hover {
            background: #c82333;
        }


        /* ================= CARD ================= */

        .card {
            background: white;

            padding: 25px;

            border-radius: 12px;

            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);

            margin-bottom: 25px;
        }


        /* ================= SEARCH ================= */

        .search-form {
            display: flex;
            gap: 10px;
        }

        .search-form input {
            flex: 1;

            padding: 12px 15px;

            border: 1px solid #ddd;

            border-radius: 8px;

            font-size: 15px;

            outline: none;
        }

        .search-form input:focus {
            border-color: #667eea;

            box-shadow: 0 0 5px rgba(102, 126, 234, 0.3);
        }


        /* ================= RESULT ================= */

        .result-title {
            margin-bottom: 20px;

            color: #444;
        }


        /* ================= TABLE ================= */

        table {
            width: 100%;

            border-collapse: collapse;

            overflow: hidden;

            border-radius: 8px;
        }

        th {
            background: #667eea;

            color: white;

            padding: 14px;

            text-align: left;
        }

        td {
            padding: 13px;

            border-bottom: 1px solid #eee;
        }

        tr:hover td {
            background: #f8f9ff;
        }

        .student-id {
            font-weight: bold;

            color: #667eea;
        }

        .actions {
            display: flex;

            gap: 8px;
        }


        /* ================= EMPTY ================= */

        .empty {
            padding: 25px;

            text-align: center;

            color: #d93025;

            background: #fdecea;

            border-radius: 8px;
        }

        .empty strong {
            color: #b3261e;
        }


        /* ================= FOOTER ================= */

        .footer {
            text-align: center;

            padding: 25px;

            color: #888;

            font-size: 14px;
        }


        /* ================= RESPONSIVE ================= */

        @media (max-width: 750px) {

            .header {
                padding: 0 20px;
            }

            .header-right span {
                display: none;
            }

            .container {
                width: 95%;
            }

            .page-title {
                flex-direction: column;

                align-items: flex-start;

                gap: 15px;
            }

            .search-form {
                flex-direction: column;
            }

            table {
                font-size: 13px;
            }

            th,
            td {
                padding: 9px;
            }

            .actions {
                flex-direction: column;
            }
        }
    </style>
</head>


<body>


<!-- ================= HEADER ================= -->

<div class="header">

    <h2>👨‍🎓 Quản lý sinh viên</h2>

    <div class="header-right">

        <span>
            Xin chào:
            <strong>${sessionScope.username}</strong>
            |
            Quyền:
            <strong>${sessionScope.role}</strong>
        </span>

        <a href="${pageContext.request.contextPath}/dashboard">
            📊 Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/logout">
            🚪 Đăng xuất
        </a>

    </div>

</div>


<!-- ================= MAIN ================= -->

<div class="container">


    <!-- TIÊU ĐỀ -->

    <div class="page-title">

        <h2>📋 Danh sách sinh viên</h2>


        <!-- ADMIN MỚI THẤY NÚT THÊM -->

        <c:if test="${sessionScope.role == 'ADMIN'}">

            <a class="btn btn-add"
               href="${pageContext.request.contextPath}/student-form.jsp">

                ➕ Thêm sinh viên

            </a>

        </c:if>

    </div>


    <!-- ================= TÌM KIẾM ================= -->

    <div class="card">

        <form class="search-form"
              action="${pageContext.request.contextPath}/students"
              method="get">

            <input
                    type="text"
                    name="keyword"
                    placeholder="🔍 Nhập họ tên sinh viên..."
                    value="${keyword}"
            >

            <button
                    type="submit"
                    class="btn btn-search">

                🔍 Tìm kiếm

            </button>


            <a
                    class="btn btn-all"
                    href="${pageContext.request.contextPath}/students">

                📋 Hiển thị tất cả

            </a>

        </form>

    </div>


    <!-- ================= KHÔNG CÓ KẾT QUẢ ================= -->

    <c:if test="${empty students}">

        <div class="card">

            <div class="empty">

                Không tìm thấy sinh viên phù hợp

                <c:if test="${not empty keyword}">

                    với từ khóa:

                    <strong>
                        "${keyword}"
                    </strong>

                </c:if>

            </div>

        </div>

    </c:if>


    <!-- ================= DANH SÁCH ================= -->

    <c:if test="${not empty students}">

        <div class="card">

            <h3 class="result-title">
                👥 Danh sách sinh viên
            </h3>


            <table>

                <thead>

                <tr>

                    <th>STT</th>

                    <th>Mã SV</th>

                    <th>Họ tên</th>

                    <th>Lớp</th>

                    <th>Email</th>


                    <!-- ADMIN MỚI CÓ THAO TÁC -->

                    <c:if test="${sessionScope.role == 'ADMIN'}">

                        <th>Thao tác</th>

                    </c:if>

                </tr>

                </thead>


                <tbody>

                <c:forEach
                        var="sv"
                        items="${students}"
                        varStatus="status">

                    <tr>

                        <td>
                                ${status.index + 1}
                        </td>


                        <td class="student-id">
                                ${sv.id}
                        </td>


                        <td>
                                ${sv.name}
                        </td>


                        <td>
                                ${sv.className}
                        </td>


                        <td>
                                ${sv.email}
                        </td>


                        <!-- ADMIN -->

                        <c:if test="${sessionScope.role == 'ADMIN'}">

                            <td>

                                <div class="actions">


                                    <!-- SỬA -->

                                    <a
                                            class="btn btn-edit"
                                            href="${pageContext.request.contextPath}/students?action=edit&id=${sv.id}">

                                        ✏️ Sửa

                                    </a>


                                    <!-- XÓA -->

                                    <a
                                            class="btn btn-delete"
                                            href="${pageContext.request.contextPath}/students?action=delete&id=${sv.id}"

                                            onclick="return confirm('Bạn có chắc muốn xóa sinh viên này không?');">

                                        🗑️ Xóa

                                    </a>

                                </div>

                            </td>

                        </c:if>

                    </tr>

                </c:forEach>

                </tbody>

            </table>

        </div>

    </c:if>


</div>


<!-- ================= FOOTER ================= -->

<div class="footer">

    © 2026 - Hệ thống quản lý sinh viên

</div>


</body>
</html>