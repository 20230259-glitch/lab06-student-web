<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;

            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .login-container {
            width: 380px;
            padding: 35px;

            background: white;
            border-radius: 15px;

            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .login-container h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: bold;
        }

        .form-group input {
            width: 100%;
            padding: 12px 15px;

            border: 1px solid #ddd;
            border-radius: 8px;

            font-size: 15px;
            outline: none;

            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: #667eea;
            box-shadow: 0 0 5px rgba(102, 126, 234, 0.4);
        }

        .btn-login {
            width: 100%;
            padding: 12px;

            border: none;
            border-radius: 8px;

            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;

            font-size: 16px;
            font-weight: bold;

            cursor: pointer;
            transition: 0.3s;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        .error {
            margin-top: 15px;
            padding: 10px;

            text-align: center;

            color: #d93025;
            background-color: #fdecea;

            border-radius: 6px;
        }

        .footer {
            margin-top: 20px;
            text-align: center;

            font-size: 13px;
            color: #888;
        }
    </style>
</head>

<body>

<div class="login-container">

    <h2>🔐 Đăng nhập</h2>

    <form action="${pageContext.request.contextPath}/login"
          method="post">

        <div class="form-group">
            <label for="username">Tài khoản</label>

            <input type="text"
                   id="username"
                   name="username"
                   placeholder="Nhập tài khoản"
                   required>
        </div>

        <div class="form-group">
            <label for="password">Mật khẩu</label>

            <input type="password"
                   id="password"
                   name="password"
                   placeholder="Nhập mật khẩu"
                   required>
        </div>

        <button type="submit" class="btn-login">
            Đăng nhập
        </button>

    </form>

    <c:if test="${not empty error}">
        <div class="error">
                ${error}
        </div>
    </c:if>

    <div class="footer">
        © 2026 - Hệ thống quản lý
    </div>

</div>

</body>
</html>