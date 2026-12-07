using Microsoft.EntityFrameworkCore;
using VinheriaAgnello.Estoque.Api.Data;
using VinheriaAgnello.Estoque.Api.Models;

namespace VinheriaAgnello.Estoque.Api.Repositories;

public class ProdutoRepository
{
    private readonly EstoqueContext _context;

    public ProdutoRepository(EstoqueContext context)
    {
        _context = context;
    }

    public async Task<List<Produto>> ListarAsync(string? nome = null)
    {
        var query = _context.Produtos.AsNoTracking();
        if (!string.IsNullOrWhiteSpace(nome))
            query = query.Where(p => EF.Functions.Like(p.Nome, $"%{nome.Trim()}%"));
        return await query.OrderBy(p => p.Nome).ToListAsync();
    }

    public Task<Produto?> BuscarPorIdAsync(int id) =>
        _context.Produtos.AsNoTracking().FirstOrDefaultAsync(p => p.Id == id);

    public async Task<Produto> AdicionarAsync(Produto produto)
    {
        _context.Produtos.Add(produto);
        await _context.SaveChangesAsync();
        return produto;
    }

    public async Task<bool> AtualizarAsync(Produto produto)
    {
        var existente = await _context.Produtos.FindAsync(produto.Id);
        if (existente is null)
            return false;

        _context.Entry(existente).CurrentValues.SetValues(produto);
        await _context.SaveChangesAsync();
        return true;
    }

    public async Task<bool> RemoverAsync(int id)
    {
        var produto = await _context.Produtos.FindAsync(id);
        if (produto is null)
            return false;

        _context.Produtos.Remove(produto);
        await _context.SaveChangesAsync();
        return true;
    }
}
