<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.vignette.models.Wine,br.com.vignette.util.Html,java.util.List,java.text.NumberFormat,java.util.Locale" %>
<% if (request.getAttribute("wines") == null) { response.sendRedirect(request.getContextPath() + "/home"); return; } %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Home - Vignette</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/store.css">
    <link rel="stylesheet" href="css/store-responsive.css">
    <style>
        button.header-login { background: transparent; cursor: pointer; font-family: inherit; }
        .home-hero-original {
            min-height: 0;
            height: 400px;
            margin: 0 50px;
            padding: 0 50px;
            background-position: center;
        }

        .home-hero-original h1 {
            max-width: 500px;
            margin-bottom: 20px;
            font-size: 3.5rem;
            line-height: normal;
        }

        @media (max-width: 760px) {
            .home-hero-original {
                height: 340px;
                margin: 0 24px;
                padding: 0 28px;
            }

            .home-hero-original h1 {
                font-size: 2.5rem;
            }
        }

        @media (max-width: 520px) {
            .home-hero-original {
                height: 300px;
                margin: 0 16px;
                padding: 0 20px;
            }

            .home-hero-original h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body class="store-page">
    <header class="site-header store-header">
        <a class="logo serif" href="<%= request.getContextPath() %>/home">Vignette</a>
        <nav class="main-nav" aria-label="Navegação principal">
            <a class="active" href="<%= request.getContextPath() %>/home#colecoes">Coleções</a>
            <a href="comunidade.jsp">Comunidade</a>
            <a href="adega.jsp">Adega</a>
        </nav>
        <div class="header-actions" style="display: flex; align-items: center; gap: 12px; flex: 0 0 auto;">
            <form action="<%= request.getContextPath() %>/logout" method="post"><button class="header-login" type="submit">Sair</button></form>
            <a class="cart-button" href="<%= request.getContextPath() %>/home#colecoes" aria-label="Carrinho" title="Carrinho">
                <img src="img/Icon.png" alt="">
            </a>
        </div>
    </header>

    <main>
        <section class="hero home-hero-original">
            <h1 class="serif">Descubra sua Safra Perfeita</h1>
            <form class="search-field" action="<%= request.getContextPath() %>/home" method="get">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" aria-hidden="true">
                    <circle cx="11" cy="11" r="7" />
                    <path d="m16 16 4 4" />
                </svg>
                <input type="search" name="busca" value="<%= Html.escape(request.getParameter("busca")) %>" placeholder="Buscar vinhos" aria-label="Pesquisar vinhos">
            </form>
        </section>

        <section class="featured-section" id="colecoes">
            <div class="section-heading">
                <div>
                    <p class="eyebrow">ESCOLHAS VIGNETTE</p>
                    <h2 class="serif">Seleções em Destaque</h2>
                </div>
                <a class="text-link" href="adega.jsp">Ver Todos <span aria-hidden="true">→</span></a>
            </div>

            <div class="product-grid featured-grid">
                <% List<Wine> wines = (List<Wine>) request.getAttribute("wines");
                   NumberFormat money = NumberFormat.getCurrencyInstance(new Locale("pt", "BR"));
                   String search = request.getParameter("busca");
                   int shown = 0;
                   for (Wine wine : wines) {
                       if (search != null && !search.trim().isEmpty() &&
                           !wine.getName().toLowerCase(new Locale("pt", "BR")).contains(search.trim().toLowerCase(new Locale("pt", "BR"))) &&
                           !wine.getGrape().toLowerCase(new Locale("pt", "BR")).contains(search.trim().toLowerCase(new Locale("pt", "BR")))) continue;
                       shown++; %>
                <article class="product-card">
                    <% if (wine.getImageUrl() != null && !wine.getImageUrl().isEmpty()) { %>
                    <a class="product-image" href="adega.jsp"><img src="<%= Html.escape(wine.getImageUrl()) %>" alt="Garrafa de <%= Html.escape(wine.getName()) %>"></a>
                    <% } %>
                    <div class="tags"><% for (String tag : wine.getTags().split(",")) { if (!tag.trim().isEmpty()) { %><span><%= Html.escape(tag.trim()) %></span><% } } %></div>
                    <h3 class="serif"><a href="adega.jsp"><%= Html.escape(wine.getName()) %></a></h3>
                    <p class="desc"><%= Html.escape(wine.getGrape()) %>, <%= wine.getVintage() %></p>
                    <p class="desc"><%= Html.escape(wine.getDescription()) %></p>
                    <p class="price"><%= money.format(wine.getPrice()) %></p>
                    <button class="product-action<%= shown == 1 ? "" : " product-action-outline" %>" type="button">Adicionar ao carrinho</button>
                </article>
                <% } if (shown == 0) { %><p>Nenhum vinho encontrado.</p><% } %>
            </div>
        </section>
    </main>

    <footer class="site-footer store-footer">
        <a class="logo serif" href="<%= request.getContextPath() %>/home">Vignette</a>
        <nav class="footer-links" aria-label="Links institucionais">
            <a href="comunidade.jsp">Nossa herança</a>
            <a href="comunidade.jsp#eventos">Salas de degustação</a>
            <a href="#colecoes">Política de envio</a>
            <a href="#colecoes">Privacidade</a>
            <a href="#colecoes">Termos</a>
        </nav>
        <small>© 2026 Vignette Vinicultura. Todos os direitos reservados.</small>
    </footer>
</body>
</html>
