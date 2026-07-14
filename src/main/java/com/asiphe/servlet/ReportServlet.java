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
 * Servlet implementation class ReportServlet
 */
@WebServlet("/reports")
public class ReportServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final ClassRepository classRepository = new ClassRepositoryImpl();

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String classId = request.getParameter("classId");

		request.setAttribute("classes", classRepository.findAll());

		if (classId != null && !classId.isEmpty()) {
			SchoolClass schoolClass = classRepository.findById(Long.parseLong(classId));

			request.setAttribute("selectedClass", schoolClass);
		}

		request.getRequestDispatcher("/report.jsp").forward(request, response);
	}

}
