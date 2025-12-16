package mvc.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import mvc.entity.Student;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class StudentDaoImpl implements StudentDao {

    @PersistenceContext
    private EntityManager em;

    @Override
    public void save(Student s) {
        em.persist(s);     // INSERT
    }

    @Override
    public void update(Student s) {
        em.merge(s);       // UPDATE
    }

    public void delete(Student s) {
        em.remove(s);
    }

    @Override
    public Student findById(int id) {
        return em.find(Student.class, id);
    }

    public List<Student> findAll() {
        return em.createQuery(
                "SELECT DISTINCT s FROM Student s " +
                        "LEFT JOIN FETCH s.courses " +
                        "LEFT JOIN FETCH s.aadhaar " +
                        "LEFT JOIN FETCH s.project",
                Student.class
        ).getResultList();
    }

    @Override
    public Student findWithCourses(int id) {
        return em.createQuery(
                        "SELECT s FROM Student s " +
                                "LEFT JOIN FETCH s.courses " +
                                "LEFT JOIN FETCH s.aadhaar " +
                                "LEFT JOIN FETCH s.project " +
                                "WHERE s.id = :id", Student.class)
                .setParameter("id", id)
                .getSingleResult();
    }

    @Override
    public Student get(int id) {
        return em.find(Student.class, id);   // ✅ THIS IS THE ANSWER
    }


}

