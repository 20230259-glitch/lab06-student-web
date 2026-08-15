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
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Lấy tên người dùng từ session
        String username = (String) session.getAttribute("username");

        // Nếu chưa đăng nhập thì chuyển về trang login
        if (username == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // Lấy danh sách sinh viên
        List<Student> students = StudentStore.findAll();

        // Tổng số sinh viên
        int totalStudents = students.size();

        // Đếm số sinh viên theo lớp
        Map<String, Integer> studentsByClass = new LinkedHashMap<>();

        for (Student student : students) {

            String className = student.getClassName();

            studentsByClass.put(
                    className,
                    studentsByClass.getOrDefault(className, 0) + 1
            );
        }

        // Thời gian đăng nhập
        Object loginTime = session.getAttribute("loginTime");

        // Gửi dữ liệu sang JSP
        request.setAttribute("username", username);
        request.setAttribute("totalStudents", totalStudents);
        request.setAttribute("studentsByClass", studentsByClass);
        request.setAttribute("loginTime", loginTime);

        request.getRequestDispatcher("/dashboard.jsp")
                .forward(request, response);
    }
}