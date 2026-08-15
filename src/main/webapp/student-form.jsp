<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm sinh viên</title>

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

        .header a {
            color: white;

            text-decoration: none;

            margin-left: 20px;
        }

        .header a:hover {
            text-decoration: underline;
        }


        /* ================= CONTAINER ================= */

        .container {
            width: 90%;
            max-width: 600px;

            margin: 45px auto;
        }


        /* ================= CARD ================= */

        .card {
            background: white;

            padding: 35px;

            border-radius: 14px;

            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
        }


        /* ================= TITLE ================= */

        .title {
            text-align: center;

            margin-bottom: 30px;
        }

        .title h2 {
            color: #333;

            margin-bottom: 8px;
        }

        .title p {
            color: #888;

            font-size: 14px;
        }


        /* ================= FORM ================= */

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;

            margin-bottom: 8px;

            font-weight: bold;

            color: #555;
        }

        .form-group input {
            width: 100%;

            padding: 12px 14px;

            border: 1px solid #ddd;

            border-radius: 8px;

            font-size: 15px;

            outline: none;

            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: #667eea;

            box-shadow: 0 0 5px rgba(102, 126, 234, 0.3);
        }


        /* ================= BUTTON ================= */

        .buttons {
            display: flex;

            gap: 12px;

            margin-top: 25px;
        }

        .btn {
            flex: 1;

            padding: 12px;

            border: none;

            border-radius: 8px;

            text-align: center;

            text-decoration: none;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;
        }


        .btn-save {
            background: #28a745;

            color: white;
        }

        .btn-save:hover {
            background: #218838;

            transform: translateY(-2px);
        }


        .btn-cancel {
            background: #e9ecef;

            color: #555;
        }

        .btn-cancel:hover {
            background: #dee2e6;

            transform: translateY(-2px);
        }


        /* ================= FOOTER ================= */

        .footer {
            text-align: center;

            padding: 25px;

            color: #888;

            font-size: 14px;
        }


        /* ================= RESPONSIVE ================= */

        @media (max-width: 600px) {

            .header {
                padding: 0 20px;
            }

            .header h2 {
                font-size: 19px;
            }

            .header a {
                margin-left: 10px;

                font-size: 13px;
            }

            .container {
                width: 94%;

                margin-top: 25px;
            }

            .card {
                padding: 25px 20px;
            }

            .buttons {
                flex-direction: column;
            }
        }

    </style>

</head>


<body>


<!-- ================= HEADER ================= -->

<div class="header">

    <h2>👨‍🎓 Quản lý sinh viên</h2>

    <div>

        <a href="${pageContext.request.contextPath}/dashboard">
            📊 Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/students">
            📋 Danh sách
        </a>

        <a href="${pageContext.request.contextPath}/logout">
            🚪 Đăng xuất
        </a>

    </div>

</div>


<!-- ================= MAIN ================= -->

<div class="container">

    <div class="card">


        <!-- TIÊU ĐỀ -->

        <div class="title">

            <h2>➕ Thêm sinh viên</h2>

            <p>
                Nhập thông tin sinh viên mới
            </p>

        </div>


        <!-- ================= FORM ================= -->

        <form
                action="${pageContext.request.contextPath}/students"
                method="post">


            <!-- MÃ SINH VIÊN -->

            <div class="form-group">

                <label for="id">
                    Mã sinh viên
                </label>

                <input
                        type="text"
                        id="id"
                        name="id"
                        placeholder="Ví dụ: SV001"
                        required
                >

            </div>


            <!-- HỌ TÊN -->

            <div class="form-group">

                <label for="name">
                    Họ tên
                </label>

                <input
                        type="text"
                        id="name"
                        name="name"
                        placeholder="Nhập họ tên sinh viên"
                        required
                >

            </div>


            <!-- LỚP -->

            <div class="form-group">

                <label for="className">
                    Lớp
                </label>

                <input
                        type="text"
                        id="className"
                        name="className"
                        placeholder="Ví dụ: K16A1"
                        required
                >

            </div>


            <!-- EMAIL -->

            <div class="form-group">

                <label for="email">
                    Email
                </label>

                <input
                        type="email"
                        id="email"
                        name="email"
                        placeholder="Ví dụ: sinhvien@gmail.com"
                        required
                >

            </div>


            <!-- BUTTON -->

            <div class="buttons">

                <button
                        type="submit"
                        class="btn btn-save">

                    💾 Lưu sinh viên

                </button>


                <a
                        href="${pageContext.request.contextPath}/students"
                        class="btn btn-cancel">

                    ↩ Hủy

                </a>

            </div>


        </form>

    </div>

</div>


<!-- ================= FOOTER ================= -->

<div class="footer">

    © 2026 - Hệ thống quản lý sinh viên

</div>


</body>
</html>