package com.asiphe.servlet;

import java.io.IOException;

import com.asiphe.model.SchoolClass;
import com.asiphe.model.Subject;
import com.asiphe.model.Teacher;
import com.asiphe.model.TeacherAssignment;
import com.asiphe.persistence.ClassRepository;
import com.asiphe.persistence.ClassRepositoryImpl;
import com.asiphe.persistence.SubjectRepository;
import com.asiphe.persistence.SubjectRepositoryImpl;
import com.asiphe.persistence.TeacherAssignmentRepository;
import com.asiphe.persistence.TeacherAssignmentRepositoryImpl;
import com.asiphe.persistence.TeacherRepository;
import com.asiphe.persistence.TeacherRepositoryImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class TeacherAssignmentServlet
 */
@WebServlet("/teacher-assignments")
public class TeacherAssignmentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final TeacherAssignmentRepository assignmentRepository = new TeacherAssignmentRepositoryImpl();

	private final TeacherRepository teacherRepository = new TeacherRepositoryImpl();

	private final ClassRepository classRepository = new ClassRepositoryImpl();

	private final SubjectRepository subjectRepository = new SubjectRepositoryImpl();

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if ("delete".equals(action)) {

			Long id = Long.parseLong(request.getParameter("id"));

			assignmentRepository.delete(id);

			response.sendRedirect(request.getContextPath() + "/teacher-assignments");
			return;
		}

		request.setAttribute("assignments", assignmentRepository.findAll());

		request.setAttribute("teachers", teacherRepository.findAll());

		request.setAttribute("classes", classRepository.findAll());

		request.setAttribute("subjects", subjectRepository.findAll());

		request.getRequestDispatcher("/assign-teacher.jsp").forward(request, response);
	}

//	private void deleteAssignment(HttpServletRequest request, HttpServletResponse response) throws IOException {
//
//		Long id = Long.parseLong(request.getParameter("id"));
//
//		teacherRepository.delete(id);
//
//		response.sendRedirect(request.getContextPath() + "/teacher-assignments");
//	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		Long teacherId = Long.parseLong(request.getParameter("teacherId"));
		Long classId = Long.parseLong(request.getParameter("classId"));
		Long subjectId = Long.parseLong(request.getParameter("subjectId"));

		Teacher teacher = teacherRepository.findById(teacherId);
		SchoolClass schoolClass = classRepository.findById(classId);
		Subject subject = subjectRepository.findById(subjectId);

		if (teacher == null || schoolClass == null || subject == null) {
			request.setAttribute("error", "Invalid teacher, class or subject");
			doGet(request, response);
			return;
		}

		TeacherAssignment assignment = new TeacherAssignment();
		assignment.setTeacher(teacher);
		assignment.setSchoolClass(schoolClass);
		assignment.setSubject(subject);

		assignmentRepository.save(assignment);

		response.sendRedirect(request.getContextPath() + "/teacher-assignments");
	}

}
