<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Comunidade - Vignette</title>
	<link rel="stylesheet" href="css/style.css">
	<link rel="stylesheet" href="css/store.css">
</head>
<body class="community-page">
	<header class="site-header store-header">
		<a class="logo serif" href="home">Vignette</a>
		<nav class="main-nav" aria-label="Navegação principal">
			<a href="home#colecoes">Coleções</a>
			<a class="active" href="comunidade.jsp">Comunidade</a>
			<a href="adega.jsp">Adega</a>
		</nav>
		<div class="header-actions" style="display: flex; align-items: center; gap: 12px; flex: 0 0 auto;">
			<% if (session.getAttribute("userEmail") != null) { %><form action="logout" method="post"><button class="header-login" style="background:transparent;cursor:pointer;font-family:inherit" type="submit">Sair</button></form><% } else { %><a class="header-login" href="login.jsp">Entrar</a><% } %>
			<a class="cart-button" href="home#colecoes" aria-label="Carrinho" title="Carrinho">
				<img src="img/Icon.png" alt="">
			</a>
		</div>
	</header>

	<main>
		<section class="community-intro">
			<h1 class="serif">Conhecimento &amp;<br>Encontros</h1>
			<p>Explore a arte da viticultura através de nossos recursos educacionais com curadoria e<br class="desktop-break"> junte-se a nós em eventos exclusivos elaborados para os apaixonados mais exigentes.</p>
		</section>

		<section class="education-section">
			<div class="section-heading community-heading">
				<h2 class="serif">Central de Educação</h2>
				<a class="text-link" href="#artigos">Ver Todos os Artigos <span aria-hidden="true">→</span></a>
			</div>
			<div class="education-grid" id="artigos">
				<article class="education-feature education-feature-main">
					<img src="https://images.unsplash.com/photo-1510812431401-41d2bd2722f3?auto=format&fit=crop&w=1400&q=85" alt="Especialista servindo vinho em uma taça">
					<div class="education-overlay">
						<span class="article-category">Masterclass</span>
						<h3 class="serif">Dominando o Servir: Como Abrir uma Garrafa</h3>
						<p>Descubra as técnicas refinadas para decantar e preservar vinhos e elevar cada experiência.</p>
						<a href="#artigos">Ler Mais <span aria-hidden="true">→</span></a>
					</div>
				</article>
				<article class="education-feature education-feature-small">
					<img src="https://images.unsplash.com/photo-1516594915697-87eb3b1c14ea?auto=format&fit=crop&w=1000&q=85" alt="Taças de vinho para degustação">
					<div class="education-copy">
						<span class="article-category">Taças</span>
						<h3 class="serif">O Recipiente Importa: Um Guia para Taças de Vinho</h3>
						<a href="#artigos">Ler Mais <span aria-hidden="true">→</span></a>
					</div>
				</article>
				<article class="education-feature education-feature-wide">
					<img src="https://images.unsplash.com/photo-1506377247377-2a5b3b417ebb?auto=format&fit=crop&w=1300&q=85" alt="Barricas armazenadas em uma adega">
					<div class="education-copy">
						<h3 class="serif">Segredos da Adega: Armazenando sua Coleção</h3>
						<p>Aprenda os controles atmosféricos essenciais e as filosofias de organização necessárias para proteger suas safras mais valiosas ao longo de décadas.</p>
						<a href="#artigos">Ler Mais <span aria-hidden="true">→</span></a>
					</div>
				</article>
			</div>
		</section>

		<section class="events-section" id="eventos">
			<div class="events-copy">
				<p class="eyebrow">À MESA COM A VIGNETTE</p>
				<h2 class="serif">Encontros da Comunidade</h2>
				<p>Experimente Vignette pessoalmente. Junte-se aos nossos sommeliers e colegas entusiastas para degustações selecionadas e passeios exclusivos por vinhedos.</p>

				<article class="event-row">
					<div class="event-description">
						<p class="event-date">15 de Outubro, 2026</p>
						<h3 class="serif">Degustação ao Pôr do Sol no Domaine de la Lune</h3>
						<p class="event-location">Borgonha, França</p>
					</div>
					<a class="event-button" href="mailto:eventos@vignette.com?subject=Degusta%C3%A7%C3%A3o%20Domaine%20de%20la%20Lune">Reservar Agora</a>
				</article>

				<article class="event-row">
					<div class="event-description">
						<p class="event-date">08 de Novembro, 2026</p>
						<h3 class="serif">Tour pela Adega Histórica</h3>
						<p class="event-location">Napa Valley, EUA</p>
					</div>
					<a class="event-button" href="mailto:eventos@vignette.com?subject=Tour%20pela%20Adega">Reservar Agora</a>
				</article>
			</div>
		</section>
	</main>

	<footer class="site-footer store-footer">
		<a class="logo serif" href="home">Vignette</a>
		<nav class="footer-links" aria-label="Links institucionais">
			<a href="comunidade.jsp">Nossa herança</a><a href="#eventos">Salas de Degustação</a>
			<a href="#eventos">Política de Envio</a><a href="#eventos">Privacidade</a><a href="#eventos">Termos</a>
		</nav>
		<small>© 2026 Vignette Vinicultura. Todos os direitos reservados.</small>
	</footer>
</body>
</html>
