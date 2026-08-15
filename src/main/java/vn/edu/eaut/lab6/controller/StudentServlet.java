package vn.edu.eaut.lab6.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import vn.edu.eaut.lab6.model.Student;
import vn.edu.eaut.lab6.store.StudentStore;

import java.io.IOException;
import java.util.List;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    // =========================
    // KIỂM TRA ADMIN
    // =========================
    private boolean isAdmin(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            return false;
        }

        String role = (String) session.getAttribute("role");

        return "ADMIN".equals(role);
    }

    // =========================
    // CHUYỂN SANG 403
    // =========================
    private void accessDenied(HttpServletRequest request,
                              HttpServletResponse response)
            throws ServletException, IOException {

        response.setStatus(HttpServletResponse.SC_FORBIDDEN);

        request.getRequestDispatcher("/403.jsp")
                .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // =========================
        // BÀI 7: XÓA
        // ADMIN ONLY
        // =========================

        if ("delete".equals(action)) {

            if (!isAdmin(request)) {
                accessDenied(request, response);
                return;
            }

            String id = request.getParameter("id");

            StudentStore.deleteById(id);

            response.sendRedirect(
                    request.getContextPath() + "/students"
            );

            return;
        }

        // =========================
        // BÀI 8: MỞ FORM SỬA
        // ADMIN ONLY
        // =========================

        if ("edit".equals(action)) {

            if (!isAdmin(request)) {
                accessDenied(request, response);
                return;
            }

            String id = request.getParameter("id");

            Student student = StudentStore.findById(id);

            if (student == null) {

                response.sendRedirect(
                        request.getContextPath() + "/students"
                );

                return;
            }

            request.setAttribute("student", student);

            request.getRequestDispatcher(
                    "/student-edit.jsp"
            ).forward(request, response);

            return;
        }

        // =========================
        // BÀI 6: TÌM KIẾM
        // ADMIN + USER ĐỀU ĐƯỢC XEM
        // =========================

        String keyword = request.getParameter("keyword");

        List<Student> students;

        if (keyword == null
                || keyword.trim().isEmpty()) {

            students = StudentStore.findAll();

        } else {

            students = StudentStore.searchByName(keyword);
        }

        request.setAttribute("students", students);

        request.setAttribute("keyword", keyword);

        request.getRequestDispatcher(
                "/student-list.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // =========================
        // TẤT CẢ POST ĐỀU LÀ CHỨC NĂNG QUẢN TRỊ
        // ADMIN ONLY
        // =========================

        if (!isAdmin(request)) {
            accessDenied(request, response);
            return;
        }

        String action = request.getParameter("action");

        // =========================
        // BÀI 8: CẬP NHẬT
        // =========================

        if ("update".equals(action)) {

            String id = request.getParameter("id");
            String name = request.getParameter("name");
            String className = request.getParameter("className");
            String email = request.getParameter("email");

            Student student = new Student(
                    id,
                    name,
                    className,
                    email
            );

            StudentStore.update(student);

            response.sendRedirect(
                    request.getContextPath() + "/students"
            );

            return;
        }

        // =========================
        // BÀI 7: THÊM SINH VIÊN
        // =========================

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String className = request.getParameter("className");
        String email = request.getParameter("email");

        Student student = new Student(
                id,
                name,
                className,
                email
        );

        StudentStore.add(student);

        response.sendRedirect(
                request.getContextPath() + "/students"
        );
    }
}