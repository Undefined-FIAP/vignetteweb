<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head><meta charset="UTF-8"><title>Confirmar conta - Vignette</title><link rel="stylesheet" href="css/style.css"></head>
<body class="auth-page">
<header class="site-header"><a class="logo serif" href="<%= request.getContextPath() %>/home">Vignette</a></header>
<main class="auth-layout">
  <section class="auth-story"><h1 class="serif">Falta só confirmar seu e-mail.</h1></section>
  <section class="auth-form-panel">
    <h2 class="serif">Confirmar conta</h2>
    <p class="form-intro">Digite o código enviado pelo Cognito para seu e-mail.</p>
    <% if (request.getAttribute("errorMessage") != null) { %><p class="form-message" role="alert"><%= br.com.vignette.util.Html.escape(request.getAttribute("errorMessage").toString()) %></p><% } %>
    <form action="<%= request.getContextPath() %>/confirm" method="post" class="auth-form">
      <label class="field-label" for="email">E-mail</label>
      <input class="text-field" id="email" type="email" name="email" value="<%= br.com.vignette.util.Html.escape(request.getParameter("email")) %>" required>
      <label class="field-label" for="code">Código</label>
      <input class="text-field" id="code" name="code" inputmode="numeric" autocomplete="one-time-code" required>
      <button type="submit" class="btn-primary">Confirmar</button>
    </form>
    <p class="auth-switch"><a href="login.jsp">Voltar ao login</a></p>
  </section>
</main>
</body></html>
