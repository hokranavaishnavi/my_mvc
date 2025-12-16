package mvc.service;

import jakarta.transaction.Transactional;
import mvc.dao.StudentDao;
import mvc.entity.Aadhaar;
import mvc.entity.Course;
import mvc.entity.Project;
import mvc.entity.Student;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
@Transactional
public class StudentService {

    @Autowired
    private StudentDao dao;

    public void save(Student s) { dao.save(s); }
    public void update(Student s) { dao.update(s); }
    public void delete(int id) {
        Student s = dao.get(id);
        if (s != null) {
            dao.delete(s);
        }
    }
    public Student get(int id) { return dao.findById(id); }
    public List<Student> getAll() { return dao.findAll(); }

    @Transactional
    public Student getWithCourses(int id) {
        return dao.findWithCourses(id);
    }

    @Transactional
    public void update(int id,
                       String name,
                       String aadhaarNo,
                       String projectName,
                       String[] courses) {

        Student s = dao.get(id);   // existing student

        // 1️⃣ basic fields
        s.setName(name);

        // 2️⃣ Aadhaar (OneToOne)  ✅ FIX HERE
        Aadhaar a = s.getAadhaar();
        if (a == null) {
            a = new Aadhaar();
            s.setAadhaar(a);
        }
        a.setNumber(aadhaarNo);

        // 3️⃣ Project (ManyToOne)
        Project p = s.getProject();
        if (p == null) {
            p = new Project();
            s.setProject(p);
        }
        p.setName(projectName);

        // 4️⃣ Courses (ManyToMany)
        List<Course> courseList = new ArrayList<>();
        if (courses != null) {
            for (String cName : courses) {
                Course c = new Course();
                c.setName(cName);
                courseList.add(c);
            }
        }
        s.setCourses(courseList);

        dao.update(s);   // merge()
    }


}

