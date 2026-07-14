package com.asiphe.servlet;

import java.io.IOException;

import com.asiphe.model.ClassSubject;
import com.asiphe.model.SchoolClass;
import com.asiphe.model.Subject;
import com.asiphe.persistence.ClassRepository;
import com.asiphe.persistence.ClassRepositoryImpl;
import com.asiphe.persistence.ClassSubjectRepository;
import com.asiphe.persistence.ClassSubjectRepositoryImpl;
import com.asiphe.persistence.SubjectRepository;
import com.asiphe.persistence.SubjectRepositoryImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/class-subjects")
public class ClassSubjectServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final ClassSubjectRepository classSubjectRepository = new ClassSubjectRepositoryImpl();

	private final ClassRepository classRepository = new ClassRepositoryImpl();

	private final SubjectRepository subjectRepository = new SubjectRepositoryImpl();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if ("delete".equals(action)) {
			deleteAssignment(request, response);
			return;
		}

		request.setAttribute("assignments", classSubjectRepository.findAll());
		request.setAttribute("classes", classRepository.findAll());
		request.setAttribute("subjects", subjectRepository.findAll());

		request.getRequestDispatcher("/assign-subject.jsp").forward(request, response);
	}

	private void deleteAssignment(HttpServletRequest request, HttpServletResponse response) throws IOException {

		Long id = Long.parseLong(request.getParameter("id"));

		classSubjectRepository.delete(id);

		response.sendRedirect(request.getContextPath() + "/class-subjects");
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		Long classId = Long.parseLong(request.getParameter("classId"));
		Long subjectId = Long.parseLong(request.getParameter("subjectId"));

		SchoolClass schoolClass = classRepository.findById(classId);
		Subject subject = subjectRepository.findById(subjectId);

		if (schoolClass == null || subject == null) {
			request.setAttribute("Error", "Invalid class or subject");

			doGet(request, response);
			return;
		}

		ClassSubject assignment = new ClassSubject();
		assignment.setSchoolClass(schoolClass);
		assignment.setSubject(subject);

		classSubjectRepository.save(assignment);

		response.sendRedirect(request.getContextPath() + "/class-subjects");
	}

}
