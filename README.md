# Landing page Clínica TOQ

Página única estática em HTML5 e CSS puro. Sem framework, sem JavaScript, sem imagens, sem formulário e sem recurso externo carregado pelo navegador.

Os únicos links externos são de saída (WhatsApp e Instagram), abertos em nova aba.

## Arquivos

| Arquivo | Função |
|---|---|
| `index.html` | Estrutura e todo o conteúdo da página |
| `styles.css` | Layout responsivo, cores e tipografia |

## Como visualizar localmente

Abra o arquivo `index.html` no navegador. Não há build nem instalação.

Para conferir o layout, use as ferramentas de desenvolvedor do navegador nas larguras de 360 px e 1366 px e verifique que não há rolagem horizontal.

## Pendências antes da publicação

- **P9 (bloqueante para publicação):** os textos marcados com `data-pendencia="P9"` (CA6 e CA12) são provisórios e aguardam validação jurídica interna. Para localizá-los: `grep -n "P9" index.html`.
- **noindex (decisão 9 / D3):** o `index.html` contém `<meta name="robots" content="noindex">` para o ambiente de teste. Remover essa linha somente após a validação do P9 e a aprovação do humano responsável.
- **Hospedagem e domínio (D1, D2):** decisões do humano responsável. Este repositório não define fornecedor nem domínio.

## Verificações (para o QA)

- Buscar no texto final por `cura`, `curar`, `garantido`, `garante` e `garantia` (CA11). Não deve haver ocorrências.
- Confirmar ausência de `<form>`, campos de entrada e `<img>` (CA14, CA15).
- Confirmar que não há recurso de terceiros carregado (fontes, CSS ou scripts externos).
- Testar os links `tel:`, WhatsApp e Instagram em celular real (CA9, CA10, CA13).

## Dados de contato

Os dados de contato estão apenas no `index.html`, para facilitar a troca futura. Não há credenciais, tokens ou dados pessoais de pacientes neste repositório.
