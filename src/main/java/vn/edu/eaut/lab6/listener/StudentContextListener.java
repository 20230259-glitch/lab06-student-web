package vn.edu.eaut.lab6.listener;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

import vn.edu.eaut.lab6.model.Student;
import vn.edu.eaut.lab6.store.StudentStore;

import java.util.List;

@WebListener
public class StudentContextListener
        implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent event) {

        ServletContext context = event.getServletContext();

        // Thêm sinh viên mẫu
        StudentStore.add(new Student(
                "SV003",
                "Le Van Cuong",
                "DCCNTT13",
                "cuong@example.com"
        ));

        StudentStore.add(new Student(
                "SV004",
                "Pham Thi Dung",
                "DCCNTT13",
                "dung@example.com"
        ));

        StudentStore.add(new Student(
                "SV005",
                "Hoang Van Em",
                "DCCNTT14",
                "em@example.com"
        ));

        // Lấy danh sách từ StudentStore
        List<Student> students =
                StudentStore.findAll();

        // Lưu vào ServletContext
        context.setAttribute(
                "students",
                students
        );

        // Log số lượng
        System.out.println(
                "[CONTEXT INIT] Đã khởi tạo "
                        + students.size()
                        + " sinh viên mẫu"
        );
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {

        ServletContext context =
                event.getServletContext();

        List<Student> students =
                (List<Student>) context.getAttribute("students");

        int count = 0;

        if (students != null) {
            count = students.size();
        }

        System.out.println(
                "[CONTEXT DESTROY] Ứng dụng dừng. "
                        + "Số lượng sinh viên = "
                        + count
        );
    }
}