using Microsoft.EntityFrameworkCore;
using VinheriaAgnello.Estoque.Api.Data;
using VinheriaAgnello.Estoque.Api.Repositories;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddDbContext<EstoqueContext>(options =>
    options.UseSqlite(builder.Configuration.GetConnectionString("Estoque")));
builder.Services.AddScoped<ProdutoRepository>();
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

// aplica as migrations ao subir, assim o banco e o seed ja ficam prontos
using (var scope = app.Services.CreateScope())
{
    scope.ServiceProvider.GetRequiredService<EstoqueContext>().Database.Migrate();
}

app.UseSwagger();
app.UseSwaggerUI();

app.MapControllers();

app.Run();

public partial class Program { }
