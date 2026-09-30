<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Registro - Vignette</title>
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
                        <input type="text" name="nome" placeholder="👤 Nome" required>
                    </div>
                    <div class="input-group">
                        <input type="email" name="email" placeholder="✉ Email" required>
                    </div>
                    <div class="input-group">
                        <input type="password" name="senha" placeholder="🔒 Senha" required>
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