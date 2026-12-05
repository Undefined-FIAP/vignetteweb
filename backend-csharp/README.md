# Estoque da Vinheria Agnello (C#)

Módulo de persistência do estoque feito na Fase 4. É uma Web API em ASP.NET Core 8 que guarda os produtos (vinhos e acessórios) em SQLite usando Entity Framework Core.

## Estrutura

- `VinheriaAgnello.Estoque.Api`: entidade `Produto`, `EstoqueContext`, `ProdutoRepository`, `ProdutosController` e as migrations.
- `VinheriaAgnello.Estoque.Tests`: testes xUnit do CRUD usando SQLite em memória.

## Como rodar

Precisa do .NET 8 SDK (`dotnet --version`).

```sh
cd backend-csharp
dotnet build
dotnet run --project VinheriaAgnello.Estoque.Api
```

A API sobe em <http://localhost:5080> e o Swagger fica em <http://localhost:5080/swagger>. Na primeira execução a migration cria o arquivo `estoque.db` com seis produtos de exemplo, os mesmos do app Android.

## Endpoints

| Método | Rota | O que faz |
| --- | --- | --- |
| GET | `/api/produtos?nome=` | lista os produtos (filtro opcional por nome) |
| GET | `/api/produtos/{id}` | busca um produto |
| POST | `/api/produtos` | cadastra |
| PUT | `/api/produtos/{id}` | atualiza |
| DELETE | `/api/produtos/{id}` | exclui |

## Testes

```sh
dotnet test
```

## Migrations

Se mudar a entidade, gere uma nova migration (precisa do `dotnet-ef`):

```sh
dotnet tool install --global dotnet-ef --version 8.0.34
dotnet ef migrations add NomeDaMigration --project VinheriaAgnello.Estoque.Api
```
