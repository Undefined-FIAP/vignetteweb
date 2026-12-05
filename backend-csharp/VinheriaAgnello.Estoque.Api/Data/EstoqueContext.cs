using Microsoft.EntityFrameworkCore;
using VinheriaAgnello.Estoque.Api.Models;

namespace VinheriaAgnello.Estoque.Api.Data;

public class EstoqueContext : DbContext
{
    public EstoqueContext(DbContextOptions<EstoqueContext> options) : base(options)
    {
    }

    public DbSet<Produto> Produtos => Set<Produto>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Produto>().ToTable("Produtos");
        modelBuilder.Entity<Produto>().HasData(
            new Produto { Id = 1, Nome = "Château Luminaire", Categoria = "Tinto", Uva = "Cabernet Sauvignon", Pais = "França", Safra = 2018, Preco = 145.00m, QuantidadeEstoque = 12, Descricao = "Encorpado, com notas de carvalho." },
            new Produto { Id = 2, Nome = "Domaine de l'Aube", Categoria = "Branco", Uva = "Chardonnay", Pais = "França", Safra = 2021, Preco = 95.00m, QuantidadeEstoque = 18, Descricao = "Fresco e cítrico." },
            new Produto { Id = 3, Nome = "Reserva Nostalgia", Categoria = "Tinto", Uva = "Pinot Noir", Pais = "Chile", Safra = 2019, Preco = 180.00m, QuantidadeEstoque = 7, Descricao = "Elegante, com perfil frutado." },
            new Produto { Id = 4, Nome = "Brisa de Provence", Categoria = "Rosé", Uva = "Grenache", Pais = "França", Safra = 2022, Preco = 120.00m, QuantidadeEstoque = 10, Descricao = "Leve, com aroma de frutas vermelhas." },
            new Produto { Id = 5, Nome = "Serra Gaúcha Brut", Categoria = "Espumante", Uva = "Chardonnay e Pinot Noir", Pais = "Brasil", Safra = null, Preco = 89.90m, QuantidadeEstoque = 24, Descricao = "Método tradicional, perlage fino." },
            new Produto { Id = 6, Nome = "Saca-rolhas Sommelier", Categoria = "Acessório", Uva = "-", Pais = "Itália", Safra = null, Preco = 59.90m, QuantidadeEstoque = 30, Descricao = "Saca-rolhas de dois estágios em aço inox." }
        );
    }
}
