using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace VinheriaAgnello.Estoque.Api.Migrations
{
    /// <inheritdoc />
    public partial class CriacaoInicial : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "Produtos",
                columns: table => new
                {
                    Id = table.Column<int>(type: "INTEGER", nullable: false)
                        .Annotation("Sqlite:Autoincrement", true),
                    Nome = table.Column<string>(type: "TEXT", maxLength: 150, nullable: false),
                    Categoria = table.Column<string>(type: "TEXT", maxLength: 30, nullable: false),
                    Uva = table.Column<string>(type: "TEXT", maxLength: 100, nullable: false),
                    Pais = table.Column<string>(type: "TEXT", maxLength: 60, nullable: false),
                    Safra = table.Column<int>(type: "INTEGER", nullable: true),
                    Preco = table.Column<decimal>(type: "TEXT", nullable: false),
                    QuantidadeEstoque = table.Column<int>(type: "INTEGER", nullable: false),
                    Descricao = table.Column<string>(type: "TEXT", maxLength: 500, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Produtos", x => x.Id);
                });

            migrationBuilder.InsertData(
                table: "Produtos",
                columns: new[] { "Id", "Categoria", "Descricao", "Nome", "Pais", "Preco", "QuantidadeEstoque", "Safra", "Uva" },
                values: new object[,]
                {
                    { 1, "Tinto", "Encorpado, com notas de carvalho.", "Château Luminaire", "França", 145.00m, 12, 2018, "Cabernet Sauvignon" },
                    { 2, "Branco", "Fresco e cítrico.", "Domaine de l'Aube", "França", 95.00m, 18, 2021, "Chardonnay" },
                    { 3, "Tinto", "Elegante, com perfil frutado.", "Reserva Nostalgia", "Chile", 180.00m, 7, 2019, "Pinot Noir" },
                    { 4, "Rosé", "Leve, com aroma de frutas vermelhas.", "Brisa de Provence", "França", 120.00m, 10, 2022, "Grenache" },
                    { 5, "Espumante", "Método tradicional, perlage fino.", "Serra Gaúcha Brut", "Brasil", 89.90m, 24, null, "Chardonnay e Pinot Noir" },
                    { 6, "Acessório", "Saca-rolhas de dois estágios em aço inox.", "Saca-rolhas Sommelier", "Itália", 59.90m, 30, null, "-" }
                });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "Produtos");
        }
    }
}
