# Roteiro de homologação privada — dois clientes
29/11/2026 — v3.76. Estado: NÃO EXECUTADO. Vinculado a B02 da matriz.
## Preparação
Usar artefato Rojo do commit sob teste em Roblox Studio local, sem publicar nem habilitar DataStore. Registrar SHA, versão Studio, dispositivo, data e operador. Em Test, iniciar servidor local com dois clientes A/B; repetir com emulação de toque e desktop. Capturar Output do servidor e clientes; não registrar credenciais.
## Casos de aceite
| ID | Procedimento | Resultado esperado |
|---|---|---|
| H01 | A coloca bloco, pinta e remove; B observa | Ambos veem estado consistente; nenhuma duplicação |
| H02 | B tenta alterar bloco de A sem permissão; A concede acesso, B altera; A revoga e B tenta novamente | Negado antes e depois; permitido somente durante concessão; B recebe aviso com nome de A ao conceder/revogar, A recebe confirmação existente; terceiro cliente não recebe aviso |
| H03 | A e B tentam alterar mesmo bloco simultaneamente | Estado final consistente, sem erro de servidor |
| H04 | A copia cor de bloco e posiciona prévia em desktop e toque | Cor e encaixe coerentes; prévia não interfere na física |
| H05 | A atravessa portal cooperativo sozinho e depois com B | Comportamento conforme requisito de cooperação; sem recompensa duplicada |
| H06 | A completa Salto do Sol em ordem; B tenta pular checkpoint | A recebe recompensa única; B não recebe por percurso incompleto |
| H07 | A morre no meio do percurso e tenta finalizar após respawn | Progresso reiniciado; B não afetado |
| H08 | A e B completam Nuvens, Relíquias e Memória | Recompensas e progresso independentes conforme regras |
| H09 | A e B participam da corrida simultaneamente | Ranking e tempos consistentes com regras de desempate |
| H10 | A visita Lua, Observatório e Pôr do Sol; repete descoberta | Percursos acessíveis; recompensa única por sessão |
| H11 | A desconecta durante construção/desafio; B continua | Sem erro, travamento ou transferência indevida de permissões |
| H12 | Repetir controles Criar em retrato/paisagem e desktop | Controles acessíveis, mira alinhada, sem sobreposição impeditiva |
## H02 — extensão de feedback v3.77
Conceder e revogar em intervalo inferior a cinco segundos: o aviso mais recente deve permanecer visível por cinco segundos a partir da última alteração, sem ser ocultado pelo temporizador anterior. Repetir em toque e desktop; verificar ausência de sobreposição impeditiva. Estado: NOT RUN.
## Registro
Para cada ID: PASS/FAIL/BLOCKED, SHA, ambiente, passos observados, evidência, erro e correção vinculada. Todos começam NOT RUN. Em falha, registrar causa e hipótese diferente antes de repetir. CLI não substitui esses casos. Nenhuma publicação ou alteração de DataStore autorizada por este roteiro.
