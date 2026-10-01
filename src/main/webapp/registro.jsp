<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Registro - Vignette </title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="auth-wrapper">
        <div class="auth-container">
            <h1 class="auth-logo serif">Vignette</h1>
            <p class="auth-subtitle">Seu próximo brinde<br>começa aqui.</p>
            
            <div class="auth-card">
                <h2 class="serif">Crie sua conta</h2>
                <p>Comece sua jornada pelo mundo dos vinhos.</p>
                
                <form action="MockServlet" method="post">
                    <input type="hidden" name="action" value="registro">
                    
                    <div class="input-group">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <circle cx="12" cy="8" r="4" />
                            <path d="M4 21a8 8 0 0 1 16 0" />
                        </svg>
                        <input type="text" name="nome" placeholder="Nome" required>
                    </div>
                    <div class="input-group">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <rect x="3" y="5" width="18" height="14" rx="2" />
                            <path d="m3 7 9 6 9-6" />
                        </svg>
                        <input type="email" name="email" placeholder="Email" required>
                    </div>
                    <div class="input-group">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <rect x="4" y="10" width="16" height="11" rx="2" />
                            <path d="M8 10V7a4 4 0 1 1 8 0v3" />
                        </svg>
                        <input type="password" name="senha" placeholder="Senha" required>
                    </div>
                    
                    <button type="submit" class="btn-primary">Criar conta</button>
                </form>
                
                <div class="auth-switch">
                    Já faz parte do Vignette?
                    <a href="login.jsp">Já tenho uma conta</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>