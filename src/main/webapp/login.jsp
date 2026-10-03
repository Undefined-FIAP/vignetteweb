<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Entrar - Vignette</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/theme.css">
</head>
<body class="auth-page">
    <header class="site-header">
        <a class="logo serif" href="<%= request.getContextPath() %>/home">Vignette</a>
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

            <% if (request.getAttribute("errorMessage") != null) { %><div class="form-message form-message-error" role="alert"><strong>Não foi possível entrar</strong><span><%= br.com.vignette.util.Html.escape(request.getAttribute("errorMessage").toString()) %></span></div><% } %>
            <% if (request.getParameter("confirmed") != null) { %><div class="form-message form-message-success" role="status"><strong>E-mail confirmado!</strong><span>Sua conta está pronta. Entre com sua senha.</span></div><% } %>
            <% if (request.getParameter("registered") != null) { %><div class="form-message form-message-success" role="status"><strong>Conta criada!</strong><span>Agora entre com seu e-mail e senha.</span></div><% } %>
            <form action="<%= request.getContextPath() %>/login" method="post" class="auth-form">
                <label class="field-label" for="email">E-mail</label>
                <input class="text-field" id="email" type="email" name="email" placeholder="voce@email.com" value="<%= br.com.vignette.util.Html.escape(request.getParameter("email")) %>" autocomplete="email" required>

                <label class="field-label" for="senha">Senha</label>
                <input class="text-field" id="senha" type="password" name="senha" placeholder="Sua senha" autocomplete="current-password" required>

                <button type="submit" class="btn-primary">Entrar</button>
            </form>

            <p class="auth-switch">Ainda não tem uma conta? <a href="registro.jsp">Criar conta</a></p>
            <p class="auth-switch">Recebeu um código? <a href="confirm.jsp">Confirmar e-mail</a></p>
        </section>
    </main>
</body>
</html>
