package com.asiphe.servlet;

import java.io.IOException;

import com.asiphe.model.Teacher;
import com.asiphe.persistence.TeacherRepository;
import com.asiphe.persistence.TeacherRepositoryImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class TeacherServlet
 */
@WebServlet("/teachers")
public class TeacherServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private final TeacherRepository repository = new TeacherRepositoryImpl();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if ("edit".equals(action)) {

			Long id = Long.parseLong(request.getParameter("id"));

			Teacher teacher = repository.findById(id);

			request.setAttribute("teacher", teacher);
			request.getRequestDispatcher("/edit-teacher.jsp").forward(request, response);

		} else if ("delete".equals(action)) {

			Long id = Long.parseLong(request.getParameter("id"));

			repository.delete(id);

			response.sendRedirect("teachers");

		} else {

			request.setAttribute("teachers", repository.findAll());
			request.getRequestDispatcher("/teachers.jsp").forward(request, response);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String teacherId = request.getParameter("teacherId");

		if (teacherId != null && !teacherId.isEmpty()) {

			// UPDATE
			Teacher teacher = repository.findById(Long.parseLong(teacherId));

			teacher.setTeacherName(request.getParameter("teacherName"));
			teacher.setEmail(request.getParameter("email"));

			repository.update(teacher);

		} else {

			// INSERT
			Teacher teacher = new Teacher();

			teacher.setTeacherName(request.getParameter("teacherName"));
			teacher.setEmail(request.getParameter("email"));

			repository.save(teacher);
		}

		response.sendRedirect("teachers");
	}
}
