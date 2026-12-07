using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.Sqlite;
using Microsoft.EntityFrameworkCore;
using VinheriaAgnello.Estoque.Api.Controllers;
using VinheriaAgnello.Estoque.Api.Data;
using VinheriaAgnello.Estoque.Api.Models;
using VinheriaAgnello.Estoque.Api.Repositories;

namespace VinheriaAgnello.Estoque.Tests;

public class ProdutosControllerTests : IDisposable
{
    private readonly SqliteConnection _connection;
    private readonly EstoqueContext _context;
    private readonly ProdutosController _controller;

    public ProdutosControllerTests()
    {
        _connection = new SqliteConnection("Data Source=:memory:");
        _connection.Open();
        _context = new EstoqueContext(new DbContextOptionsBuilder<EstoqueContext>().UseSqlite(_connection).Options);
        _context.Database.Migrate();
        _controller = new ProdutosController(new ProdutoRepository(_context));
    }

    public void Dispose()
    {
        _context.Dispose();
        _connection.Dispose();
    }

    [Fact]
    public async Task Cadastrar_RetornaCreated()
    {
        var produto = new Produto { Nome = "Taça de cristal", Categoria = "Acessório", Preco = 49.9m, QuantidadeEstoque = 20 };

        var resultado = await _controller.Cadastrar(produto);

        var created = Assert.IsType<CreatedAtActionResult>(resultado.Result);
        Assert.Equal(nameof(ProdutosController.BuscarPorId), created.ActionName);
    }

    [Fact]
    public async Task BuscarPorId_Inexistente_RetornaNotFound()
    {
        var resultado = await _controller.BuscarPorId(999);

        Assert.IsType<NotFoundResult>(resultado.Result);
    }

    [Fact]
    public async Task Atualizar_IdDiferente_RetornaBadRequest()
    {
        var produto = new Produto { Id = 2, Nome = "X", Categoria = "Tinto" };

        Assert.IsType<BadRequestObjectResult>(await _controller.Atualizar(1, produto));
    }

    [Fact]
    public async Task Remover_RetornaNoContentDepoisNotFound()
    {
        Assert.IsType<NoContentResult>(await _controller.Remover(3));
        Assert.IsType<NotFoundResult>(await _controller.Remover(3));
    }
}
