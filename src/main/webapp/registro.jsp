<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Criar conta - Vignette</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">
    <header class="site-header">
        <a class="logo serif" href="home.jsp">Vignette</a>
    </header>

    <main class="auth-layout">
        <section class="auth-story" aria-label="Vignette">
            <p class="eyebrow">VIGNETTE · VINHOS COM HISTÓRIA</p>
            <h1 class="serif">Seu próximo brinde começa aqui.</h1>
        </section>

        <section class="auth-form-panel">
            <p class="eyebrow">FAÇA PARTE</p>
            <h2 class="serif">Crie sua conta</h2>
            <p class="form-intro">Comece sua jornada pelo mundo dos vinhos.</p>

            <form action="MockServlet" method="post" class="auth-form">
                <input type="hidden" name="action" value="registro">
                <label class="field-label" for="nome">Nome</label>
                <input class="text-field" id="nome" type="text" name="nome" placeholder="Seu nome" autocomplete="name" required>

                <label class="field-label" for="email">E-mail</label>
                <input class="text-field" id="email" type="email" name="email" placeholder="voce@email.com" autocomplete="email" required>

                <label class="field-label" for="senha">Senha</label>
                <input class="text-field" id="senha" type="password" name="senha" placeholder="Crie uma senha" autocomplete="new-password" required>

                <button type="submit" class="btn-primary">Criar conta</button>
            </form>

            <p class="auth-switch">Já tem uma conta? <a href="login.jsp">Entrar</a></p>
        </section>
    </main>
</body>
</html>