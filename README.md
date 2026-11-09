# Minicurso: Relatórios e apresentações com Quarto no RStudio

Minicurso de 4 horas para quem nunca usou R nem RStudio, do Lab MESTRE UFU em parceria com a Laplace Consultoria (empresa júnior). Tudo é feito em Quarto. A identidade visual é a do Lab MESTRE (Manual da Marca v1.2), com o logo da Laplace ao lado do Lab na capa e no fim dos slides, no cabeçalho e no rodapé da apostila e na página de entrada. O rodapé dos slides cita as duas.

**Material para os participantes: <https://matheusguerrero.github.io/minicurso-quarto/>** ([slides](https://matheusguerrero.github.io/minicurso-quarto/slides.html), [apostila em PDF](https://matheusguerrero.github.io/minicurso-quarto/apostila.pdf), [pasta do curso em .zip](https://matheusguerrero.github.io/minicurso-quarto/participantes/minicurso-quarto.zip)).

Este README é o guia de quem dá o curso.

## O que tem aqui

| Arquivo ou pasta | Para quê |
|:--|:--|
| `index.qmd` → `index.html` | página de entrada no GitHub Pages, com os links para o material |
| `slides.qmd` → `slides.html` | os slides do curso (revealjs, arquivo único, funciona sem internet) |
| `apostila.qmd` → `apostila.html` e `apostila.pdf` | instalação, roteiro e consulta rápida para os participantes |
| `participantes/minicurso-quarto/` | a pasta que os participantes recebem (projeto RStudio, dados, checkpoints, `extras/labmestre.yml`) |
| `participantes/minicurso-quarto.zip` | a mesma pasta compactada, com os slides e a apostila em `material/` |
| `_tema/` | identidade visual: SCSS dos slides e do HTML, preâmbulo LaTeX, capa, filtro das divisórias, cronômetro, fontes e logos |
| `img/` | capturas dos resultados usadas nos slides |
| `referencias.bib` | referências dos dados |

## Antes do curso

1. **Confira o endereço do material.** Os slides e a apostila mandam baixar o zip em `matheusguerrero.github.io/minicurso-quarto`, a página deste repositório no GitHub Pages. Se o endereço mudar, troque o campo `materiais:` no cabeçalho de `slides.qmd` e de `apostila.qmd` e renderize os dois de novo.
2. **Mande a apostila uma semana antes**, pedindo a instalação (seção "Antes do curso"). A instalação do TinyTeX é o passo que mais falha.
3. **Leve post-its de duas cores** (verde: terminei; rosa: travei).

## Durante o curso

- Abra `slides.html` no Chrome. <kbd>S</kbd> abre o modo apresentador: as notas trazem o horário previsto de cada parte e os erros mais comuns.
- Nos slides "Sua vez", clique no cronômetro (canto superior direito) para iniciar ou pausar. Duplo clique reinicia. Quando o tempo acaba, ele fica dourado.
- Cada parte termina com um slide "Checkpoint", que aponta para o arquivo pronto em `checkpoints/`. Quem se perdeu abre o arquivo e continua dali.
- Se atrasar: encurte o "Sua vez" da Parte 2 e faça só o primeiro slide da Parte 5.

## Ritmo

| Início | Parte | Duração |
|:--|:--|:--|
| 0:00 | Abertura e checagem da instalação | 15 min |
| 0:15 | 1 · R e RStudio: o mínimo | 45 min |
| 1:00 | Pausa | 10 min |
| 1:10 | 2 · Relatório em HTML | 50 min |
| 2:00 | 3 · Relatório em PDF | 35 min |
| 2:35 | Pausa | 10 min |
| 2:45 | 4 · Apresentações: revealjs e beamer | 55 min |
| 3:40 | 5 · Identidade visual e compartilhamento | 20 min |

## Como renderizar

Pelo RStudio: abra o `.qmd` e clique em **Render**. Pelo Terminal, nesta pasta:

```bash
quarto render slides.qmd
```

```bash
quarto render apostila.qmd
```

Requisitos: Quarto 1.6 ou mais recente (testado com 1.10, o que vem com o RStudio), os pacotes R `rmarkdown`, `knitr`, `ggplot2` e `plotly`, e um LaTeX com LuaLaTeX para o PDF da apostila. Os slides executam o código R a partir de `participantes/minicurso-quarto/` (opção `root.dir`), então os resultados mostrados são os mesmos que os participantes vão ver.

Para refazer o zip depois de mudar algo na pasta dos participantes ou nos slides:

```bash
./empacotar.sh
```

Para publicar uma mudança: renderize o que mudou, rode `./empacotar.sh` se mexeu nos slides, na apostila ou na pasta dos participantes, e faça commit e push na branch `main`. O GitHub Pages atualiza o site em cerca de um minuto. Os arquivos renderizados (`*.html`, `apostila.pdf` e o zip) ficam no repositório de propósito: é deles que o site é servido.

Esta pasta está no OneDrive. Se uma renderização falhar com "compilation failed" sem erro de LaTeX, ou o sumário do PDF sair vazio, renderize de novo: é o OneDrive segurando um arquivo temporário.

## Notas para quem editar

- Não use `###` dentro dos cartões (`::: {.cartao}`): o Pandoc transforma o cartão numa seção e o revealjs passa a tratá-lo como slide. Use `[Título]{.titulo}` seguido de linha em branco.
- O knitr executa `` `r ...` `` mesmo dentro de blocos de código. Para mostrar o código literal, escreva `` `r knitr::inline_expr("nrow(pinguins)")` ``.
- Em revealjs o Quarto esconde o código por padrão. Os slides definem `echo: true` no cabeçalho.
- No CSS, "Source Sans 3" sem aspas invalida a regra inteira (o nome tem um número). Por isso a fonte é registrada como `SourceSans3` em `_tema/fontes.css` e no `extras/labmestre.yml` dos participantes.
- O `extras/labmestre.yml` busca as fontes no site do Lab (`labmestreufu.com.br/assets/fonts/`). Se o site mudar essas URLs, atualize o arquivo.
- Logos da Laplace: `_tema/img/laplace-logo-cor.png` (fundos claros) e `laplace-logo-branco.png` (fundos escuros), recortados da imagem do logo enviada pela Laplace. O manual da Laplace não traz versão vetorial nem versão em branco; a branca foi feita a partir do contorno do logo colorido. Se a Laplace mandar arquivos oficiais, troque esses dois mantendo os nomes.
- Classes de slide: `.junto` (Faça junto), `.sua-vez`, `.solucao`, `.checkpoint` e `.compacto` (código menor). Divisórias: `# [Parte N]{.sobretitulo} Título {.divisor}`.
