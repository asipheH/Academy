package com.asiphe.servlet;

import java.io.IOException;
import java.util.List;

import com.asiphe.model.SchoolClass;
import com.asiphe.model.Student;
import com.asiphe.persistence.ClassRepository;
import com.asiphe.persistence.ClassRepositoryImpl;
import com.asiphe.persistence.StudentRepository;
import com.asiphe.persistence.StudentRepositoryImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final StudentRepository repository = new StudentRepositoryImpl();
	private final ClassRepository classRepository = new ClassRepositoryImpl();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if (action == null) {
			action = "list";
		}

		switch (action) {
		case "edit":
			showEditForm(request, response);
			break;

		case "delete":
			deleteStudent(request, response);
			break;

		default:
			listStudents(request, response);
			break;
		}
	}

	private void listStudents(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		List<Student> students = repository.findAll();
		List<SchoolClass> classes = classRepository.findAll();

		request.setAttribute("students", students);
		request.setAttribute("classes", classes);

		request.getRequestDispatcher("/students.jsp").forward(request, response);
	}

	private void deleteStudent(HttpServletRequest request, HttpServletResponse response) throws IOException {

		Long studentId = Long.parseLong(request.getParameter("id"));

		repository.delete(studentId);

		response.sendRedirect("students");
	}

	private void showEditForm(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		Long studentId = Long.parseLong(request.getParameter("id"));

		Student student = repository.findById(studentId);

		List<SchoolClass> classes = classRepository.findAll();

		request.setAttribute("student", student);
		request.setAttribute("classes", classes);

		request.getRequestDispatcher("/edit-student.jsp").forward(request, response);
	}

	private void saveStudent(HttpServletRequest request, HttpServletResponse response) throws IOException {

		Student student = new Student();

		student.setFullName(request.getParameter("fullName"));
		student.setEmail(request.getParameter("email"));

		Long classId = Long.parseLong(request.getParameter("classId"));
		SchoolClass schoolClass = classRepository.findById(classId);

		student.setSchoolClass(schoolClass);

		repository.save(student);

		response.sendRedirect("students");
	}

	private void updateStudent(HttpServletRequest request, HttpServletResponse response) throws IOException {

		System.out.println("===== updateStudent called =====");

		Long studentId = Long.parseLong(request.getParameter("studentId"));
		String fullName = request.getParameter("fullName");
		String email = request.getParameter("email");
		Long classId = Long.parseLong(request.getParameter("classId"));

		SchoolClass schoolClass = classRepository.findById(classId);

		Student student = repository.findById(studentId);

		if (student == null) {
			System.out.println("Student not found with ID: " + studentId);
			response.sendRedirect("student?action=list");
			return;
		}

		if (schoolClass == null) {
			System.out.println("Class not found with ID: " + classId);
			response.sendRedirect("student?action=list");
			return;
		}

		student.setFullName(fullName);
		student.setEmail(email);
		student.setSchoolClass(schoolClass);

		repository.update(student);

		response.sendRedirect("students?action=list");
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		System.out.println("doPost called");

		String action = request.getParameter("action");

		System.out.println("Action = " + action);

		if ("update".equals(action)) {
			updateStudent(request, response);
			return;
		}

		saveStudent(request, response);
	}

}