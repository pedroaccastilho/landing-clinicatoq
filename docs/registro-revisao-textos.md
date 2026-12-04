# Registro de revisão de textos

Registro exigido pelo CA23 e CA29 (TOQ-DEM-002). Lista cada texto da página, na versão do desenho v5 (2026-12-04 09:22).

- **Aprovação dos textos:** informada pelo Orquestrador de agentes em 2026-12-04 ("textos listados pelo Analista de negócios aprovados pelo jurídico"). A PR, o nome do responsável jurídico e a data da validação formal: **não informado**. Registro formal do CMO: handoff `aprovacao-humano` de 2026-12-04 09:25.
- **Regra de CA21:** nenhum texto contém "cura", "curar", "garantido", "garante" ou "garantia" referidos a resultado.

| ID | Local | Texto (exato, conforme CA27) | Status |
|---|---|---|---|
| T1 | Abertura | Fisioterapia, pilates e tratamento com ondas de choque em Mogi Mirim. Um espaço para cuidar do seu movimento, com atenção a cada pessoa. | aprovado pelo jurídico; registrado no handoff aprovacao-humano de 2026-12-04 09:25 |
| T2 | Fisioterapia | Atendimento de fisioterapia voltado ao cuidado do movimento e à recuperação. Fale com a clínica para saber como podemos ajudar. | idem |
| T3 | Pilates | Aulas de pilates em grupo, em ambiente acolhedor, para fortalecer e cuidar do corpo. | idem |
| T4 | Ondas de choque | Tratamento com ondas de choque, indicado para algumas condições musculoesqueléticas. Lista: fascite plantar; bursite; epicondilite; tendinopatias; algumas lesões meniscais. | idem. "algumas condições musculoesqueléticas" foi apontado como ponto de validação jurídica no desenho v5 (item 2 das suposições) |
| CA28 | Ondas de choque (aviso) | A indicação do tratamento depende de avaliação profissional. | idem |
| T6 | Contato | Texto antigo "Converse com a equipe pelo telefone ou pelo WhatsApp." **retirado da página** (cita telefone, que saiu na v8). Novo texto adotado pelo CMO: "Converse com a equipe pelo WhatsApp." | **não publicado**: pendente de validação jurídica (V14); a página traz só um marcador oculto |
| V5 (chamada) | Faixa de destaque | O próximo passo é uma conversa. | escolhido pelo humano (Designer, 2026-12-04); **pendente de validação jurídica (CA47); bloqueia a publicação** |
| Rótulo | Botões do WhatsApp (hero, faixa e Contato) | "Entrar em contato" (escolhido pelo humano, V16). Alternativa sem texto novo: "WhatsApp" | **texto novo, pendente de validação jurídica (CA47); bloqueia a publicação**. Troca em um único ponto (`--rotulo-botao` e `--complemento-nome`, em `styles.css`) |
| T7 | Rodapé (CA12) | Os serviços desta página dependem de avaliação profissional. As informações aqui apresentadas não substituem a consulta com um profissional de saúde. | idem |

## Textos sem alteração de conteúdo

- Títulos: "Clínica TOQ" e subtítulo "A Clínica do Movimento" (CA1); "Fisioterapia", "Pilates", "Ondas de choque", "Contato".
- "Serviços" (título da seção, v8): aparece no wireframe do Designer, mas não estava na lista de textos aprovados; sinalizado ao GP para confirmação.
- Numeração decorativa "01", "02", "03" nos cartões (v8, aceita pelo humano).
- Endereço "Rua Guararapes, nº 161, Mogi Mirim - SP" e horário "07h00 às 19h00" (CA7, CA8).
- "Instagram oficial: @clinicatoq" (CA13). Os rótulos "Telefone" e "WhatsApp" dos botões saíram na v8 (ver linha "Rótulo").

## Histórico

| Data | Alteração | Responsável |
|---|---|---|
| 2026-12-03 | Registro inicial com os textos do rebranding | Dev front-end |
| 2026-12-04 | Textos substituídos pelos T1 a T7 do desenho v5 | Dev front-end |
