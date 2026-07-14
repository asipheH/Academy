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

		if ("delete".equals(action)) {
			Long id = Long.parseLong(request.getParameter("id"));

			repository.delete(id);

			response.sendRedirect(request.getContextPath() + "/classes");
			return;
		}

		if ("edit".equals(action)) {
			Long id = Long.parseLong(request.getParameter("id"));

			SchoolClass schoolClass = repository.findById(id);

			request.setAttribute("schoolClass", schoolClass);

			request.getRequestDispatcher("/edit-class.jsp").forward(request, response);
			return;
		}

		request.setAttribute("classes", repository.findAll());

		request.getRequestDispatcher("/classes.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");

		if ("update".equals(action)) {
			updateClass(request);
		} else {
			saveClass(request);
		}

		response.sendRedirect(request.getContextPath() + "/classes");
	}

	private void saveClass(HttpServletRequest request) {
		SchoolClass schoolClass = new SchoolClass();

		String className = request.getParameter("className");

		schoolClass.setClassName(className);

		repository.save(schoolClass);

		System.out.println("Saved class name: " + className);
	}

	private void updateClass(HttpServletRequest request) {
		Long id = Long.parseLong(request.getParameter("id"));

		SchoolClass schoolClass = repository.findById(id);

		String className = request.getParameter("className");

		schoolClass.setClassName(className);

		repository.update(schoolClass);

		System.out.println("Updated class name: " + className);
	}

}
