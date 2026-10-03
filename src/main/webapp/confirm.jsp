<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Confirmar conta - Vignette</title><link rel="stylesheet" href="css/style.css"><link rel="stylesheet" href="css/theme.css"></head>
<body class="auth-page">
<header class="site-header"><a class="logo serif" href="<%= request.getContextPath() %>/home">Vignette</a></header>
<main class="auth-layout">
  <section class="auth-story"><h1 class="serif">Falta só confirmar seu e-mail.</h1></section>
  <section class="auth-form-panel">
    <p class="eyebrow">MAIS UM PASSO</p>
    <h2 class="serif">Confirme seu e-mail</h2>
    <p class="form-intro">Enviamos um código para seu e-mail. Digite-o abaixo para ativar sua conta.</p>
    <% if ("register".equals(request.getParameter("from")) && request.getAttribute("errorMessage") == null) { %><div class="form-message form-message-info" role="status"><strong>Conta criada!</strong><span>Confira sua caixa de entrada e insira o código recebido.</span></div><% } %>
    <% if (request.getAttribute("errorMessage") != null) { %><div class="form-message form-message-error" role="alert"><strong>Não foi possível confirmar</strong><span><%= br.com.vignette.util.Html.escape(request.getAttribute("errorMessage").toString()) %></span></div><% } %>
    <form action="<%= request.getContextPath() %>/confirm" method="post" class="auth-form">
      <label class="field-label" for="email">E-mail</label>
      <input class="text-field" id="email" type="email" name="email" value="<%= br.com.vignette.util.Html.escape(request.getParameter("email")) %>" autocomplete="email" required>
      <label class="field-label" for="code">Código</label>
      <input class="text-field" id="code" name="code" inputmode="numeric" autocomplete="one-time-code" required>
      <button type="submit" class="btn-primary">Confirmar</button>
    </form>
    <p class="auth-switch"><a href="login.jsp">Voltar ao login</a></p>
  </section>
</main>
</body></html>
