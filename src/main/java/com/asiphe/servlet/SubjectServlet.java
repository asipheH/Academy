package com.asiphe.servlet;

import java.io.IOException;
import java.util.List;

import com.asiphe.model.Subject;
import com.asiphe.persistence.SubjectRepository;
import com.asiphe.persistence.SubjectRepositoryImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class SubjectServlet
 */
@WebServlet("/subjects")
public class SubjectServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final SubjectRepository repository = new SubjectRepositoryImpl();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if ("edit".equals(action)) {

			Long id = Long.parseLong(request.getParameter("id"));

			Subject subject = repository.findById(id);

			request.setAttribute("subject", subject);
			request.getRequestDispatcher("/edit-subject.jsp").forward(request, response);

		} else if ("delete".equals(action)) {

			Long id = Long.parseLong(request.getParameter("id"));

			repository.delete(id);

			response.sendRedirect("subjects");

		} else {

			request.setAttribute("subjects", repository.findAll());
			request.getRequestDispatcher("/subjects.jsp").forward(request, response);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String subjectId = request.getParameter("subjectId");

		if (subjectId != null && !subjectId.isEmpty()) {

			// UPDATE
			Subject subject = repository.findById(Long.parseLong(subjectId));

			subject.setSubjectName(request.getParameter("subjectName"));
			subject.setDescription(request.getParameter("description"));

			repository.update(subject);

		} else {

			// INSERT
			Subject subject = new Subject();

			subject.setSubjectName(request.getParameter("subjectName"));
			subject.setDescription(request.getParameter("description"));

			repository.save(subject);
		}

		response.sendRedirect("subjects");
	}

	private void listStudents(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		List<Subject> subjects = repository.findAll();

		request.setAttribute("subjects", subjects);

		request.getRequestDispatcher("/subjects.jsp").forward(request, response);
	}
}
