<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Entrar - Vignette</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">
    <header class="site-header">
        <a class="logo serif" href="home.jsp">Vignette</a>
    </header>

    <main class="auth-layout">
        <section class="auth-story" aria-label="Vignette">
            <p class="eyebrow">VIGNETTE · VINHOS COM HISTÓRIA</p>
            <h1 class="serif">Boas histórias começam com uma taça.</h1>
        </section>

        <section class="auth-form-panel">
            <p class="eyebrow">BEM-VINDO DE VOLTA</p>
            <h2 class="serif">Entre na sua conta</h2>
            <p class="form-intro">Acesse sua seleção e descubra seu próximo rótulo favorito.</p>

            <form action="MockServlet" method="post" class="auth-form">
                <input type="hidden" name="action" value="login">
                <label class="field-label" for="email">E-mail</label>
                <input class="text-field" id="email" type="email" name="email" placeholder="voce@email.com" autocomplete="email" required>

                <label class="field-label" for="senha">Senha</label>
                <input class="text-field" id="senha" type="password" name="senha" placeholder="Sua senha" autocomplete="current-password" required>

                <button type="submit" class="btn-primary">Entrar</button>
            </form>

            <p class="auth-switch">Ainda não tem uma conta? <a href="registro.jsp">Criar conta</a></p>
        </section>
    </main>
</body>
</html>