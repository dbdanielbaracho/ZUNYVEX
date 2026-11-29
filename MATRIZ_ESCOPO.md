# Matriz de escopo e homologação — v3.75
29/11/2026. Derivada do Documento Mestre v3.74. Não constitui auditoria de execução nem altera a estimativa comercial histórica de 30%.
| Área | Evidência existente | Critério de aceite restante |
|---|---|---|
| Criar | BuildLedger, BuildPalette, codec; CI CLI | Colocar, pintar, remover e colaborar em dois clientes, desktop e toque |
| Explorar | Lua, Observatório, Pôr do Sol; DiscoveryLedger | Percursos acessíveis, recompensa única e respawn no motor |
| Jogar | Nuvens, Relíquias, Memória, Salto do Sol | Completar cada desafio no motor, incluindo morte e reconexão |
| Competir | Corrida e ranking de sessão | Dois jogadores simultâneos, tempos e desempate corretos |
| Compartilhar | Portais cooperativos e permissões de construção | Dois clientes, revogação de acesso e isolamento; compartilhamento de criações a definir |
| Persistência | Codec e armazenamento em sessão | Definir política, testar falhas e reconexão; DataStore permanece desativado |
| Personalização | Sem evidência de aceite | Definir escopo e validar interface |
| Monetização | Sem evidência de aceite | Definir produtos e validar compras em ambiente autorizado |
| Qualidade | CI 46238574544, 13 suítes CLI e build | Testes reais de motor, mobile, desktop e multiplayer |
| Publicação | Experiência privada | Aprovação do titular e critérios de lançamento cumpridos |
## Protocolo de medição
Cada entrega deve ter identificador, critério de aceite, peso acordado no escopo, commit, CI e evidência de motor quando aplicável. Não atribuir pesos retroativos arbitrários nem contar uma suíte como funcionalidade comercial concluída. Até inventário e pesos completos, manter 30%/70% como estimativa histórica, não medida auditada.
## Registro de bloqueios
- B01: integração PR29 encerrada (merge 7c5e743; CI 46238574544). Não repetir.
- B02: homologação motor pendente; CLI/Rojo não comprovam física, toque ou multiplayer. Próxima alternativa: preparar roteiro de aceitação de dois clientes e investigar execução autorizada no Studio.
- B03: métrica comercial sem denominador completo; matriz inicial criada; próxima etapa detalhar entregas e critérios por área antes de recalcular.
