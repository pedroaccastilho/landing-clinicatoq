# Registro de revisão de textos

Registro exigido pelo CA23 e CA29 (TOQ-DEM-002). Lista cada texto da página, na versão do desenho v5 (2026-12-04 09:22).

- **Aprovação dos textos:** informada pelo Orquestrador de agentes em 2026-12-04 ("textos listados pelo Analista de negócios aprovados pelo jurídico"). A PR, o nome do responsável jurídico e a data da validação formal: **não informado**. Registro formal do CMO: handoff `aprovacao-humano` de 2026-12-04 09:25.
- **Regra de CA21:** nenhum texto contém "cura", "curar", "garantido", "garante" ou "garantia" referidos a resultado.

| ID | Local | Texto (exato, conforme CA27) | Status |
|---|---|---|---|
| T1 | Abertura | Fisioterapia, pilates e tratamento com ondas de choque em Mogi Mirim. Um espaço para cuidar do seu movimento, com atenção a cada pessoa. | aprovado pelo jurídico; registrado no handoff aprovacao-humano de 2026-12-04 09:25 |
| T2 | Fisioterapia | Atendimento de fisioterapia voltado ao cuidado do movimento e à recuperação. Fale com a clínica para saber como podemos ajudar. | idem |
| T3 | Pilates | Aulas de pilates em grupo, em ambiente acolhedor, para fortalecer e cuidar do corpo. | idem; **substituído na página** pelo texto D5-10 (TOQ-DEM-005), pendente de validação jurídica |
| T4 | Ondas de choque | Tratamento com ondas de choque, indicado para algumas condições musculoesqueléticas. Lista: fascite plantar; bursite; epicondilite; tendinopatias; algumas lesões meniscais. | idem. "algumas condições musculoesqueléticas" foi apontado como ponto de validação jurídica no desenho v5 (item 2 das suposições) |
| CA28 | Ondas de choque (aviso) | A indicação do tratamento depende de avaliação profissional. | idem |
| T6 | Contato | Texto antigo "Converse com a equipe pelo telefone ou pelo WhatsApp." **retirado da página** (cita telefone, que saiu na v8). Novo texto adotado pelo CMO: "Converse com a equipe pelo WhatsApp." | **não publicado**: pendente de validação jurídica (V14); a página traz só um marcador oculto |
| V5 (chamada) | Faixa de destaque | O próximo passo é uma conversa. | escolhido pelo humano (Designer, 2026-12-04); **pendente de validação jurídica (CA47); bloqueia a publicação** |
| V5 (título do hero) | Hero | Cuidado com o movimento, perto de você, em Mogi Mirim. | escolhido pelo humano (TOQ-DEM-005, ideia 3); **pendente de validação jurídica (CA65)**; uma só vez na página |
| D5-1 | Seção "Como falar com a clínica" (h2) | Como falar com a clínica | texto novo (TOQ-DEM-005); **pendente de validação jurídica (CA65)** |
| D5-2 | Passo 1 | Toque em 'Entrar em contato'. | escolhido pelo humano; **pendente de validação jurídica (CA65)**. Aspas simples, como no registro de `aprovacoes.md` |
| D5-3 | Passo 2 | Conte o que você procura: fisioterapia, pilates ou ondas de choque. | texto da especificação do BA; **pendente de validação jurídica (CA65)** |
| D5-4 | Passo 3 | A equipe responde e combina os próximos passos. | texto da especificação; fato F1 confirmado pelo humano; **pendente de validação jurídica (CA65)** |
| D5-5 | Seção "Perguntas frequentes" (h2) | Perguntas frequentes | texto novo; **pendente de validação jurídica (CA65)** |
| D5-6 | Pergunta e resposta 1 | Qual serviço procurar? / Se estiver em dúvida, converse com a equipe pelo WhatsApp. Ela orienta sobre os serviços da clínica. | F1 confirmado; **pendente de validação jurídica (CA65)** |
| D5-7 | Pergunta e resposta 2 | As aulas de pilates são em grupo? / Sim. | **pendente de validação jurídica (CA65)** |
| D5-8 | Pergunta e resposta 3 | As ondas de choque servem para qualquer caso? / Não. A indicação depende de avaliação profissional. | repete o CA28 em outra seção; **pendente de validação jurídica (CA65)** |
| D5-9 | Cartão de Contato (h3) e horário | Onde estamos; "Segunda a sexta, 07h00 às 19h00" (dias confirmados pelo humano, F2). O rótulo do campo segue "Horário de funcionamento" | **pendente de validação jurídica (CA65)**; muda o horário já validado |
| D5-10 | Pilates (substitui o T3) | Aulas em grupo, em ambiente acolhedor. Um espaço para cuidar do corpo com acompanhamento. | F3 confirmado pelo humano; substitui o T3 já validado; **pendente de validação jurídica (CA65)** |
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
