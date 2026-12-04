# Landing page Clínica TOQ

Página única estática em HTML5 e CSS puro. Sem framework, sem JavaScript, sem imagens, sem formulário e sem recurso externo carregado pelo navegador.

Os únicos links externos são de saída (WhatsApp e Instagram), abertos em nova aba.

## Arquivos

| Arquivo | Função |
|---|---|
| `index.html` | Estrutura e todo o conteúdo da página |
| `styles.css` | Layout responsivo. Cores e fontes só no bloco `:root` (ver abaixo) |
| `docs/registro-revisao-textos.md` | Registro de revisão de textos (CA23): cada texto novo ou reescrito, com status jurídico |
| `scripts/checar-pagina.sh` | Checagens automatizadas (CA11, CA14, CA15, CA18, CA19, CA23, decisão 2, idioma) |

## Rebranding (TOQ-DEM-002)

- **Cores e fontes provisórias (CA18, pendência R1):** os valores do bloco `:root` de `styles.css` são neutros e não são a identidade da marca. Trocar somente nesse bloco, pelos valores do documento de identidade aprovado (com data). O script falha se aparecer cor ou fonte literal fora do `:root`.
- **Cabeçalho fixo:** logo à esquerda e botão só com o ícone do WhatsApp à direita (v8).
- **Nome em texto, sem logo (CA22).** Não adicionar arquivo de logo.
- **Branch e publicação:** a versão do rebranding fica em branch de teste ou revisão. A origem do GitHub Pages não muda até a validação jurídica (CA23) e a decisão D3. Não publicar antes disso.

## Como visualizar localmente

Abra o arquivo `index.html` no navegador. Não há build nem instalação.

Para conferir o layout, use as ferramentas de desenvolvedor do navegador nas larguras de 360 px e 1366 px e verifique que não há rolagem horizontal.

## Pendências antes da publicação

- **P9 (bloqueante para publicação):** os textos marcados com `data-pendencia="P9"` (CA6 e CA12) são provisórios e aguardam validação jurídica interna. Para localizá-los: `grep -n "P9" index.html`.
- **CA23 (bloqueante para publicação):** todo texto novo ou reescrito deve constar em `docs/registro-revisao-textos.md` com "validado pelo jurídico interno", data e responsável.
- **R1 (CA18):** cores e fontes definitivas aguardam o documento de identidade aprovado. Até lá, os valores do `:root` são provisórios.
- **D2:** fonte da marca. Se for hospedada no repositório, verificar a licença antes. Não carregar de serviço externo sem aprovação.
- **noindex:** removido em 2026-12-04 por aprovação escrita do humano (registro em `aprovacoes.md`).
- **Hospedagem e domínio (D1, D2):** decisões do humano responsável. Este repositório não define fornecedor nem domínio.

## Verificações (para o QA)

- Buscar no texto final por `cura`, `curar`, `garantido`, `garante` e `garantia` (CA11). Não deve haver ocorrências.
- Confirmar ausência de `<form>` e campos de entrada (CA14) e que as únicas imagens são as previstas na v8 (CA15): rode `bash scripts/checar-pagina.sh`.
- **Rótulo dos botões:** hoje "Entrar em contato" (texto novo, aguarda validação jurídica antes da publicação); para voltar a "WhatsApp", troque só `--rotulo-botao` e `--complemento-nome` (juntos) no `:root` de `styles.css`; as instruções estão no comentário do token.
- Confirmar que não há recurso de terceiros carregado (fontes, CSS ou scripts externos).
- Testar os botões do WhatsApp e o link do Instagram em celular real (CA13, CA48). O número de telefone saiu da página (CA9 revogado).

## Dados de contato

Os dados de contato estão apenas no `index.html`, para facilitar a troca futura. Não há credenciais, tokens ou dados pessoais de pacientes neste repositório.
