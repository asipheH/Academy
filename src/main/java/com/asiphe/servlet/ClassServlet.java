package com.asiphe.servlet;

import java.io.IOException;

import com.asiphe.model.SchoolClass;
import com.asiphe.persistence.ClassRepository;
import com.asiphe.persistence.ClassRepositoryImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ClassServlet
 */
@WebServlet("/classes")
public class ClassServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final ClassRepository repository = new ClassRepositoryImpl();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if ("edit".equals(action)) {

			Long id = Long.parseLong(request.getParameter("id"));

			SchoolClass schoolClass = repository.findById(id);

			request.setAttribute("schoolClass", schoolClass);
			request.getRequestDispatcher("/edit-class.jsp").forward(request, response);

		} else if ("delete".equals(action)) {

			Long id = Long.parseLong(request.getParameter("id"));

			repository.delete(id);

			response.sendRedirect("classes");

		} else {

			request.setAttribute("classes", repository.findAll());
			request.getRequestDispatcher("/classes.jsp").forward(request, response);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String classId = request.getParameter("classId");

		if (classId != null && !classId.isEmpty()) {

			SchoolClass schoolClass = repository.findById(Long.parseLong(classId));

			schoolClass.setClassName(request.getParameter("className"));

			repository.update(schoolClass);

		} else {

			SchoolClass schoolClass = new SchoolClass();

			schoolClass.setClassName(request.getParameter("className"));

			repository.save(schoolClass);
		}

		response.sendRedirect("classes");
	}

}
