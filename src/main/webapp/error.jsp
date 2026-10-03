<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Indisponível - Vignette</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/theme.css">
</head>
<body class="auth-page">
    <header class="site-header"><a class="logo serif" href="<%= request.getContextPath() %>/home">Vignette</a></header>
    <main class="service-error">
        <h1>Não foi possível carregar esta página.</h1>
        <p>Tente novamente em alguns instantes.</p>
        <a class="back-home" href="<%= request.getContextPath() %>/home">Voltar à página inicial</a>
    </main>
</body>
</html>
