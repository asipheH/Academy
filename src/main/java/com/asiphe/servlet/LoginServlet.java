package com.asiphe.servlet;

import java.io.IOException;

import com.asiphe.model.admin;
import com.asiphe.persistence.AdminRepository;
import com.asiphe.persistence.AdminRepositoryImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final AdminRepository repository = new AdminRepositoryImpl();

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");

		admin admin = repository.login(username, password);

		if (admin != null) {
			HttpSession session = request.getSession();

			session.setAttribute("admin", admin);

			response.sendRedirect(request.getContextPath() + ("/dashboard.jsp"));
		} else {
			request.setAttribute("error", "Invalid login credentials");

			request.getRequestDispatcher("login.jsp").forward(request, response);
		}
	}

}
