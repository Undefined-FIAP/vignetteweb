<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Home - Vignette</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <div class="logo serif">Vignette</div>
        <nav>
            <span class="active">Coleções</span>
            <span>Entrar</span>
            <span>Criar conta</span>
        </nav>
        <div class="cart" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                <path d="M5 8h14l1 13H4L5 8Z" />
                <path d="M9 9V6a3 3 0 0 1 6 0v3" />
            </svg>
        </div>
    </header>

    <main>
        <section class="hero">
            <h1 class="serif">Descubra sua Safra Perfeita</h1>
            <label class="search-field">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" aria-hidden="true">
                    <circle cx="11" cy="11" r="7" />
                    <path d="m16 16 4 4" />
                </svg>
                <input type="text" placeholder="Pergunte qualquer coisa..." aria-label="Pesquisar vinhos">
            </label>
        </section>

        <div class="section-title">
            <h2 class="serif">Seleções em Destaque</h2>
            <a href="#" style="color: #333; text-decoration: none; font-size: 0.9rem;">Ver Todos →</a>
        </div>

        <section class="product-grid">
            <!-- Produto 1 -->
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1584916201218-f4242ceb4809?w=300&q=80" alt="Vinho 1">
                <div class="tags"><span>Tannic</span><span>Oak</span></div>
                <h3 class="serif">Château Luminaire</h3>
                <p class="desc">Cabernet Sauvignon, 2018</p>
                <p class="price">$145.00</p>
                <button class="btn-primary">Adicionar ao Carrinho</button>
            </div>
            
            <!-- Produto 2 -->
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1585553616435-2dc0a54e271d?w=300&q=80" alt="Vinho 2">
                <div class="tags"><span>Crisp</span><span>Citrus</span></div>
                <h3 class="serif">Domaine de l'Aube</h3>
                <p class="desc">Chardonnay, 2021</p>
                <p class="price">$95.00</p>
                <button class="btn-outline">Adicionar ao Carrinho</button>
            </div>

            <!-- Produto 3 -->
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1569919659476-f0852f6834b7?w=300&q=80" alt="Vinho 3">
                <div class="tags"><span>Earthy</span><span>Fruity</span></div>
                <h3 class="serif">Reserva Nostalgia</h3>
                <p class="desc">Pinot Noir, 2019</p>
                <p class="price">$180.00</p>
                <button class="btn-outline">Adicionar ao Carrinho</button>
            </div>
        </section>
    </main>

    <footer class="site-footer">
        <span class="serif">Vignette</span>
        <p>Uma boa história merece um bom vinho.</p>
        <small>&copy; 2026 Vignette. Todos os direitos reservados.</small>
    </footer>
</body>
</html>