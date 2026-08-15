package vn.edu.eaut.lab6.store;

import vn.edu.eaut.lab6.model.Student;

import java.util.ArrayList;
import java.util.List;

public class StudentStore {

    private static final List<Student> students = new ArrayList<>();

    static {
        students.add(new Student(
                "SV001",
                "Nguyen Van An",
                "DCCNTT12",
                "an@example.com"
        ));

        students.add(new Student(
                "SV002",
                "Tran Thi Binh",
                "DCCNTT12",
                "binh@example.com"
        ));
    }

    public static List<Student> findAll() {
        return students;
    }

    public static void add(Student student) {
        students.add(student);
    }

    // =========================
    // BÀI 6: TÌM KIẾM
    // =========================

    public static List<Student> searchByName(String keyword) {

        List<Student> result = new ArrayList<>();

        if (keyword == null || keyword.trim().isEmpty()) {
            return findAll();
        }

        keyword = keyword.trim().toLowerCase();

        for (Student student : students) {

            if (student.getName().toLowerCase().contains(keyword)) {
                result.add(student);
            }
        }

        return result;
    }

    // =========================
    // BÀI 7: XÓA
    // =========================

    public static void deleteById(String id) {

        if (id == null || id.trim().isEmpty()) {
            return;
        }

        students.removeIf(student ->
                student.getId().equals(id)
        );
    }

    // =========================
    // BÀI 8: TÌM THEO ID
    // =========================

    public static Student findById(String id) {

        for (Student student : students) {

            if (student.getId().equals(id)) {
                return student;
            }
        }

        return null;
    }

    // =========================
    // BÀI 8: CẬP NHẬT
    // =========================

    public static void update(Student student) {

        Student existingStudent = findById(student.getId());

        if (existingStudent != null) {

            existingStudent.setName(student.getName());
            existingStudent.setClassName(student.getClassName());
            existingStudent.setEmail(student.getEmail());
        }
    }
}