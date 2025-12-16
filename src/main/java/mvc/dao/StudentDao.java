package mvc.dao;

import mvc.entity.Student;

import java.util.List;

public interface StudentDao {
    void save(Student s);
    void update(Student s);
    void delete(Student id);
    Student findById(int id);
    List<Student> findAll();

    Student findWithCourses(int id);

    Student get(int id);
}

