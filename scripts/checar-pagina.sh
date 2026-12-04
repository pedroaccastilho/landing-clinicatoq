#!/usr/bin/env bash
# Checagens automatizadas da landing page da Clínica TOQ.
# Uso: bash scripts/checar-pagina.sh
# Sai com código 1 se alguma checagem falhar. Sem dependências externas.

set -u

PAGINA="index.html"
FALHAS=0

falha() {
  echo "FALHA: $1"
  FALHAS=$((FALHAS + 1))
}

ok() {
  echo "OK: $1"
}

if [ ! -f "$PAGINA" ]; then
  echo "FALHA: arquivo $PAGINA não encontrado"
  exit 1
fi

# CA11: palavras proibidas no texto da página, como palavras inteiras
if grep -n -i -w -E "cura|curar|garantido|garante|garantia" "$PAGINA" >/dev/null; then
  falha "CA11: palavra proibida encontrada em $PAGINA"
  grep -n -i -w -E "cura|curar|garantido|garante|garantia" "$PAGINA"
else
  ok "CA11: nenhuma palavra proibida"
fi

# CA14: nenhum elemento de entrada de dados
if grep -n -i -E "<form|<input|<select|<textarea" "$PAGINA" >/dev/null; then
  falha "CA14: elemento de formulário ou campo de entrada encontrado"
else
  ok "CA14: sem formulário nem campo de entrada"
fi

# CA15, CA25, CA26 e CA34 (v9): as únicas imagens permitidas são o logo oficial no
# cabeçalho e a fachada HD com alt próprio. Sem selo (DS: não aplicar na v9).
# Qualquer outra tag de imagem, picture ou svg inline falha.
TAGS_IMG=$(grep -o -i -E "<img[^>]*>|<picture|<svg" "$PAGINA" | wc -l | tr -d ' ')
LOGO_OK=$(grep -c -E '<img src="assets/logo-toq-toq\.svg" alt="Logo da Clínica TOQ"' "$PAGINA")
FACHADA_OK=$(grep -c -E '<img src="assets/fachada-toq-hd\.jpg" alt="Fachada da Clínica TOQ"' "$PAGINA")
ICONES_OK=$(grep -c -E '<img src="assets/icone-(fisioterapia|pilates|ondas-choque).svg" alt="" width="48" height="48" aria-hidden="true">' "$PAGINA")
if [ "$TAGS_IMG" -eq 5 ] && [ "$LOGO_OK" -eq 1 ] && [ "$FACHADA_OK" -eq 1 ] && [ "$ICONES_OK" -eq 3 ]; then
  ok "CA15/CA25/CA26/CA34/V3: logo, fachada HD e três ícones de linha 48 px"
else
  falha "CA15/CA25/CA26/CA34/V3: imagens fora do previsto (tags: $TAGS_IMG, logo: $LOGO_OK, fachada: $FACHADA_OK, ícones: $ICONES_OK)"
fi

# Decisão 2: nenhum recurso externo carregado pelo navegador
# (links <a href> externos são permitidos; aqui só src, @import e url(http))
if grep -n -i -E "src=\"https?:|src='https?:" "$PAGINA" >/dev/null; then
  falha "decisão 2: recurso externo em src"
else
  ok "decisão 2: nenhum src externo"
fi

if grep -n -i -E "@import|url\(['\"]?https?:" styles.css >/dev/null 2>&1; then
  falha "decisão 2: @import ou url() externo em styles.css"
else
  ok "decisão 2: nenhum recurso externo no CSS"
fi

# Idioma e estrutura básica
if grep -q 'lang="pt-BR"' "$PAGINA"; then
  ok "idioma pt-BR declarado"
else
  falha "idioma pt-BR não declarado"
fi

H1_COUNT=$(grep -o -i "<h1[ >]" "$PAGINA" | wc -l | tr -d ' ')
if [ "$H1_COUNT" -eq 1 ]; then
  ok "um único h1"
else
  falha "esperado um h1, encontrado $H1_COUNT"
fi

# CA6 e CA12: avisos provisórios devem estar marcados com P9 até a validação
P9_COUNT=$(grep -o "data-pendencia=\"P9\"" "$PAGINA" | wc -l | tr -d ' ')
if [ "$P9_COUNT" -ge 3 ]; then
  ok "avisos P9 marcados ($P9_COUNT)"
else
  falha "esperado ao menos 3 marcações P9, encontrado $P9_COUNT"
fi

# CA19: ações "Telefone" e "WhatsApp" aparecem ao menos duas vezes (cabeçalho e contato)
TEL_ACOES=$(grep -o ">Telefone</a>" "$PAGINA" | wc -l | tr -d ' ')
# WhatsApp pode trazer texto oculto para leitor de tela (span sr-only) antes do </a>
WA_ACOES=$(grep -o -E ">WhatsApp(<span class=\"sr-only\">[^<]*</span>)?</a>" "$PAGINA" | wc -l | tr -d ' ')
if [ "$TEL_ACOES" -ge 2 ] && [ "$WA_ACOES" -ge 2 ]; then
  ok "CA19: ações Telefone ($TEL_ACOES) e WhatsApp ($WA_ACOES)"
else
  falha "CA19: esperado ao menos 2 ações Telefone e 2 WhatsApp, encontrado $TEL_ACOES e $WA_ACOES"
fi

# CA18: cores e fontes só no bloco :root de styles.css (troca em um único ponto)
# Remove o bloco :root e procura cor literal ou fonte literal no restante
# O bloco @font-face (v9, CA41) declara o nome da fonte e fica fora do :root por necessidade do CSS.
RESTO_CSS=$(sed -e '/^:root {/,/^}/d' -e '/^@font-face {/,/^}/d' styles.css)
if echo "$RESTO_CSS" | grep -n -E "#[0-9a-fA-F]{3,8}([^0-9a-fA-F]|$)|rgba?\(|hsla?\(" >/dev/null; then
  falha "CA18: cor literal fora do bloco :root de styles.css"
  echo "$RESTO_CSS" | grep -n -E "#[0-9a-fA-F]{3,8}([^0-9a-fA-F]|$)|rgba?\(|hsla?\("
elif echo "$RESTO_CSS" | grep -n "font-family:" | grep -v "var(--" >/dev/null; then
  falha "CA18: font-family literal fora do bloco :root de styles.css"
else
  ok "CA18: cores e fontes só no bloco :root"
fi

# CA23: registro de revisão de textos existe no repositório
if [ -f "docs/registro-revisao-textos.md" ]; then
  ok "CA23: registro de revisão de textos presente"
else
  falha "CA23: docs/registro-revisao-textos.md não encontrado"
fi

echo ""
if [ "$FALHAS" -eq 0 ]; then
  echo "Todas as checagens passaram."
  exit 0
fi
echo "$FALHAS checagem(ns) falharam."
exit 1
