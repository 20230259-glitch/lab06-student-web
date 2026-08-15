package vn.edu.eaut.lab6.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) {
        System.out.println("AuthFilter initialized");
    }

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req =
                (HttpServletRequest) request;

        HttpServletResponse res =
                (HttpServletResponse) response;

        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();

        // ==========================================
        // 1. Cho phép truy cập trang đăng nhập
        // ==========================================

        if (uri.equals(contextPath + "/login")
                || uri.equals(contextPath + "/login.jsp")) {

            chain.doFilter(request, response);
            return;
        }

        // ==========================================
        // 2. Kiểm tra đã đăng nhập chưa
        // ==========================================

        HttpSession session = req.getSession(false);

        if (session == null
                || session.getAttribute("role") == null) {

            res.sendRedirect(
                    contextPath + "/login.jsp"
            );

            return;
        }

        // ==========================================
        // 3. Lấy quyền hiện tại
        // ==========================================

        String role =
                (String) session.getAttribute("role");

        // ==========================================
        // 4. Kiểm tra chức năng Admin
        // ==========================================

        String action = req.getParameter("action");

        boolean adminFunction = false;

        // Thêm sinh viên
        if ("POST".equalsIgnoreCase(req.getMethod())
                && action == null) {

            adminFunction = true;
        }

        // Sửa
        if ("edit".equals(action)) {
            adminFunction = true;
        }

        // Xóa
        if ("delete".equals(action)) {
            adminFunction = true;
        }

        // Cập nhật
        if ("update".equals(action)) {
            adminFunction = true;
        }

        // Trang thêm sinh viên
        if (uri.endsWith("/student-form.jsp")) {
            adminFunction = true;
        }

        // ==========================================
        // 5. USER không được thực hiện chức năng Admin
        // ==========================================

        if (adminFunction
                && !"ADMIN".equals(role)) {

            res.sendRedirect(
                    contextPath + "/403.jsp"
            );

            return;
        }

        // ==========================================
        // 6. Cho phép tiếp tục
        // ==========================================

        chain.doFilter(request, response);
    }
}