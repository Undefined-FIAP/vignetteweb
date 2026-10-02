<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
        <a class="logo serif" href="home.jsp">Vignette</a>
        <nav class="main-nav" aria-label="Navegação principal">
            <a class="active" href="home.jsp#colecoes">Coleções</a>
            <a href="comunidade.jsp">Comunidade</a>
            <a href="adega.jsp">Adega</a>
        </nav>
        <div class="header-actions" style="display: flex; align-items: center; gap: 12px; flex: 0 0 auto;">
            <a class="header-login" href="login.jsp">Entrar</a>
            <a class="cart-button" href="home.jsp#colecoes" aria-label="Carrinho" title="Carrinho">
                <img src="img/Icon.png" alt="">
            </a>
        </div>
    </header>

    <main>
        <section class="hero home-hero-original">
            <h1 class="serif">Descubra sua Safra Perfeita</h1>
            <form class="search-field" action="home.jsp" method="get">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" aria-hidden="true">
                    <circle cx="11" cy="11" r="7" />
                    <path d="m16 16 4 4" />
                </svg>
                <input type="search" name="busca" placeholder="Pergunte qualquer coisa..." aria-label="Pesquisar vinhos">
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
                <article class="product-card">
                    <a class="product-image" href="adega.jsp">
                        <img src="https://images.unsplash.com/photo-1584916201218-f4242ceb4809?auto=format&fit=crop&w=720&q=85" alt="Garrafa de vinho Château Luminaire">
                    </a>
                    <div class="tags"><span>Tânico</span><span>Carvalho</span></div>
                    <h3 class="serif"><a href="adega.jsp">Château Luminaire</a></h3>
                    <p class="desc">Cabernet Sauvignon, 2018</p>
                    <p class="price">R$ 145,00</p>
                    <button class="product-action" type="button">Adicionar ao carrinho</button>
                </article>

                <article class="product-card">
                    <a class="product-image" href="adega.jsp">
                        <img src="https://images.unsplash.com/photo-1585553616435-2dc0a54e271d?auto=format&fit=crop&w=720&q=85" alt="Garrafa de vinho branco Domaine de l'Aube">
                    </a>
                    <div class="tags"><span>Fresco</span><span>Cítrico</span></div>
                    <h3 class="serif"><a href="adega.jsp">Domaine de l'Aube</a></h3>
                    <p class="desc">Chardonnay, 2021</p>
                    <p class="price">R$ 95,00</p>
                    <button class="product-action product-action-outline" type="button">Adicionar ao carrinho</button>
                </article>

                <article class="product-card">
                    <a class="product-image" href="adega.jsp">
                        <img src="https://images.unsplash.com/photo-1569919659476-f0852f6834b7?auto=format&fit=crop&w=720&q=85" alt="Garrafa de vinho Reserva Nostalgia">
                    </a>
                    <div class="tags"><span>Terroso</span><span>Frutado</span></div>
                    <h3 class="serif"><a href="adega.jsp">Reserva Nostalgia</a></h3>
                    <p class="desc">Pinot Noir, 2019</p>
                    <p class="price">R$ 180,00</p>
                    <button class="product-action product-action-outline" type="button">Adicionar ao carrinho</button>
                </article>
            </div>
        </section>
    </main>

    <footer class="site-footer store-footer">
        <a class="logo serif" href="home.jsp">Vignette</a>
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