package br.com.vignette.controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/MockServlet")
public class MockServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Pega a ação enviada pelo formulário oculto (<input type="hidden" name="action">)
        String action = request.getParameter("action");
        
        // Simula o contrato: se for login ou registro válido, redireciona para a Home.
        if ("login".equals(action)) {
            String email = request.getParameter("email");
            String senha = request.getParameter("senha");
            
            // Aqui seria a validação real. No mock, apenas aceitamos e mandamos pra home.
            System.out.println("Mock Login recebido: " + email);
            response.sendRedirect("home.jsp");
            
        } else if ("registro".equals(action)) {
            String nome = request.getParameter("nome");
            String email = request.getParameter("email");
            
            System.out.println("Mock Registro recebido: " + nome + " - " + email);
            // Após registrar com sucesso, manda o usuário fazer login
            response.sendRedirect("login.jsp");
        } else {
            // Ação desconhecida, volta pro login
            response.sendRedirect("login.jsp");
        }
    }
}