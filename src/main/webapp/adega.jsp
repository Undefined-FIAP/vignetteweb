<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Adega - Vignette</title>
	<link rel="stylesheet" href="css/style.css">
	<link rel="stylesheet" href="css/store.css">
	<link rel="stylesheet" href="css/theme.css">
</head>
<body class="store-page">
	<header class="site-header store-header">
		<a class="logo serif" href="home">Vignette</a>
		<nav class="main-nav" aria-label="Navegação principal">
			<a href="home">Coleções</a>
			<a href="comunidade.jsp">Comunidade</a>
			<a class="active" href="adega.jsp">Adega</a>
		</nav>
		<div class="header-actions" style="display: flex; align-items: center; gap: 12px; flex: 0 0 auto;">
			<% if (session.getAttribute("userEmail") != null) { %><form action="logout" method="post"><button class="header-login" type="submit">Sair</button></form><% } else { %><a class="header-login" href="login.jsp">Entrar</a><% } %>
			<a class="cart-button" href="home#colecoes" aria-label="Carrinho" title="Carrinho">
				<img src="img/Icon.png" alt="">
			</a>
		</div>
	</header>

	<main>
		<section class="wine-detail">
			<div class="wine-photo">
				<img src="img/figma/detail-bottle.png" alt="Garrafa Domaine de la Lune Pinot Noir 2018">
			</div>
			<div class="wine-information">
				<p class="wine-origin">Grand Cru · Borgonha, França</p>
				<h1 class="serif">Domaine de la Lune<br>Pinot Noir 2018</h1>
				<p class="wine-price">R$ 120,00</p>
				<button class="product-action wine-add" type="button">Adicionar ao carrinho</button>

				<dl class="wine-facts">
					<div><dt>Tipo</dt><dd>Tinto</dd></div>
					<div><dt>Uva</dt><dd>100% Pinot Noir</dd></div>
					<div><dt>Região</dt><dd>Borgonha</dd></div>
					<div><dt>Teor alcoólico</dt><dd>13,5%</dd></div>
				</dl>

				<div class="tasting-notes">
					<h2 class="serif">Notas de Degustação</h2>
					<div class="tasting-note">
						<span class="note-mark" aria-hidden="true">✿</span>
						<p><strong>Aroma</strong><span>Cereja, framboesa e especiarias sutis</span></p>
					</div>
					<div class="tasting-note">
						<span class="note-mark" aria-hidden="true">♜</span>
						<p><strong>Perfil de Sabor</strong><span>Taninos sedosos, acidez vibrante, final longo e elegante.</span></p>
					</div>
				</div>
			</div>
		</section>

		<section class="pairings-section">
			<div class="pairings-heading">
				<h2 class="serif">Combinações</h2>
				<p>Realce as notas complexas deste Pinot Noir da Borgonha com estas<br class="desktop-break"> combinações culinárias cuidadosamente selecionadas.</p>
			</div>
			<div class="pairing-grid">
				<article class="pairing-card">
					<img src="img/figma/pairing-cheese.png" alt="Seleção de queijos artesanais">
					<h3 class="serif">Queijos Artesanais</h3>
				</article>
				<article class="pairing-card">
					<img src="img/figma/pairing-duck.png" alt="Peito de pato assado servido com acompanhamentos">
					<h3 class="serif">Peito de Pato Assado</h3>
				</article>
				<article class="pairing-card">
					<img src="img/figma/pairing-cake.png" alt="Torta de chocolate">
					<h3 class="serif">Torta de Trufa de Chocolate</h3>
				</article>
			</div>
		</section>
	</main>

	<footer class="site-footer store-footer">
		<a class="logo serif" href="home">Vignette</a>
		<nav class="footer-links" aria-label="Links institucionais">
			<a href="comunidade.jsp">Nossa Herança</a><a href="comunidade.jsp#eventos">Salas de Degustação</a>
			<a href="#">Política de Envio</a><a href="#">Privacidade</a><a href="#">Termos</a>
		</nav>
		<div class="footer-social" aria-label="Redes sociais">
			<span><img src="img/figma/footer-public.svg" alt=""></span>
			<span><img src="img/figma/footer-share.svg" alt=""></span>
		</div>
		<small>© 2026 Vignette Viticulture. Todos os direitos reservados.</small>
	</footer>
</body>
</html>
