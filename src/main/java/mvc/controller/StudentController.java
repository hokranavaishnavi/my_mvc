package mvc.controller;

import mvc.entity.Aadhaar;
import mvc.entity.Course;
import mvc.entity.Project;
import mvc.entity.Student;
import mvc.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private StudentService service;

    @GetMapping("/all")
    public String list(Model model) {
        model.addAttribute("students", service.getAll());
        return "student-list";
    }

    @GetMapping("/add")
    public String addForm() {
        return "student-add";
    }


    // ✅ LIST
    @GetMapping("/list")
    public String list1(Model model) {
        model.addAttribute("students", service.getAll());
        return "student-list";
    }

    // ✅ DELETE
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") int id) {
        service.delete(id);
        return "redirect:/student/list";
    }

    @PostMapping("/save")
    public String save(
            @RequestParam("name") String name,
            @RequestParam("aadhaarNo") String aadhaarNo,
            @RequestParam("projectName") String projectName,
            @RequestParam("courses") List<String> courses) {

        Student s = new Student();
        s.setName(name);

        Aadhaar a = new Aadhaar();
        a.setNumber(aadhaarNo);

        Project p = new Project();
        p.setName(projectName);

        List<Course> courseList = new ArrayList<>();
        for (String c : courses) {
            Course course = new Course();
            course.setName(c);
            courseList.add(course);
        }

        s.setAadhaar(a);
        s.setProject(p);
        s.setCourses(courseList);
        service.save(s);

        return "redirect:/student/all";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") int id, Model model) {

        Student s = service.getWithCourses(id);  // IMPORTANT

        // create helper flags for JSP
        Set<String> selectedCourses = s.getCourses()
                .stream()
                .map(Course::getName)
                .collect(Collectors.toSet());

        model.addAttribute("student", s);
        model.addAttribute("selectedCourses", selectedCourses);

        return "student-edit";
    }

    @PostMapping("/update")
    public String update(
            @RequestParam("id") int id,
            @RequestParam("name") String name,
            @RequestParam("aadhaarNo") String aadhaarNo,
            @RequestParam("projectName") String projectName,
            @RequestParam(value = "courses", required = false) String[] courses
    ) {
        service.update(id, name, aadhaarNo, projectName, courses);
        return "redirect:/student/all";
    }






}
