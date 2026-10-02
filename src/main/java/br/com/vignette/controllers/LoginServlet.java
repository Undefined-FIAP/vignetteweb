package br.com.vignette.controllers;

import br.com.vignette.services.AuthService;
import br.com.vignette.services.auth.AuthException;
import br.com.vignette.services.auth.AuthResult;
import br.com.vignette.validation.InputValidator;
import br.com.vignette.validation.ValidationException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String email = InputValidator.email(request.getParameter("email"));
            String password = InputValidator.password(request.getParameter("senha"));
            AuthResult result = authService.login(email, password);

            HttpSession session = request.getSession(true);
            session.setAttribute("userEmail", result.getEmail());
            session.setAttribute("accessToken", result.getAccessToken());
            response.sendRedirect(request.getContextPath() + "/home");
        } catch (ValidationException | AuthException exception) {
            request.setAttribute("errorMessage", exception.getMessage());
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
