<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Login - Vignette</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="auth-wrapper">
        <div class="auth-container">
            <h1 class="auth-logo serif">Vignette </h1>
            <p class="auth-subtitle">Boas histórias começam<br>com uma taça.</p>
            
            <div class="auth-card">
                <h2 class="serif">Entre na sua conta</h2>
                <p>Descubra novos rótulos e aproveite cada taça.</p>
                
                <!-- O formulário aponta para o MockServlet -->
                <form action="MockServlet" method="post">
                    <input type="hidden" name="action" value="login">
                    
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
                    
                    <button type="submit" class="btn-primary">Entrar</button>
                </form>
                
                <div class="auth-switch">
                    Sua primeira taça por aqui?
                    <a href="registro.jsp">Criar conta</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>