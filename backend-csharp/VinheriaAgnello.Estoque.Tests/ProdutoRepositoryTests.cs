using Microsoft.Data.Sqlite;
using Microsoft.EntityFrameworkCore;
using VinheriaAgnello.Estoque.Api.Data;
using VinheriaAgnello.Estoque.Api.Models;
using VinheriaAgnello.Estoque.Api.Repositories;

namespace VinheriaAgnello.Estoque.Tests;

public class ProdutoRepositoryTests : IDisposable
{
    // o banco in-memory do SQLite so existe enquanto a conexao estiver aberta
    private readonly SqliteConnection _connection;
    private readonly EstoqueContext _context;
    private readonly ProdutoRepository _repository;

    public ProdutoRepositoryTests()
    {
        _connection = new SqliteConnection("Data Source=:memory:");
        _connection.Open();
        var options = new DbContextOptionsBuilder<EstoqueContext>().UseSqlite(_connection).Options;
        _context = new EstoqueContext(options);
        _context.Database.Migrate();
        _repository = new ProdutoRepository(_context);
    }

    public void Dispose()
    {
        _context.Dispose();
        _connection.Dispose();
    }

    private static Produto NovoMalbec() => new()
    {
        Nome = "Malbec Reserva",
        Categoria = "Tinto",
        Uva = "Malbec",
        Pais = "Argentina",
        Safra = 2020,
        Preco = 110m,
        QuantidadeEstoque = 5,
        Descricao = "Teste"
    };

    [Fact]
    public async Task Listar_RetornaOsProdutosDoSeed()
    {
        var produtos = await _repository.ListarAsync();

        Assert.Equal(6, produtos.Count);
        Assert.Equal(produtos.Select(p => p.Nome).OrderBy(n => n), produtos.Select(p => p.Nome));
    }

    [Fact]
    public async Task Adicionar_GeraIdEPersiste()
    {
        var criado = await _repository.AdicionarAsync(NovoMalbec());

        Assert.True(criado.Id > 6);
        var salvo = await _repository.BuscarPorIdAsync(criado.Id);
        Assert.NotNull(salvo);
        Assert.Equal("Malbec Reserva", salvo.Nome);
    }

    [Fact]
    public async Task Atualizar_AlteraPrecoEQuantidade()
    {
        var produto = await _repository.BuscarPorIdAsync(1);
        produto!.Preco = 150m;
        produto.QuantidadeEstoque = 3;

        var ok = await _repository.AtualizarAsync(produto);

        Assert.True(ok);
        var atualizado = await _repository.BuscarPorIdAsync(1);
        Assert.Equal(150m, atualizado!.Preco);
        Assert.Equal(3, atualizado.QuantidadeEstoque);
    }

    [Fact]
    public async Task Atualizar_ProdutoInexistente_RetornaFalse()
    {
        var produto = NovoMalbec();
        produto.Id = 999;

        Assert.False(await _repository.AtualizarAsync(produto));
    }

    [Fact]
    public async Task Remover_ExcluiDoBanco()
    {
        Assert.True(await _repository.RemoverAsync(2));

        Assert.Null(await _repository.BuscarPorIdAsync(2));
        Assert.Equal(5, (await _repository.ListarAsync()).Count);
    }

    [Fact]
    public async Task Remover_ProdutoInexistente_RetornaFalse()
    {
        Assert.False(await _repository.RemoverAsync(999));
    }

    [Fact]
    public async Task Listar_FiltraPorNome()
    {
        await _repository.AdicionarAsync(NovoMalbec());

        var resultado = await _repository.ListarAsync("reserva");

        Assert.Equal(new[] { "Malbec Reserva", "Reserva Nostalgia" }, resultado.Select(p => p.Nome));
    }
}
