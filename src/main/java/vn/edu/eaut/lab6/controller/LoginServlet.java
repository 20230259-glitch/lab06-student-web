package vn.edu.eaut.lab6.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Date;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String role = null;

        // ADMIN
        if ("admin".equals(username)
                && "123456".equals(password)) {

            role = "ADMIN";
        }

        // USER
        else if ("user".equals(username)
                && "123456".equals(password)) {

            role = "USER";
        }

        // Sai tài khoản
        if (role == null) {

            request.setAttribute(
                    "error",
                    "Sai tài khoản hoặc mật khẩu"
            );

            request.getRequestDispatcher("/login.jsp")
                    .forward(request, response);

            return;
        }

        // Tạo session
        HttpSession session = request.getSession();

        // Lưu tên người dùng
        session.setAttribute(
                "username",
                username
        );

        // Lưu quyền
        session.setAttribute(
                "role",
                role
        );

        // Lưu thời gian đăng nhập
        session.setAttribute(
                "loginTime",
                new Date()
        );

        // Đăng nhập thành công
        response.sendRedirect(
                request.getContextPath() + "/dashboard"
        );
    }
}