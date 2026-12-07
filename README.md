# diagrams

Diagramas de arquitetura como código, em [D2](https://d2lang.com). Cada projeto tem uma pasta com o
fonte (`.d2`) e a imagem gerada (`.svg`), que os READMEs dos projetos referenciam por URL.

| Projeto | Diagrama |
|---|---|
| [case-cell-shop](case-cell-shop/) | [Visão geral](case-cell-shop/overview.svg) ([fonte](case-cell-shop/overview.d2)), para telas pequenas |
| | [Arquitetura detalhada](case-cell-shop/architecture.svg) ([fonte](case-cell-shop/architecture.d2)) |

## Usar

```bash
brew install d2          # uma vez
make                     # gera o SVG de todo .d2 que mudou
make watch f=case-cell-shop/architecture.d2   # preview no navegador, recarrega a cada mudança
make png                 # PNG de cada SVG (brew install librsvg)
make check               # valida a sintaxe
```

## Novo diagrama

1. Crie `<projeto>/<nome>.d2` (copie as `classes` de um diagrama existente para manter o visual).
2. Rode `make` e faça commit do `.d2` e do `.svg` juntos.
3. No README do projeto, aponte para a imagem:

   ```markdown
   ![Arquitetura](https://raw.githubusercontent.com/<usuário>/diagrams/main/<projeto>/<nome>.svg)
   ```

Layout: `direction: right` com o engine ELK (configurado no próprio `.d2`). Evite `grid-columns` em
containers que recebem setas de fora: as setas passam a cruzar o diagrama em linha reta.
