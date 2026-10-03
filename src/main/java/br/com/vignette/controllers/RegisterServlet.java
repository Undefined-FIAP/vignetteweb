package br.com.vignette.controllers;

import br.com.vignette.services.AuthService;
import br.com.vignette.services.auth.AuthException;
import br.com.vignette.validation.InputValidator;
import br.com.vignette.validation.ValidationException;
import br.com.vignette.config.AppConfig;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String email = InputValidator.email(request.getParameter("email"));
            String password = InputValidator.password(request.getParameter("senha"));
            authService.register(email, password);
            if (AppConfig.isAws()) {
                response.sendRedirect(request.getContextPath() + "/confirm.jsp?email="
                        + URLEncoder.encode(email, StandardCharsets.UTF_8.name()));
            } else {
                response.sendRedirect(request.getContextPath() + "/login.jsp?registered=true");
            }
        } catch (ValidationException | AuthException exception) {
            request.setAttribute("errorMessage", exception.getMessage());
            request.getRequestDispatcher("/registro.jsp").forward(request, response);
        }
    }
}
