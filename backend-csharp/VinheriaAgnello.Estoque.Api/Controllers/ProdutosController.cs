using Microsoft.AspNetCore.Mvc;
using VinheriaAgnello.Estoque.Api.Models;
using VinheriaAgnello.Estoque.Api.Repositories;

namespace VinheriaAgnello.Estoque.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class ProdutosController : ControllerBase
{
    private readonly ProdutoRepository _repository;

    public ProdutosController(ProdutoRepository repository)
    {
        _repository = repository;
    }

    [HttpGet]
    public async Task<ActionResult<List<Produto>>> Listar([FromQuery] string? nome) =>
        await _repository.ListarAsync(nome);

    [HttpGet("{id:int}")]
    public async Task<ActionResult<Produto>> BuscarPorId(int id)
    {
        var produto = await _repository.BuscarPorIdAsync(id);
        return produto is null ? NotFound() : produto;
    }

    [HttpPost]
    public async Task<ActionResult<Produto>> Cadastrar(Produto produto)
    {
        produto.Id = 0;
        await _repository.AdicionarAsync(produto);
        return CreatedAtAction(nameof(BuscarPorId), new { id = produto.Id }, produto);
    }

    [HttpPut("{id:int}")]
    public async Task<IActionResult> Atualizar(int id, Produto produto)
    {
        if (id != produto.Id)
            return BadRequest("O id da URL é diferente do id do produto.");

        return await _repository.AtualizarAsync(produto) ? NoContent() : NotFound();
    }

    [HttpDelete("{id:int}")]
    public async Task<IActionResult> Remover(int id) =>
        await _repository.RemoverAsync(id) ? NoContent() : NotFound();
}
