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
# v8: ícone do WhatsApp em quatro botões (cabeçalho, hero, Contato em branco; faixa na versão de acento)
ZAP_OK=$(grep -c -E '<img src="assets/icone-whatsapp(-acento)?\.svg" alt="" width="28" height="28" aria-hidden="true">' "$PAGINA")
if [ "$TAGS_IMG" -eq 9 ] && [ "$LOGO_OK" -eq 1 ] && [ "$FACHADA_OK" -eq 1 ] && [ "$ICONES_OK" -eq 3 ] && [ "$ZAP_OK" -eq 4 ]; then
  ok "CA15/CA25/CA26/CA34/V3/v8: logo, fachada HD, três ícones de serviço e quatro ícones do WhatsApp"
else
  falha "CA15/CA25/CA26/CA34/V3/v8: imagens fora do previsto (tags: $TAGS_IMG, logo: $LOGO_OK, fachada: $FACHADA_OK, serviços: $ICONES_OK, WhatsApp: $ZAP_OK)"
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

# v8 (CA19, CA48): contato só pelo WhatsApp. Quatro botões que abrem a conversa em nova aba
# (cabeçalho, hero, faixa e Contato). O CA9 foi revogado: nenhum link tel: e nenhum número escrito.
WA_BOTOES=$(grep -c -E 'class="botao[^"]*" href="https://wa\.me/[0-9]+" target="_blank" rel="noopener' "$PAGINA")
if [ "$WA_BOTOES" -eq 4 ]; then
  ok "CA19/CA48: quatro botões do WhatsApp em nova aba"
else
  falha "CA19/CA48: esperado 4 botões do WhatsApp com target=_blank e rel=noopener, encontrado $WA_BOTOES"
fi

# O número aparece só dentro do link wa.me (href); fora dele, nem tel: nem número escrito
if sed -e 's#https://wa\.me/[0-9]*##g' "$PAGINA" | grep -n -i -E 'tel:|\(19\)|99991-?5588' >/dev/null; then
  falha "CA9 revogado: link tel: ou número de telefone escrito na página"
else
  ok "CA9 revogado: sem link tel: e sem número de telefone escrito"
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

# TOQ-DEM-005 (CA62): termos proibidos dos textos novos, além dos do CA11
if grep -n -i -w -E "agende|agendar|gratuita|gratuito|grátis" "$PAGINA" >/dev/null; then
  falha "CA62: termo proibido encontrado (agende, gratuita ou grátis)"
else
  ok "CA62: sem agende, gratuita nem grátis"
fi

# TOQ-DEM-005 (CA59): "Como falar com a clínica" com lista numerada de exatamente três itens e sem botão
PASSOS_LI=$(sed -n '/<ol class="passos-lista"/,/<\/ol>/p' "$PAGINA" | grep -c "<li>")
PASSOS_BOTAO=$(sed -n '/class="passos secao/,/<\/section>/p' "$PAGINA" | grep -c -E 'class="botao|<button')
if [ "$PASSOS_LI" -eq 3 ] && [ "$PASSOS_BOTAO" -eq 0 ]; then
  ok "CA59: lista numerada de três passos, sem botão"
else
  falha "CA59: esperado 3 itens e nenhum botão em Como falar com a clínica (itens: $PASSOS_LI, botões: $PASSOS_BOTAO)"
fi

# TOQ-DEM-005 (CA60): três perguntas em details/summary, sem JavaScript (sem onclick e sem script ligado a details)
FAQ_DETAILS=$(grep -c "<details>" "$PAGINA")
FAQ_SUMMARY=$(grep -c "<summary>" "$PAGINA")
if [ "$FAQ_DETAILS" -eq 3 ] && [ "$FAQ_SUMMARY" -eq 3 ] && ! grep -q -i -E "onclick|<details[^>]*open" "$PAGINA"; then
  ok "CA60: três perguntas em details/summary, todas fechadas, sem JavaScript"
else
  falha "CA60: esperado 3 details e 3 summary, fechados e sem onclick (details: $FAQ_DETAILS, summary: $FAQ_SUMMARY)"
fi

# TOQ-DEM-005 (CA58 e CA61): endereço, horário, título do cartão e frase do hero aparecem uma vez cada
N_END=$(grep -c "Rua Guararapes" "$PAGINA")
N_HOR=$(grep -c "07h00 às 19h00" "$PAGINA")
N_ONDE=$(grep -c "<h3>Onde estamos</h3>" "$PAGINA")
N_FRASE=$(grep -c "Cuidado com o movimento, perto de você, em Mogi Mirim\." "$PAGINA")
if [ "$N_END" -eq 1 ] && [ "$N_HOR" -eq 1 ] && [ "$N_ONDE" -eq 1 ] && [ "$N_FRASE" -eq 1 ]; then
  ok "CA58/CA61: endereço, horário, Onde estamos e frase do hero uma vez cada"
else
  falha "CA58/CA61: contagens fora do previsto (endereço: $N_END, horário: $N_HOR, Onde estamos: $N_ONDE, frase: $N_FRASE)"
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
