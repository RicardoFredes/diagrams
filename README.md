# diagrams

Diagramas de arquitetura como código, em [D2](https://d2lang.com). Cada projeto tem uma pasta com o
fonte (`.d2`) e a imagem gerada (`.svg`), que os READMEs dos projetos referenciam por URL.

| Projeto | Diagrama |
|---|---|
| [case-cell-shop](case-cell-shop/) | [Visão geral](case-cell-shop/overview.svg) ([fonte](case-cell-shop/overview.d2)), para telas pequenas |
| | [Visão geral horizontal](case-cell-shop/overview-wide.svg) ([fonte](case-cell-shop/overview-wide.d2)), para desktop pequeno e README |
| | [Visão geral amigável](case-cell-shop/overview-friendly.svg) ([fonte](case-cell-shop/overview-friendly.d2)): ícones e passos numerados |
| | [Visão geral com formas](case-cell-shop/overview-shapes.svg) ([fonte](case-cell-shop/overview-shapes.d2)): teste com a forma que simboliza cada componente |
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

Layout:

- Diagrama grande: `direction: right` com o engine ELK (configurado no próprio `.d2`). Evite `grid-columns`
  em containers que recebem setas de fora: as setas passam a cruzar o diagrama em linha reta.
- Diagrama pequeno com posição fixa: `grid-rows` e `grid-columns` juntos preenchem a grade linha a linha;
  um nó vazio com `style.opacity: 0` deixa uma célula em branco (ver `case-cell-shop/overview-wide.d2`).

Ícones em `assets/icons/`: logos do [Devicon](https://devicon.dev) (MIT) e ícones do
[icons.terrastruct.com](https://icons.terrastruct.com). O D2 embute os ícones no SVG gerado.
