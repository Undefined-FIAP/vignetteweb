using System.ComponentModel.DataAnnotations;

namespace VinheriaAgnello.Estoque.Api.Models;

public class Produto
{
    public int Id { get; set; }

    [Required, MaxLength(150)]
    public string Nome { get; set; } = string.Empty;

    // Tinto, Branco, Rosé, Espumante ou Acessório
    [Required, MaxLength(30)]
    public string Categoria { get; set; } = string.Empty;

    [MaxLength(100)]
    public string Uva { get; set; } = string.Empty;

    [MaxLength(60)]
    public string Pais { get; set; } = string.Empty;

    public int? Safra { get; set; }

    [Range(0, 100000)]
    public decimal Preco { get; set; }

    [Range(0, int.MaxValue)]
    public int QuantidadeEstoque { get; set; }

    [MaxLength(500)]
    public string Descricao { get; set; } = string.Empty;
}
