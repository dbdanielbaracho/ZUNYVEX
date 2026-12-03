# ZUNYVEX — Documento Mestre v3.5 (incremento)
23/11/2026. Preserva a cadeia histórica v3.4 e anteriores, incluída no pacote. Universo 10778594708; Place 112566849572143; experiência privada. Prioridade: Criar, Explorar, Jogar, Competir e Compartilhar, sem simulador de trabalho.

## Entrega v2.3 — ciclo de corrida
- Impede reiniciar uma corrida ativa por contato repetido com a largada; permite nova tentativa após conclusão ou expiração.
- Limpa estado ao expirar e ao remover o personagem, evitando continuar uma corrida após renascimento.
- Amplia especificação Luau com casos de reinício e isolamento entre jogadores. Especificação não executada.
- Nove scripts Python de verificação estrutural executados com sucesso (13 mensagens PASS/checks). Evidência: tests/validation_v2_3.txt.
- Commit local de código: 025292d4adaa71501f270ea96862340fe3fdee2c. Histórico Git local reconstruído a partir do ZIP v2.2; não é histórico remoto. Bundle incluído separadamente.
- Busca GitHub por ZUNYVEX na conta dbdanielbaracho retornou lista vazia. Não há ação de criação de repositório na integração GitHub disponível. Luau e Rojo não encontrados no PATH; sem build ou teste Roblox comprovado.
- DataStore permanece desativado. Próximos passos: validação real de corrida multiplayer, exploração e aventuras em paralelo. Não publicar sem acesso autorizado.

## Atualização de governança — 23/11/2026
Repositório dbdanielbaracho/ZUNYVEX criado pelo titular e visível na integração. Este arquivo será o ponto de entrada oficial do Documento Mestre; importar a cadeia histórica integral e o código existente antes de declarar a migração concluída. Atualizar após avanços verificáveis, preservando histórico e evidências.

## v3.6 — migração parcial (23/11/2026)
Repositório remoto confirmado. Importados default.project.json (60bfeafa), GameConfig.luau (4e1ea160), CheckpointRace.luau (e8e8c010) e CheckpointRace.spec.luau (24c43345). Pacote v2.3 recuperado e nove scripts Python reexecutados com 13 verificações estruturais aprovadas. Migração de scripts de produção: 2 de 11; demais scripts, documentação histórica e CI ainda pendentes. Não há build Roblox nem execução Luau comprovados. Não publicar a árvore parcial. Próximo passo: importar os nove scripts restantes e testes, configurar CI sem publicação automática, verificar build e só então avançar exploração e aventuras.

## v3.7 — migração de persistência (23/11/2026)
Migrados os módulos BuildPersistence (6ad5c668) e BuildStore (44067b2c), preservando a lógica do pacote v2.3. DataStore continua inativo. Quatro dos onze scripts de produção registrados remotamente segundo inventário da migração. Não houve compilação nem execução de testes nesta rodada. Próximo passo: importar sete scripts restantes, histórico e CI sem publicação automática.

## v3.8 — migração do circuito (23/11/2026)
Importado RaceCourse.server.luau do pacote v2.3, commit 38dc20caaa01f883eca44791f3bb8208ba15276f. Leitura remota confirmou quatro verificações textuais: Place ID, cinco checkpoints, pontes e preservação de circuito existente. Cinco dos onze scripts de produção migrados segundo inventário acumulado. Não equivale a compilação ou teste de jogabilidade. Próximo passo: migrar seis scripts restantes e histórico, configurar CI sem publicação. DataStore e publicação continuam desativados.

## v3.9 — interface da corrida (23/11/2026)
Importado RaceFeedback.client.luau do pacote v2.3, commit 3e63f97e31e60555e69e9ca53b3ea8a339f8c4c6. Leitura remota confirmou igualdade integral com o conteúdo enviado. Interface apresenta largada, progresso, chegada, tempo esgotado e animação de vitória com 12 estrelas. Seis dos onze scripts de produção migrados segundo inventário acumulado; cinco caminhos restantes retornaram 404 antes da migração. Controlador servidor ainda pendente, portanto interface não operacional isoladamente. Sem compilação, build ou teste de jogabilidade nesta rodada. Próximo passo: importar controlador e scripts de construção/HUD, histórico e CI sem publicação. DataStore permanece desativado.

## v3.10 — controlador servidor (24/11/2026)
Integrado RaceCheckpointController.server.luau, commit 973b0b975a288b2640287774d3a9095612ab6de5. Base v2.3 adaptada: valida classe do RemoteEvent, mantém progresso no servidor, debounce por jogador/portal, limite de velocidade plausível e limpeza de referências a portais removidos e de último portal ao finalizar. Leitura remota confirmou igualdade integral com o conteúdo enviado. Inventário acumulado: 7/11 scripts de produção; faltam HUD, Building cliente, Building servidor e Zunyvex servidor. Sem compilação ou teste real nesta rodada; não publicar. Próximo passo: concluir importação, histórico e CI sem publicação automática. DataStore permanece desativado.

## v3.11 — HUD principal (24/11/2026)
Importado HUD.client.luau do pacote v2.3, commit 62ef26153ae835db5a2f01dd668dd139a514f4b3. Leitura remota confirmou igualdade integral com conteúdo enviado. HUD apresenta estrelas, cristais, dicas e notificações temporárias. Inventário acumulado: 8/11 scripts de produção; faltam Building cliente, Building servidor e Zunyvex servidor. Dependência dos eventos Notice e StatsUpdate no servidor ainda não validada em execução. Sem compilação, build ou teste real nesta rodada. Próximo passo: concluir importação, histórico e CI sem publicação automática. DataStore permanece desativado.

## v3.12 — CI de build (24/11/2026)
Criado workflow .github/workflows/validate.yml no commit 124e6901c9f8e5346a809493cb28d1b2df449b61, com Rojo 7.4.4 via Cargo, geração de RBXLX, verificação de arquivo não vazio e armazenamento de artefato. Sem publicação automática, permissões somente leitura. Leitura remota do workflow confirmada. Execução do CI e compilação Luau ainda não comprovadas; build Rojo não equivale a teste Luau ou jogabilidade. Inventário histórico 8/11 scripts; recuperação dos três restantes pendente. DataStore permanece desativado. Próximo passo: verificar resultado do CI, corrigir falhas e recuperar ou reconstruir módulos faltantes com testes.

## v3.13 — proteção de integridade do build (24/11/2026)
Consulta de workflow do commit 124e6901 retornou lista vazia (integração filtra eventos de PR); consulta de status combinado de 54df7d94 também vazia. Não comprova ausência de execução push nem sucesso. Confirmados 404 nos três entrypoints de produção faltantes: Building cliente, Building servidor e Zunyvex servidor. Workflow atualizado para rejeitar arquivos ausentes ou vazios antes de gerar artefato, commit d7803a1b55d643e4db3eac07aefa90f3ffc0d983. Leitura remota comparada integralmente: igual. Inventário histórico permanece 8/11. Sem execução CI ou jogabilidade comprovada. Próximo passo: recuperar/reconstruir entrypoints e verificar contratos dos módulos existentes; manter publicação e DataStore desativados.

## v3.14 — reconstrução do servidor de construção (24/11/2026)
Confirmado 404 do entrypoint Building.server.luau; reconstruído a partir dos contratos GameConfig e BuildPersistence, commit 5f1059f1a919f30a3edb47a5f14be5b1b4b45dcf. Leitura remota confirmou igualdade integral. Contrato: ZunyvexRemotes/BuildRequest(action, Vector3, color), BuildResult(action, count, max). Servidor valida grade, limites, distância, frequência, ocupação, limite por jogador e propriedade para remoção; peças compartilhadas na sessão, removidas ao sair. Sem DataStore. Inventário 9/11 (8 importados, 1 reconstruído). Faltam cliente de construção e servidor central; validar interação com geometria e dispositivos móveis, testar entradas inválidas, isolamento multiplayer e compilação. Não houve execução Luau ou build comprovado; não publicar.

## v3.15 — reconstrução do cliente de construção (24/11/2026)
Confirmado 404 antes da criação de Building.client.luau. Reconstruído cliente com painel opcional, quatro cores, ações explícitas Colocar/Remover via Activated (toque e mouse), atalhos E/Q, mira pelo centro da câmera, raycast excluindo personagem, encaixe na grade, filtro de propriedade local e contador atualizado por BuildResult. Contrato BuildRequest preservado; servidor continua autoritativo. Commit c4023d86a88782e83a13baf11d7648c916b82c18; leitura remota igual ao conteúdo enviado. Inventário 10/11 (8 importados, 2 reconstruídos). Falta Zunyvex.server.luau. Testar mira, encaixe em superfícies, layout móvel, respostas de rejeição e isolamento multiplayer; sem compilação ou teste real comprovado. DataStore e publicação continuam desativados. Próximo passo: reconstruir servidor central e validar CI.

## v3.16 — reconstrução do servidor central (24/11/2026)
Criado Zunyvex.server.luau, commit 10ffce3b5cbb2c37b46c7ec4b120e0c41d6a2500; leitura remota igual ao código enviado. Inventário histórico 11/11 (8 importados, 3 reconstruídos). Implementados eventos Notice/StatsUpdate, pontuação de sessão, 18 cristais com respawn, portal e sete checkpoints sequenciais, geometria inicial e retorno ao início. Sem DataStore ou publicação. Preserva mundo nomeado existente; integração com mundo autoral, geometria, segurança de recompensas, compilação e jogabilidade ainda exigem validação. Próximo passo: executar CI, testes Luau e revisar integração multiplayer; não publicar sem validação.

## v3.17 — validação por pull request (24/11/2026)
Aberto PR #1 (validation/ci-v316), commit 11d6dca66c6f7c6e0ddcd30de8a01172db231bc0: exige ativação do portal para recompensas do Desafio das Nuvens e limpa estado ao morrer ou concluir. Leitura remota idêntica; alteração ainda não integrada à main. PR permite consultar CI por evento pull_request, contornando limitação de observabilidade dos eventos push. Compilação, build e jogabilidade ainda não comprovados. Próximo passo: consultar jobs do PR, corrigir falhas e integrar após validação. DataStore e publicação desativados.

## v3.18 — primeiro build Rojo confirmado (24/11/2026)
CI do PR #1, execução 45405338126, job 138484384017: sucesso em todas as etapas, incluindo integridade dos entrypoints, instalação Rojo, build RBXLX e upload. Artefato ZUNYVEX-private-build ID 14924799444, ZIP 9422 bytes, digest sha256:d795711526002c11f5652eea1e902ebbf32ea82e63519d3424d5ceb250a20676. PR integrado à main, merge d8b2546b3bdd886b41fd13c46efba48da80409e0. Build de empacotamento comprovado; não equivale a compilação Luau nem execução Roblox. Próximo passo: adicionar verificação sintática Luau e testes executáveis, depois validar multiplayer. DataStore e publicação permanecem desativados.

## v3.19 — gate de compilação Luau (24/11/2026)
Workflow atualizado em branch validation/luau-compile-v319, commit 5eff5b8f88927ab017126d71cc664b43951b22f2. Compilador oficial Luau tag 0.656 construído via CMake no CI; etapa compila arquivos .luau de src e tests antes do Rojo e falha se houver erro. Execução ainda pendente de comprovação; não equivale a testes funcionais. DataStore e publicação permanecem desativados. Próximo passo: validar CI, corrigir erros e executar testes funcionais de módulos puros.

## v3.20 — correção de compatibilidade do compilador (24/11/2026)
CI do PR #2, execução 45439297516, job 138605618657: entrypoints aprovados; configuração CMake falhou antes de compilar Luau, devido à remoção de compatibilidade com versões anteriores a 3.5 no runner Ubuntu 26.04. Corrigido workflow no commit e5adf1060d2c1e5c78d508ed94d00f4f434302d1: runner ubuntu-24.04, CMAKE_POLICY_VERSION_MINIMUM=3.5 e verificação do SHA da fonte Luau 0.656 (c759cd5581f570980cf05186b0db58e65371c9fb). Gate de compilação preservado; novo CI pendente. Não houve teste de jogabilidade nem publicação. Próximo passo: validar novo CI, corrigir falhas remanescentes e executar testes de módulos puros. DataStore e publicação desativados.

## v3.21 — compilação aprovada e integrada (24/11/2026)
CI do PR #2, execução 45450614484, confirmado como completed/success para o head 5eba0fd5bc7884d8306882d483226d703b7a7de5. PR #2 integrado à main com merge 1bba4d1c077a7d71fd3dbfa0189f133ef24d9da4. Gate Luau preservado. Próxima prioridade: executar testes de módulos puros no CI, além da compilação, e validar jogabilidade e multiplayer em ambiente Roblox autorizado. Não houve publicação nem ativação do DataStore.

## v3.22 — gate funcional da corrida (24/11/2026)
Em branch validation/race-functional-v322, especificação CheckpointRace adaptada ao CLI Luau e ampliada com isolamento, tempo inválido, jogador inexistente, entrada inválida e limite temporal exato (0777a8c6c02bbd501a52711f6537aa5535a018cd). Workflow constrói também Luau.Repl.CLI e exige execução das assertions antes do Rojo (ce61adcb8081f7f2df4375bb050f9db5cf58fc2e). Alterações registradas, execução ainda pendente; não equivale a teste multiplayer Roblox. DataStore e publicação permanecem desativados. Próximo passo: verificar CI, corrigir falhas e ampliar testes de construção.

## v3.23 — testes funcionais da corrida aprovados (24/11/2026)
CI do PR #3, head e7351f59ceb93ce0abe9a1a1802616e56b5fba63, execução 45493001833, job 138795990621: compilação Luau e execução CLI de tests/CheckpointRace.spec.luau aprovadas (log: CheckpointRace spec passed). Rojo 7.4.4 gerou RBXLX e upload do artefato 14968091174 (9422 bytes) confirmado. PR #3 integrado à main: 3d0fac0a0452df648522b0fdac4786455d1e24c6. Testes de módulo puro não comprovam jogabilidade nem multiplayer real. Próximo passo: testes de construção livre e validação de integração Roblox. Sem publicação ou ativação de DataStore nesta rodada.

## v3.24 — testes do codec de construção (24/11/2026)
Adicionada especificação CLI do módulo de produção BuildPersistence (1c82a86d870d3ca4992a796eb9557f6bb28aae2c), cobrindo round-trip, grade, limites, cores, duplicatas, NaN/infinito, capacidade 80/81 e payloads inválidos. Gate obrigatório no CI (5f221264e58c3a86c4d397c1de5c2c1872197351). Execução pendente; não comprova propriedade, colisões ou multiplayer Roblox. Próximo passo: validar CI e extrair regras de propriedade/ocupação para testes funcionais do servidor. DataStore e publicação desativados.


## v3.25 — validação do codec integrada (24/11/2026)
PR #4 integrado à main, merge ae2e9b6d8eafe9abc5224aa2a19e4cf5c866797d. CI 45519528604, job 138887570642, confirmou sucesso nas etapas de compilação Luau, testes da corrida, testes do codec de construção, build Rojo e upload. Próxima entrega: extrair regras de propriedade e ocupação do servidor de construção e testar isolamento, remoção e limites. Sem homologação Roblox, publicação ou ativação de DataStore nesta rodada. Estimativa comercial anterior de 30% permanece não auditada.

## v3.26 — propriedade e ocupação (25/11/2026)
Branch validation/build-ownership-v326: módulo BuildLedger (ef7ee913), testes de isolamento, capacidade, remoção e limpeza (af66fc49), integração ao servidor de produção (abeaf4a6). Gate funcional acrescentado ao CI. Commits remotos confirmados; execução CI e integração à main pendentes. Colisões físicas e multiplayer real ainda exigem homologação Roblox. Sem publicação ou ativação do DataStore. Próximo passo: verificar CI, corrigir falhas e integrar; avançar exploração e minijogos.

## v3.27 — propriedade e ocupação validadas (25/11/2026)
CI do PR #5, head fae2f0223d210024618e6f1d4ab69abaac61a031, execução 45578355179: 14 etapas aprovadas, incluindo compilação Luau, testes de corrida, codec e propriedade de construção, build Rojo e upload. PR #5 integrado à main, merge 41b442466e1f4dc420698630f4f391a443343cde. Testes de módulo puro não comprovam colisões físicas ou multiplayer real. Próxima frente: exploração e aventuras, com testes funcionais independentes. Sem publicação ou ativação do DataStore nesta rodada. Estimativa comercial de 30% permanece não auditada.

## v3.28 — regras do Desafio das Nuvens (25/11/2026)
Branch feature/cloud-challenge-v328: módulo CloudChallenge (7bf7ad0c), integrado ao servidor (fbd635da), testes CLI de sequência, repetição, conclusão, reset e isolamento (49e8a15c). Gate CI acrescentado. Commits confirmados; execução CI e integração à main pendentes. Não constitui nova aventura nem homologação Roblox. Próximo passo: validar CI e ampliar conteúdo explorável. Sem publicação ou DataStore.

## v3.29 — Desafio das Nuvens validado (25/11/2026)
PR #6 integrado à main, merge 9e791a26b31b989b6fd26da2e6cf40491e2e1176. CI 45615025103, job 139208081109: 15 etapas com sucesso, inclusive compilação, quatro suítes funcionais, build Rojo e upload. Bloqueio de integração resolvido. A homologação no motor Roblox permanece pendente; testes CLI não substituem testes cliente-servidor. Próxima entrega: conteúdo explorável novo e preparação de testes Studio. Não houve publicação ou alteração de DataStore. Estimativa comercial anterior de 30% não auditada.

## v3.30 — Ilha do Pôr do Sol (25/11/2026)
Branch feature/discovery-island-v330: nova ilha, ponte e monumento com 25 estrelas (2be5f51). Módulo DiscoveryLedger (4086ed93) e testes CLI (44d6d202) isolam descobertas por UserId e impedem recompensa repetida mesmo após reconexão ao mesmo servidor. Estado em memória, sem DataStore. CI ampliado; execução e integração pendentes. Geometria e jogabilidade real ainda não homologadas. Sem publicação.

## v3.31 — Ilha do Pôr do Sol integrada (25/11/2026)
PR #7 integrado à main, merge d12d3396bb41d30fc1e9d50101c91bcf0a15acc7. CI 45667361706, job 139393024246: 16 etapas aprovadas, incluindo compilação Luau, cinco suítes funcionais, build Rojo e upload. Recompensas e isolamento por usuário validados em CLI; geometria, acessibilidade física e multiplayer real ainda não homologados. Sem publicação ou DataStore. Próxima entrega: ampliar minijogos e preparar homologação Studio. Estimativa comercial anterior de 30% não auditada.

## v3.32 — Trilha das Cores (25/11/2026)
Branch feature/color-trail-v332: novo minijogo de quatro portais numerados, 30 segundos, recompensa de 15 estrelas, isolamento de tentativas e limpeza ao morrer/sair. Módulo 203fe31b, integração 3d76155e, testes CLI 6fb32ba2. CI ampliado; execução e integração pendentes. Não comprova física ou multiplayer real. Sem publicação ou DataStore.

## v3.33 — Trilha das Cores integrada (25/11/2026)
PR #8 integrado à main, merge c50e069500cdc165a4f34757c839f9ebeafe3756. CI 45687584675, job 139464157133: 17 etapas aprovadas, incluindo compilação Luau, seis suítes funcionais, build Rojo e upload. Sequência, prazo, isolamento e conclusão única por tentativa validados em CLI. Homologação física e multiplayer real pendentes. Próxima frente: competição por melhores tempos e preparação de testes Studio. Sem publicação ou ativação de DataStore. Estimativa comercial anterior de 30% não auditada.

## v3.34 — competição por melhores tempos (25/11/2026)
Branch feature/color-ranking-v334: ranking de sessão da Trilha das Cores, top 5 em painel físico, recorde pessoal calculado no servidor, desempate determinístico por UserId e precisão de milissegundos. Módulo 50f224cf e testes 751ada58; integração e gate CI registrados. Compilação, testes e integração à main ainda pendentes. Não é ranking global persistente; sem DataStore ou publicação. Próximo passo: validar CI e homologar painel e competição em Roblox.

## v3.35 — ranking competitivo integrado (25/11/2026)
PR #9 integrado à main, merge a1263b795fe8973c92d44e0b34d6a522cc1195b2. CI 45705311505, job 139525650674: 18 etapas aprovadas, incluindo compilação Luau, sete suítes funcionais, build Rojo e upload. Ranking de sessão validado em CLI; painel físico, integridade da movimentação e competição multiplayer ainda exigem homologação no motor Roblox. Sem publicação ou ativação de DataStore. Próxima frente: compartilhamento seguro de criações e preparação de testes Studio. Estimativa comercial anterior de 30% não auditada.

## v3.36 — compartilhamento seguro integrado (26/11/2026)
PR #10 integrado à main, merge 47edd05efe17a469af15161a1be202b13a0722b6. Head validado 11b9864f79b5020bd4c27f291bf106466ad62b68; CI 45777189405: 18 etapas aprovadas, incluindo compilação Luau, sete suítes funcionais (incluindo autorização, revogação, propriedade e limpeza de colaboração), build Rojo, verificação e upload do artefato. Quatro arquivos alterados, 116 adições e 6 remoções. Proprietário concede/revoga permissão de remoção de peças na sessão; servidor mantém propriedade e contagem originais. Interface de seleção de jogadores integrada. Não implica construção conjunta sob propriedade compartilhada nem persistência. Homologação real cliente-servidor, interface móvel, latência e física pendentes. Sem publicação ou ativação de DataStore. Próxima frente: roteiro de homologação multiplayer e ampliação de aventuras/minijogos. Estimativa comercial anterior de 30% permanece não auditada.

## v3.37 — Expedição das Relíquias integrada (26/11/2026)
PR #11 integrado à main, merge 309326bf8bf388b7a35e737210a5f6edf6342f43. Head validado e20db08c1be0ed907d53fa179893bd005509a970; CI 45803106637, job 139851167457: 19 etapas aprovadas, incluindo compilação Luau, oito suítes funcionais, build Rojo, verificação e upload. Cinco relíquias em ordem livre, progresso individual por UserId na sessão e recompensa única de 40 estrelas; testes CLI de IDs inválidos, duplicidade, isolamento e conclusão. Quatro arquivos, 56 adições. Física, acessibilidade das relíquias e multiplayer real ainda não homologados. Sem publicação ou DataStore. Próximo passo: roteiro de homologação e novos minijogos; revisar limites de estado por sessão e segurança de contato no motor. Estimativa comercial histórica de 30% não auditada.

## v3.38 — matriz de homologação Roblox (26/11/2026)
Criado docs/HOMOLOGACAO_ROBLOX.md, commit 3f3f701326bd2bbc9ceed81a8f1d9c5ab5bd8ed1, leitura remota idêntica. Define 16 casos de aceitação multiplayer, segurança, física, recompensas, latência e interface móvel, com evidências e critérios de saída. 0/16 executados; entrega documental, sem alteração Luau, build novo ou publicação. DataStore permanece desativado. Próximo passo: automatizar verificações de integração viáveis e ampliar conteúdo jogável; executar matriz em Studio autorizado quando disponível. Estimativa comercial de 30% permanece não auditada.


## v3.39 — proteção de contato (26/11/2026; proposta em branch)
ContactGuard (4e8a448e), nove assertions (26771be7), integração em sete pontos de contato do servidor (3699e20b), gate CI (0d9f2afc). Rejeita distâncias inválidas e contatos fora de raio conservador observado pelo servidor. Não impede teleporte fraudulento por si só; tolerância e física exigem homologação. Compilação, testes, build e merge ainda pendentes. Sem publicação ou DataStore. Próximo passo: validar CI e testar contatos reais.

## v3.40 — proteção de contato integrada (26/11/2026)
PR #12 integrado à main, merge f6137e0937a257e1fe25902e83b8551e8e2cc46f. Head validado 301bc319d3629c99f21f5199ec7d38772f0b04b0; CI 45831771589, job 139950089097: 20 etapas aprovadas, incluindo compilação Luau, nove suítes funcionais, build Rojo e upload. Artefato 15122344211 (13216 bytes). Sete pontos de contato protegidos, nove assertions de ContactGuard aprovadas. Não comprova física ou proteção contra teleporte no motor. Matriz de homologação real permanece pendente; sem publicação ou DataStore. Próximo passo: ampliar conteúdo jogável e revisar limites de estado por sessão. Estimativa comercial histórica de 30% não auditada.

## v3.41 — Desafio da Memória (26/11/2026; proposta em branch)
Novo minijogo de sequência aleatória de quatro números, três segundos de memorização, 25 segundos de resposta e 20 estrelas por conclusão. Módulo 3f5db72d, testes 0883d864, integração 5a9ac82f e gate CI b619a816. Estado por jogador, limpeza ao morrer/sair e proteção ContactGuard. Compilação, testes, build e merge pendentes; validar legibilidade do aviso, contatos repetidos e jogabilidade real. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.


## v3.42 — Desafio da Memória integrado (26/11/2026)
PR #13 integrado à main, merge f6463caf7212b399680cf9aabc868e1e1f9cc082. Head validado 7ead972b93ec7da34c429effc0794d7edca6c65e; CI 45851597915, job 140019087691: 21 etapas aprovadas, incluindo compilação Luau, dez suítes funcionais, build Rojo e upload. Artefato 15133623075 (13947 bytes). Homologação física, multiplayer e mobile pendentes; revisar contatos repetidos e legibilidade do aviso no motor. Sem publicação ou DataStore. Próximo passo: ampliar construção livre e revisar limites de estado por sessão. Estimativa comercial histórica de 30% não auditada.


## v3.43 — pintura de blocos (26/11/2026; proposta em branch)
Interface e servidor de pintura registrados anteriormente (2eeeaf5b, 7d13a13f). Política exclusiva do proprietário extraída para BuildLedger (7ad2ba11), usada no servidor (53ce44cb) e coberta por assertions de autorização, colaboração, capacidade e troca de proprietário (46a13bfe). Testes escritos, execução CI e merge pendentes; validação de cores continua no codec. Sem homologação Roblox, publicação ou DataStore. Próximo passo: validar CI e integrar após sucesso.


## v3.44 — pintura de blocos integrada (26/11/2026)
PR #14 integrado à main, merge 1c2184af63906d92532e33d90dc573a6d619bbe3. Head validado 17ee9e1934bcece6e3d2b6dac5b83f3c7ae3055c; CI 45898956091, job 140179737174: 21 etapas aprovadas, incluindo compilação Luau, dez suítes funcionais (regressões de autorização de pintura na suíte BuildLedger), build Rojo e upload. Artefato 15155415265 (14020 bytes). Homologação física, multiplayer e mobile pendentes; testes CLI não comprovam interação real. Sem publicação ou ativação do DataStore. Próxima frente: ampliar construção livre e minijogos cooperativos, revisar limites de estado por sessão. Estimativa comercial histórica de 30% não auditada.


## v3.45 — conta-gotas de construção (26/11/2026; proposta em branch)
Botão Copiar cor permite selecionar a cor de um bloco existente pela mira, sem modificar o bloco ou enviar pedido ao servidor. Interface por Activated para mouse e toque. Commit 4d0d233be0fc28b4d23320041ee036e48d50dbd7. Compilação, CI, merge e homologação real pendentes. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.


## v3.46 — conta-gotas integrado (26/11/2026)
PR #15 integrado à main, merge 1f8c1d88602fc22df2beec4a877679adc775e2b8. Head validado b38672de1cf1b4ec6ae767e546b8ba2b91348b6f; CI 45912027281, job 140222406098: 21 etapas aprovadas, incluindo compilação Luau, dez suítes funcionais de regressão, build Rojo e upload. Artefato 15160916894 (14175 bytes). Não há teste funcional específico do conta-gotas nem homologação real de mouse/toque; adicionar cobertura e validar layout. Sem publicação ou ativação de DataStore nesta rodada. Próxima frente: testes de paleta compartilhada e novos minijogos cooperativos. Estimativa comercial histórica de 30% não auditada.

## v3.47 — paleta compartilhada e testes (27/11/2026; proposta em branch)
Módulo BuildPalette centraliza cores e reconhecimento do conta-gotas; cliente e servidor integrados. Testes CLI de quatro cores, tolerância, imutabilidade e entradas inválidas (6a17c2a7); gate obrigatório no CI (1d6850f2). Execução dos testes, build, merge e homologação real pendentes. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada. Próximo passo: validar CI e integrar após sucesso.

## v3.48 — paleta compartilhada integrada (27/11/2026)
PR #16 integrado à main no merge 7eecdfe6d372b6acd64c9a6a4faa145163671a2a. Head validado 2fc071554a7406e3d457dba0896726db107aa1f0; CI 45946439229, job 140332102522: 22 etapas aprovadas, incluindo compilação Luau, 11 suítes funcionais CLI (incluindo BuildPalette), build Rojo e upload. Artefato 15174009623 (14335 bytes). Homologação real de mouse/toque, multiplayer e mobile permanece pendente; testes CLI não substituem execução no motor Roblox. Sem publicação ou ativação de DataStore nesta rodada. Próxima frente: minijogos cooperativos e aventuras, preservando construção livre. Estimativa comercial histórica de 30% não auditada.

## v3.49 — integração dos Portais cooperativos (27/11/2026)
Módulo CoopPortals e testes CLI registrados na branch feature/coop-portals-v349. Integração ao cenário gerado, duas plataformas distintas, janela de oito segundos, avisos e efeitos de cor, recompensa de 20 estrelas por participante, cooldown de 30 segundos e limpeza ao morrer/sair: commit 52dbafc4ce46e883f38d347f5e3950d698b122ab, leitura remota idêntica. Arena compartilhada por servidor; não há grupos privados. CI e homologação Roblox pendentes. Sem publicação ou DataStore. Próximo passo: validar PR, corrigir falhas e integrar após aprovação.

## v3.50 — Portais cooperativos validados e integrados (27/11/2026)
PR #17 integrado à main no merge 3bcd5c8e306d0b1e3112e67780c1bf055f690438. Head validado 997600b5664a40cc697d50d5f3cd6fed84a4c05c; CI 45999645207, job 140507711723: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI (CoopPortals incluída), build Rojo e upload. Artefato 15198010909 (15205 bytes), digest sha256:be6ec91c8056c51ca241814281a456b238ccbaa414eb6cfc8b505fc11b618a0e. Homologação real pendente: dois jogadores, toque mobile, recompensa e cooldown no motor Roblox. Sem publicação ou DataStore. Próxima frente: melhorar feedback cooperativo e expandir aventuras. Estimativa comercial histórica de 30% permanece não auditada.


## v3.51 — feedback cooperativo (27/11/2026; proposta em branch)
Commit 8fc8054657a01b823b0c19c3de4a32e041f14710, leitura remota idêntica. Placas dos portais mostram pedido de ajuda, contagem regressiva e vitória; token de geração cancela atualizações antigas. CI, merge e homologação visual/multiplayer pendentes. Sem publicação ou DataStore. Próximo passo: validar CI e ampliar aventuras. Estimativa comercial histórica de 30% não auditada.


## v3.52 — feedback cooperativo integrado (27/11/2026)
PR #18 integrado à main no merge 59e2f0094b6bd00ab278daec42f65a9c3f0aedf1. Head validado 5cff7b17175b5e8d489b6abd1c8c53620daeffa7; CI 46018026559, job 140570087541: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI de regressão, build Rojo e upload. Artefato 15206756860 (15409 bytes), digest sha256:958f950d4cb3acc54e8926b1fc0d2733a392208a8357134ac2c6d87338753cea. Não há teste específico de renderização ou temporização das placas no motor; homologação visual, multiplayer e mobile pendente. Sem publicação ou ativação do DataStore nesta rodada. Próxima frente: expandir aventuras e cobertura de testes do feedback. Estimativa comercial histórica de 30% não auditada.


## v3.53 — Ilha da Lua (27/11/2026; proposta em branch)
Nova região acessível por ponte, cinco rochas decorativas e cristal de descoberta com recompensa de 25 estrelas, usando DiscoveryLedger e proteção de contato existente (ca9e09d2605293421770e8eb14950b0710267072). Seis assertions adicionais cobrem descoberta lunar, duplicidade, isolamento entre jogadores e sessão nova (5a9e01361bf68e3d0c40a17d5b606f129fd9c354); leitura remota conferida. CI, build, merge e homologação física pendentes. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.


## v3.54 — Ilha da Lua integrada (27/11/2026)
PR #19 integrado à main no merge eb94c58f7cebecc2f619e711500c30ee7e077ae8. Head validado 5bd936024a6ccc0995ca017193794f2d2e818324; CI 46043550819, job 140657041985: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI (seis novas assertions de descoberta), build Rojo e upload. Artefato 15220818451 (15664 bytes), digest sha256:2398f17f6a38a529a36a54484ccd2e3ea3cfbaa2eee002633128d29717e56d20. Homologação física da ponte, contatos, recompensas e multiplayer permanece pendente. Sem publicação ou DataStore. Próxima frente: ampliar aventuras e cobertura de integração. Estimativa comercial histórica de 30% não auditada.


## v3.55 — Observatório Lunar (27/11/2026; proposta em branch)
Aventura opcional com cinco plataformas ascendentes e estrela de descoberta de 30 estrelas, controlada pelo servidor (2f982eb16cc10e6e498ad8213842969553103953). Oito assertions adicionais em DiscoveryLedger cobrem independência da descoberta lunar, duplicidade, isolamento e sessão nova (cfcea16b86e0249c0dc98420f821bf7439308c7a; leitura remota idêntica). CI, build, merge e homologação física pendentes. Sem publicação ou DataStore nesta rodada. Estimativa comercial histórica de 30% não auditada. Próximo passo: validar CI e testar saltos e recompensas no motor Roblox.

## v3.56 — Observatório Lunar integrado (27/11/2026)
PR #20 integrado à main no merge f451d32b409f304b4fd7aadf50963cd7c092eaa8. Head validado 54538c33b9f63061a178ef40c91120d39e136525; CI 46078177655, job 140770726669: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI (DiscoveryLedger ampliado), build Rojo e upload. Artefato 15235583694 (15908 bytes), digest sha256:1dbe512f198082167e15d12abc6cabee702c2abf02b856d5dccd7222496ad37a. Homologação física dos saltos, recompensa e multiplayer pendente; sem publicação ou ativação de DataStore nesta execução. Próxima frente: ampliar construção livre e cobertura de integração, em paralelo à homologação. Estimativa comercial histórica de 30% não auditada.


## v3.57 — retorno opcional do Observatório Lunar (27/11/2026; proposta em branch)
Adicionado ProximityPrompt para retorno voluntário à Ilha da Lua, com interação por teclado/toque, validação de personagem vivo e distância no servidor (890f7ce803e0e20fbe6508e12a4409e688025e44; leitura remota idêntica). Sem recompensa adicional. Validar compilação e regressão no CI; homologar acionamento mobile, rejeição remota e destino livre no motor Roblox. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.

## v3.58 — retorno lunar integrado (27/11/2026)
PR #21 integrado à main no merge dd439e3da5f5ac7cf050145cb118562a7857d6fd. Head validado 998be08403d3ea4781a092c3febdb9329fc76565; CI 46088471991, job 140803521491: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI de regressão, build Rojo e upload. Artefato 15240317294 (16158 bytes), digest sha256:b6dbb8f8ad1e09c07e0213f94ce5ec058dd0baf08d66f7070275350ad5470c73. Não há teste específico do ProximityPrompt no motor; homologar toque, teclado, distância e destino. Sem publicação ou ativação de DataStore nesta execução. Próxima frente: construção livre e testes de integração. Estimativa comercial histórica de 30% não auditada.


## v3.59 — mira de construção (28/11/2026; proposta em branch)
Mira central visível somente no modo Criar, alinhada ao raio de seleção da câmera, com contraste e sem capturar interação. Commit bc0fbf3568ce46cedbf04ae802de9388799b48c4, leitura remota idêntica. Validar compilação e regressão no CI; homologar alinhamento, áreas seguras e layout em celular e desktop no motor Roblox. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.

## v3.60 — mira de construção integrada (28/11/2026)
PR #22 integrado à main no merge 6fadaf33dbe402cae3a91600d84bb63168286a20. Head validado e3a760e2f3ee363bbfed80d5c0e6cd4e0a193805; CI 46104024266, job 140852619310: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI de regressão, build Rojo e upload. Artefato 15246648473 (16375 bytes), digest sha256:ab653f50725eb70b15af2be83bb518c1d3644e1c875720711a4ed7897ebd7cb8. Sem teste visual específico da mira no motor; homologar alinhamento, áreas seguras e controles mobile/desktop. Sem publicação ou ativação de DataStore nesta execução. Próxima frente: separar a mira da interface de controles para preservar áreas seguras, se necessário, e ampliar ferramentas criativas. Estimativa comercial histórica de 30% não auditada.

## v3.61 — áreas seguras da construção (28/11/2026; proposta em branch)
Separados os ScreenGui da mira e dos controles: painel usa CoreUISafeInsets; mira usa viewport integral sem recorte de área segura, mantendo o raio central existente. Commit ebae1d4c0e0777bd6707078a15c65668205da183; leitura remota idêntica. CI, merge e homologação visual pendentes. Validar orientação retrato/paisagem, recortes de tela, barra superior, alinhamento da mira e toque; sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.


## v3.62 — áreas seguras integradas (28/11/2026)
PR #23 integrado à main no merge 58cb3209f9e614ad7a455c4188be4ecb385a0d57. Head validado 89612790d53ed7d4ca3e67a875b19d0b258839a5; CI 46117673272, job 140895026772: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI de regressão, build Rojo e upload. Artefato 15252263795 (16445 bytes), digest sha256:a632aa43e33272eb481ccc632e3e790c1dd683373970714c4cd8291eee09314d. Sem teste visual específico no motor; homologar retrato/paisagem, recortes, alinhamento e toque. Sem publicação ou DataStore nesta execução. Próxima frente: ampliar ferramentas criativas e minijogos, em paralelo à homologação. Estimativa comercial histórica de 30% não auditada.

## v3.63 — destaque de alvo de construção (28/11/2026; proposta em branch)
Destaque local de bloco criativo sob a mira, contorno amarelo sem preenchimento, oclusão respeitada, atualização limitada a 10 Hz e limpeza ao sair do modo Criar. Raycast compartilhado entre prévia e ações; servidor continua autoritativo. Commit 49a98314380997f3e67ef8c3365c75bddf499e4b; leitura remota idêntica. CI, build, merge e homologação visual pendentes; verificar seleção, oclusão e desempenho mobile. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.

## v3.64 — destaque de alvo integrado (28/11/2026)
PR #24 integrado à main no merge 9980551850ded685bd738af1502e979c912fcdaf. Head validado c0c9bc479b90ea26305e6470eb0caab1dc957fdc; CI 46126454720, job 140922010372: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI de regressão, build Rojo e upload. Artefato 15255279445 (16689 bytes), digest sha256:c4b84f8b9f6df0501be145f990b88013e86b6a27e430d05f4a5f8c137fc704aa. Sem teste visual específico no motor; homologar seleção, oclusão e desempenho mobile. Sem publicação ou ativação de DataStore nesta execução. Próxima frente: ampliar ferramentas criativas e minijogos em paralelo à homologação. Estimativa comercial histórica de 30% não auditada.


## v3.65 — prévia de colocação (28/11/2026; proposta em branch)
Prévia local translúcida da posição de colocação, usando a mesma função de encaixe da ação real; sem colisão, toque ou participação no raycast. Oculta sem alvo ou fora do modo Criar. Não representa autorização do servidor. Commit 505f5eee921527670f4ba659bc05cc333f7c4315; leitura remota idêntica. CI, build, merge e homologação visual pendentes. Validar encaixe, oclusão, desempenho e rejeições do servidor. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.

## v3.66 — prévia de colocação integrada (28/11/2026)
PR #25 integrado à main no merge 9b475801928f47d3fcde44a665205166ce02cfd2. Head validado 19e4cbae194c280c09d8ed33668a779981be78f8; CI 46135694533, job 140950384000: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI de regressão, build Rojo e upload. Artefato 15259109434 (16867 bytes), digest sha256:b487f7001a9cf1ef7f3ad6f9feea0330f65f209241479b519932d30c05012cd9. Revisão do diff confirma prévia local sem colisão, toque ou raycast e encaixe compartilhado. Não houve teste específico da prévia no motor; homologar encaixe, oclusão, desempenho mobile e rejeições do servidor. Sem publicação ou ativação de DataStore. Próxima frente: ampliar minijogos e ferramentas criativas em paralelo à homologação. Estimativa comercial histórica de 30% não auditada.

## v3.67 — cor da prévia de construção (28/11/2026; proposta em branch)
Prévia local passa a usar a cor RGB da paleta selecionada, inclusive após copiar cor, com material SmoothPlastic translúcido para leitura visual consistente. Sem alteração de autorização ou física. Commit 53e3463087c1b99c0e68162c3c0032c1745aeab1; leitura remota idêntica. CI, merge e homologação visual pendentes; verificar quatro cores, cópia de cor e contraste. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.

## v3.68 — cor da prévia integrada (28/11/2026)
PR #26 integrado à main, merge 50fe458e9b4633efb7c199d0b246e76681789ce3. Head validado 8bdad8470484691296b7baa872af20a946109dfa; CI 46145577089, job 140980775579: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI, build Rojo e upload. Artefato 15263278359 (16886 bytes), digest sha256:339226ef6ad43c2da438354d4d3e8e3c8b0fb482a002b92dfaa20090b2397d2e. Diff revisado: material SmoothPlastic e cor RGB da paleta na prévia local. Homologação visual, mobile e multiplayer pendente; testes CLI não comprovam comportamento no motor. Sem publicação ou ativação de DataStore. Próxima frente: ampliar minijogos e aventuras, com testes específicos e revisão da métrica comercial histórica de 30% não auditada.

## v3.69 — Salto do Sol (28/11/2026; proposta em branch)
Nova aventura opcional na Ilha do Pôr do Sol: quatro plataformas ascendentes, plataforma final e estrela de descoberta de 30 estrelas por jogador, independente da descoberta original (0ca0d07505c063355966eb00b90730f475ac54f5). Seis assertions adicionais em DiscoveryLedger cobrem independência, duplicidade, isolamento e sessão nova (2504b96b5bb60a7921e61a959031483a6f68e47f). Leitura remota dos dois arquivos idêntica. CI, build, merge e homologação física pendentes; verificar saltos, contatos e recompensa no motor. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.

## v3.70 — Salto do Sol integrado (28/11/2026)
PR #27 integrado à main no merge 390f23ed68d5ce6480b8d15a8364d221f17d6e5c. Head validado 4fc06b2ef1902bb7c31d9a11c80c66aa08eda729; CI 46155373994, job 141010750757: 23 etapas aprovadas, incluindo compilação Luau, 12 suítes CLI (DiscoveryLedger com seis assertions adicionais), build Rojo e upload. Artefato 15266933586 (17086 bytes), digest sha256:59208b437591e2ac3086cb693bcfcfe4d8b732c9e2192281097933f43dff4f74. Diff revisado; recompensa de descoberta independente por jogador e sessão. Homologação física dos saltos, contatos e multiplayer ainda pendente; o código não exige passagem sequencial pelas plataformas, portanto não comprova conclusão de percurso. Sem publicação ou ativação de DataStore. Próxima frente: validar geometria e acessibilidade do percurso e ampliar minijogos; estimativa comercial histórica de 30% não auditada.

## v3.71 — checkpoints do Salto do Sol (28/11/2026; proposta em branch)
Commit 75d4610888a25d64c5d5646ab20aff4afc6f83c5: quatro checkpoints sequenciais, progresso por jogador e personagem, aviso de avanço, limpeza na remoção do personagem/jogador e recompensa condicionada à conclusão. Revisão remota confirmou 29 adições e 2 remoções no servidor, branch sem atraso em relação à main. CI e build pendentes; homologar ordem, repetição, morte, isolamento multiplayer e geometria no motor. Sem publicação ou DataStore. Estimativa comercial histórica de 30% não auditada.


## v3.72 — integração confirmada do Salto do Sol (29/11/2026)
PR #28 integrado à main em 28/11 às 23:37 BRT, merge 53ce444f3f91dfe79cfbb8e57827092bbed1cfe5. CI 46192534377: 23 etapas aprovadas, incluindo compilação, 12 suítes CLI existentes e build Rojo. Artefatos: [{"id":15281624925,"name":"ZUNYVEX-private-build","digest":"sha256:8b878b972b93fe90ae8b65f22b7e87b19a10f220b83e4f2d916329b36ba80285"}]. Bloqueio de integração encerrado; testes específicos da sequência e homologação física ainda pendentes. Próxima frente: extrair lógica sequencial testável e cobrir ordem, repetição, reset e isolamento. Sem publicação ou DataStore. Estimativa comercial histórica 30%, não auditada.


## v3.73 — cobertura específica do Salto do Sol (29/11/2026; proposta em branch)
SunsetLedger extraído (5127a5d039c467c7676c44d8e4a4ce3c06c4f4e6), 32 assertions escritas (38cbe33b51a782ccdbbb3834c010d7e5f78cfe15), servidor integrado (02f2c2cae1b85483bd8fa20a41dac2f49eb6e176), gate CI (e83563a4bc76a0c8e03dfa26fae668242fe17d89). Causa da lacuna: lógica embutida nos callbacks do motor. Cobertura de ordem, repetição, entradas inválidas, troca de personagem, reset, isolamento e consumo de conclusão. Execução CI, merge e homologação física pendentes; não repetir extração, verificar resultado do novo gate e corrigir eventual falha. Sem publicação ou DataStore. Estimativa comercial histórica 30%, não auditada.


## v3.74 — SunsetLedger validado e integrado (29/11/2026)
PR #29 integrado à main no merge 7c5e743d4cbdf8dbfec05da23e965fd54baa6e37; head validado f8c3738fbf9d2b3dc8255d7c473814c3c77dc7dd. CI 46238574544, job 141270015216: 24 etapas aprovadas, 13 suítes CLI incluindo SunsetLedger (32 assertions), compilação Luau, build Rojo e upload. Artefato 15301435689, digest sha256:f3ede57f2466644c15d07881301f9000d6422784eb5d818af824c48e967bdaed. Bloqueio de validação e integração encerrado; não repetir extração ou merge. Homologação física, visual, mobile e multiplayer no motor ainda pendente; CLI não substitui motor. Sem publicação ou DataStore. Próxima frente: matriz auditável de escopo e ampliação de construção colaborativa e aventuras. Estimativa comercial histórica 30% não auditada.


## v3.75 — matriz inicial de escopo (29/11/2026)
Criada MATRIZ_ESCOPO.md, commit f165e7069779b972de1894dae52e51880064478b, com dez áreas, critérios de aceite, protocolo de medição e registro de bloqueios B01–B03. Não é auditoria integral; estimativa histórica 30%/70% mantida. Sem alteração Luau, novo CI, publicação ou DataStore. Próxima frente: roteiro de homologação de dois clientes e ampliação de construção colaborativa.


## v3.76 — roteiro de homologação privada (29/11/2026)
Criado HOMOLOGACAO_DOIS_CLIENTES.md (acfe160ea45f19c663efbaf7ecb5eba244b96b24), com 12 casos de aceite para construção, permissões, concorrência, aventuras, corrida, respawn e controles mobile/desktop. Todos NOT RUN; B02 permanece aberto por falta de evidência de motor. Alternativa preparada: servidor local Studio com dois clientes, sem publicação ou DataStore. B03 permanece parcial. Sem alteração Luau ou novo CI. Estimativa histórica 30%/70% mantida. Próxima frente: ampliar construção colaborativa e investigar execução autorizada do roteiro.


## v3.77 — feedback ao colaborador (29/11/2026; proposta em branch)
Servidor envia BuildShareNotice somente ao convidado após concessão/revogação autorizada (8a70acea9f9af6448dc993743ee85f5d43db6a8b); cliente mostra aviso temporário com nome do proprietário e token para impedir que avisos antigos ocultem os novos (cda548ef979219221cfc2f4ce439d0fe6b949562). Política de edição e pintura preservada. CI, merge e homologação visual pendentes; ampliar H02 para verificar aviso de ambos os jogadores e revogação. B02 aberto, B03 parcial; estimativa histórica 30%/70% mantida. Sem publicação ou DataStore.


## v3.78 — feedback colaborativo integrado (29/11/2026)
PR #30 integrado à main, merge 0ffdd6f588b6c4b59403ab2bcbc250fb63bf1071; head validado 9f5af8591da2b5b97e76b5592b714877fda888da. CI 46263722427, job 141348888941: 24 etapas aprovadas, compilação Luau, 13 suítes CLI existentes, build Rojo e upload. Não há teste automatizado específico da interface de aviso. H02 ampliado para destinatário, revogação, temporizadores e dispositivos; commit 8df24d35eb08ef8de276605c786ab871950778cd. Bloqueio de integração PR #30 resolvido; não repetir merge. B02 permanece aberto (motor não executado), B03 parcial. Estimativa histórica 30%/70% não auditada. Sem publicação ou DataStore. Próxima frente independente: novas aventuras/minijogos com testes CLI e auditoria de escopo.


## v3.79 — retorno do Salto do Sol integrado (29/11/2026)
PR #31, head fb05b3c11257a7e17f19139ccb10379f75f57330, integrado à main no merge be9db9dbb7bcc997801ccfe6c485d867d67c6d04. CI 46313217752: 24 etapas aprovadas, 13 suítes CLI existentes, compilação Luau, build Rojo e upload. Diff revisado: retorno opcional do cume, validação de personagem vivo e distância, reset do progresso e teleporte sem recompensa direta. Bloqueio de integração encerrado; não repetir merge. Teste específico do prompt e teleporte no motor ainda pendente. B02 aberto; B03 parcial. Estimativa histórica 30%/70% não auditada. Sem publicação ou ativação de DataStore nesta execução. Próxima frente: testar retorno e ampliar aventuras independentemente da homologação.

## v3.80 — autorização de retorno validada (30/11/2026)
PR #32 integrado em main: a4947f34e5029d9d520902907cb2d403b8b26be5. Head validado: 9e3b9b1f470157eb3e44da76f7f59de8dd8cc4cd. CI 46354640539, job 141635778473: 24 etapas aprovadas, 13 suítes, compilação Luau e build Rojo aprovados. Log explícito: ContactGuard return authorization: 10 assertions passed. Proteção compartilhada dos retornos lunar e solar valida saúde positiva finita e distância de até 12 studs. Registro antiloop: ausência de evidência específica era causada por log genérico; alteração de teste no head acima e confirmação explícita no novo CI resolvem a pendência; não repetir. B02 homologação física/multiplayer permanece pendente; B03 auditoria comercial permanece parcial. Próxima frente independente: expansão de aventuras e construção colaborativa com testes. Estimativa histórica 30% concluído, 70% restante, sem aumento não auditado. Nenhuma publicação ou ativação DataStore realizada nesta execução.

## v3.81 — Bosque dos Cristais (30/11/2026; proposta em branch)
Nova ilha opcional ligada por ponte, cinco esculturas e descoberta única de 25 estrelas por jogador/sessão (2bcbc3443bce84a9248cfbaedaa65bed16ce0b07). Seis assertions específicas escritas em DiscoveryLedger (e263ad3d324b8fd64e3d343d156337f69e7c5aca). CI, merge e homologação física pendentes. B02 permanece aberto; B03 parcial; estimativa histórica 30%/70% não auditada. Não repetir implementação; validar CI e geometria no motor. Sem publicação ou DataStore.

## v3.82 — Bosque dos Cristais integrado (30/11/2026)
PR #33 integrado: 71cff47802289898226602decbfd6c4d3cc3459b. Head ad873a2ee10dc426848f2a75fb3f80b48b915457; CI 46367218583, job 141675595949: 24 etapas aprovadas, 13 suítes, 35 arquivos Luau compilados, build Rojo aprovado. Log explícito: Crystal Grove: 6 assertions passed. Revisão estática: ilha principal termina em z=108, ponte ocupa z=108–138, bosque ocupa z=138–182, sem lacuna geométrica nominal. Não comprova navegação real. Registro antiloop: pendência de CI/merge do PR #33 resolvida, não repetir; B02 homologação física/multiplayer permanece aberta, B03 auditoria comercial parcial. Estimativa histórica 30%/70% mantida. Próxima frente: expansão de minijogos e testes de construção; homologar percurso e descoberta em dois clientes. Sem publicação ou ativação DataStore nesta execução.

## v3.83 — inventário de aceite detalhado (30/11/2026)
Matriz ampliada com 15 IDs de entrega e critérios verificáveis, incluindo Bosque, construção e colaboração. Commit 35af90ce398725ce65a9e37f7321780f758747e0. B03 parcialmente avançado, sem pesos ou denominador integral; B02 aberto, roteiro existente não deve ser recriado. Sem alteração Luau, CI novo, publicação ou DataStore. Estimativa histórica 30%/70% mantida.

## v3.84 — Corrida do Bosque (30/11/2026; proposta em branch)
Novo minijogo repetível de quatro portais em ordem, limite de 30s, recorde pessoal independente da Trilha das Cores e 20 estrelas apenas na primeira conclusão por jogador/sessão. Código a99e7b5f4fc111b9a941c57cdbb6f674c62a7ab2; 13 assertions escritas em 9d54d0cbcfae91f0b3bec2f73941c285597680fc e d556774dde23e50981500d1d952c9d0365f81cc0. CI, merge e motor pendentes; testar percurso, isolamento, respawn e repetição. B02 aberto, B03 parcial. Ciclo de rodadas sem código interrompido por commit efetivo; não repetir implementação, verificar CI. Estimativa histórica 30%/70% mantida. Sem publicação ou DataStore.


## v3.85 — Corrida do Bosque integrada (30/11/2026)
PR #34 integrado à main: 7600cc4e2950d45ab65af99d9ba130f4a6e1bbb4; head validado a0afe79a5b41858994cf31e1b23c8d55a582aa46. CI 46465045756, job 142011317975: 24 etapas aprovadas, 35 arquivos Luau compilados, logs explícitos Grove sprint rewards: 5 assertions passed e Grove sprint independent attempts: 8 assertions passed (13/13). Build Rojo e upload aprovados, artefato 15400327164. Bloqueio de validação/merge resolvido; não repetir. B02 permanece aberto: execução física em dois clientes, percurso, respawn e controles ainda não comprovados; usar artefato privado existente, sem publicação. B03 parcial: estimativa histórica 30%/70% mantida, sem denominador comercial auditado. Próxima frente independente: construção colaborativa e testes de regressão. Nenhuma publicação ou ativação DataStore nesta execução.

## v3.86 — feedback de colaboração (30/11/2026; proposta)
Corrige espera indefinida quando convidado indisponível ou pedido descartado pelo limitador: servidor responde explicitamente para convidado ausente; cliente apresenta falha ou timeout de 3s e invalida temporizadores ao trocar seleção ou receber resposta. Permissões existentes preservadas. CI e teste de interface no motor pendentes; testar saída do convidado, troca de seleção e pedidos rápidos. B02 aberto, B03 parcial; 30%/70% histórico mantido. Sem publicação ou DataStore.

## v3.87 — correlação de feedback (30/11/2026; proposta)
PR #35: revisão confirmou que resposta antiga ao mesmo convidado podia invalidar o timeout de pedido novo. Servidor valida e devolve identificador inteiro do pedido (0e19d874f06142f891bb0e2e43a87e3489d98693); cliente envia geração antes do pedido e aceita apenas resposta da geração atual, convidado selecionado e estado aguardando (42ebf4e3d8a88e9ecbab7bcdbc77643de3624695). Limite de frequência preservado. CI anterior não valida estes commits; aguardar novo CI e testar respostas fora de ordem, timeout, troca de seleção e saída. B02 aberto (motor Roblox); B03 parcial (sem denominador auditado); 30%/70% histórico. Sem publicação ou DataStore.


## v3.88 — feedback colaborativo integrado (30/11/2026)
PR #35 integrado à main: 2f0a8d09b0f4d0846f200489ae5a53d84627d8ef. Head 45b5647f519f904d35a2765572ddb383e89e787c, CI 46508662726 concluído com sucesso, confirmado pela API. Revisão do diff confirma correlação por geração, timeout e invalidação ao sair/trocar convidado. Bloqueio de merge encerrado; não repetir. Cobertura específica de concorrência ainda não comprovada: extrair lógica testável e adicionar regressões de respostas atrasadas, timeout e troca de convidado. B02 aberto: motor Roblox e dois clientes não homologados; B03 parcial: denominador comercial não auditado. Estimativa histórica 30%/70% mantida. Sem publicação ou DataStore.

## v3.89 — regressões de colaboração no CI (30/11/2026; proposta)
Módulo independente CollaborationFeedback (152395d), integração cliente (5f3770e), 14 assertions (985b4d7). Gate obrigatório acrescentado e relido em b05d02b38a4f9e50b416550a44e4b22dbf015bbb. Registro antiloop: consulta inicial de ci.yml e CollaborationFeedback.spec.luau retornou 404 por caminhos incorretos; workflow real validate.yml e teste CollaborationFeedback.test.luau confirmados por leitura e diff do commit. Não repetir caminhos incorretos. Pendência de inclusão no CI resolvida; execução, build e merge ainda pendentes. B02 homologação Roblox aberta; B03 auditoria comercial parcial. Estimativa histórica 30%/70% mantida. Sem publicação ou DataStore. Próximo passo: verificar execução do PR e avançar conteúdo jogável.


## v3.90 — regressão colaborativa validada (30/11/2026)
PR #36 integrado à main, merge b184ad15d048a4674da508e09d235f693ede19a9, head validado f2511d58ccbf5daa702e2f39a26e5f16b820e4eb. CI 46555459115, job 142329252223: 25 etapas concluídas com sucesso; logs confirmam 37 arquivos Luau compilados, 14 assertions CollaborationFeedback aprovadas, build Rojo ZUNYVEX.rbxlx e upload. Antiloop: pendência de cobertura específica do módulo encerrada; não repetir extração nem merge. Testes do módulo puro não comprovam integração física multiplayer. B02 homologação Roblox e B03 auditoria comercial permanecem abertos; próxima frente independente: ferramentas de construção livre e matriz de escopo. Estimativa histórica 30% concluído / 70% restante, sem aumento auditado. Nenhuma publicação ou alteração DataStore nesta execução.

## v3.91 — navegação bidirecional da paleta (01/12/2026; proposta)
Commit df16754b54dd888b3801d2c19ccc47ce1d3c4bb3, leitura remota idêntica. Modo Criar permite avançar e retroceder cores por botões e atalhos R/F, com retorno circular e sem alteração de autorização do servidor. CI, merge e homologação visual pendentes; verificar quatro cores, retorno circular, toque, atalhos e prévia. B02 aberto (motor), B03 parcial (denominador); não repetir regressões do PR36 encerrado. Estimativa histórica 30%/70% mantida. Sem publicação ou DataStore.


## v3.92 — integração da paleta bidirecional (01/12/2026)
PR #37 integrado à main no commit 7086bf08a4cdbc35258966ebd57676086e95f4b9. CI do head af5ba3fa6a1b82b3e689f615f2e204db4ba2c70e: run 46569472539, job 142376707743, 25 etapas concluídas com sucesso, incluindo compilação Luau, testes da paleta compartilhada, regressão colaborativa, build Rojo privado e upload do artefato. Não comprova interação R/F ou toque no motor Roblox. Antiloop: pendência de CI e merge do PR #37 encerrada; não repetir. Próxima frente: testes específicos da navegação circular e expansão de conteúdo jogável; B02 homologação Roblox e B03 auditoria comercial permanecem. Estimativa histórica 30% concluído/70% restante, sem nova medição auditada. Nenhuma publicação ou ativação DataStore realizada nesta execução.

## v3.93 — regressão da navegação circular (01/12/2026; proposta)
Causa da lacuna: aritmética de navegação embutida no cliente. Extraída para BuildPalette.cycle (706a7a95), cliente usa a função compartilhada (476d6491), 16 assertions adicionadas à suíte obrigatória existente (9f1c1e0b), cobrindo ambos os sentidos, limites e reversibilidade em quatro cores. CI, merge e interação R/F/toque no motor pendentes. Não repetir extração; validar o novo head. B02 aberto, B03 parcial; estimativa histórica 30%/70% mantida. Sem publicação ou DataStore.


## v3.94 — regressão circular validada (01/12/2026)
PR #38 integrado: a23498aa0bb0f784f163b3550a3fbdd7130d2776. Head 2100535a55cb45cdf10416e50e32d6daa1e1cd5c; CI 46592436479, job 142453309505: 25 etapas aprovadas, 37 arquivos Luau compilados, logs confirmam Palette navigation: 16 assertions passed, CollaborationFeedback: 14 assertions passed, Grove sprint 13 assertions, build Rojo e upload aprovados. Antiloop: lacuna de testes da lógica circular e merge encerrados; não repetir extração. Interação física R/F e toque ainda não homologada (B02); B03 denominador comercial não auditado, estimativa histórica 30%/70%. Próxima frente independente: expansão de conteúdo jogável e matriz de escopo. Sem publicação ou alteração DataStore.

## v3.95 — Mirante dos Cristais (01/12/2026; proposta)
Nova rota opcional de cinco plataformas ascendentes no Bosque, mirante e recompensa única de 30 estrelas por jogador/sessão; retorno explícito protegido por ContactGuard. Código 3baff9b6476491259d6ac9e385ce267a20a95460; sete assertions de independência e duplicidade escritas em e6381aafdbeee7e73ba3ebe4dd918c42b0e415f5 na suíte existente. CI e merge pendentes. Revisão geométrica nominal: degraus separados por 1 stud horizontal, subida de 2 studs; homologar colisões, saltos, retorno e dois jogadores. B02 motor aberto; B03 denominador comercial parcial; 30%/70% histórico mantido. PR38 encerrado, não repetir. Sem publicação ou DataStore.


## v3.96 — Mirante integrado (01/12/2026)
PR #39 integrado em c95df8c3717b040c6d8c92abda179dba0060a700; head validado 17c8777215fa0644b36f301061313bcac379c635. CI 46608391149, job 142506953466: 25 etapas aprovadas, 37 arquivos Luau compilados, Grove lookout rewards: 7 assertions passed; build Rojo e artefato privado 15465909268 (19221 bytes). Antiloop: validação e merge do PR39 encerrados; não repetir implementação. B02 permanece: colisões, saltos, retorno e dois jogadores requerem motor Roblox; B03 denominador comercial ainda não auditado, 30%/70% histórico. Próxima frente: expansão competitiva e matriz de escopo. Sem publicação ou alteração DataStore.


## v3.97 — ranking independente do Bosque (01/12/2026; proposta)
Lacuna identificada: groveBest registrava tempos mas não tinha painel público. Painel top 5 de sessão, atualização somente após recorde, nomes de jogadores e desempate pelo módulo existente (1b8cadc6381bbe3787865b52ab6bdeed393b68e8). Nove assertions de isolamento entre rankings, empate e melhoria escritas na suíte existente (c4a70467e3edb2745d162ccc4174a9005b9a5d6c). CI, merge e legibilidade/colisão do painel no motor pendentes. PR39 encerrado; não repetir. B02 homologação motor aberta; B03 denominador comercial parcial; estimativa histórica 30%/70% mantida. Sem publicação ou DataStore.


## v3.98 — ranking do Bosque integrado (01/12/2026)
PR #40 integrado em e7805df9702d67d20433603ebb5141ebfad4d2bc, head a92e85e80e176d31d614ff785960d4c1f688a50a. CI 46627719744, job 142573744987: 25 etapas aprovadas, 37 arquivos Luau compilados, Independent Grove ranking: 9 assertions passed. Rojo 7.4.4 gerou artefato privado 15476776959 (19388 bytes). Antiloop: ausência de painel e testes de isolamento tratada pelo PR40; validação e merge encerrados, não repetir. B02 permanece: legibilidade, colisão e atualização visual multiplayer exigem motor Roblox; B03: denominador comercial incompleto, estimativa histórica 30%/70% sem alteração. Aviso não bloqueante do CI: actions/checkout e upload-artifact v4 usam Node 20 depreciado; avaliar versões compatíveis antes de alterar. Próxima frente: compartilhamento de criações e critérios de aceite comercial. Sem publicação ou alteração DataStore.

## v3.99 — critérios incrementais de aceite (01/12/2026)
Matriz de escopo ampliada no commit 63f83911e27c61ef1329b8ebb283b44dcddef7ef com cinco IDs incrementais, evidências históricas PR38–40 e proposta de aceite S02a para compartilhamento de criações, sem alegar implementação. B03 avançou documentalmente, ainda sem pesos/denominador integral; B02 motor permanece aberto. Não repetir merges encerrados. Próximo passo: revisar contratos de construção e implementar compartilhamento autorizado com testes. Sem código Luau novo, CI novo, publicação ou DataStore nesta rodada. Estimativa histórica 30%/70% mantida.

## v3.100 — autorização de ofertas de criação (01/12/2026; proposta)
S02a: revisão de Building.server, BuildLedger e BuildPersistence confirmou que permissões de edição não representam cópia de criação. Novo módulo puro CreationOffers (141c47f0ea520e28e9ec0afccad99cefb57b9511) controla destinatário, expiração, consumo único, recusa, revogação, saída e substituição de convite; payload textual limitado, fornecido futuramente pelo servidor. Regressões adicionadas à suíte BuildLedger já obrigatória (a1c2b3df4401264b752947308d9fa4608a4ee1b8). Não há integração de remotes, captura autorizada de blocos, cópia espacial atômica ou interface ainda; não expor o módulo a payload arbitrário do cliente. CI e merge pendentes. B02 motor aberto; B03 denominador incompleto; risco Node20 permanece. Não repetir merges PR38–40. Próximo passo: validar CI e implementar snapshot de proprietário e cópia com pré-validação de limites/colisões. 30%/70% histórico, sem publicação ou DataStore.

## v3.101 — autorização de compartilhamento validada (01/12/2026)
PR #41 integrado à main em 248173c6667bff560581f2998fb2c7040bf7d722, head 1d9147139f89dba37169dbbf8b2e189320ab8908. CI 46659060535 completed/success, job 142683314220: log confirma 38 arquivos Luau compilados e `Creation offer authorization regressions passed`; patch revisado antes do merge com SHA esperado. Antiloop: pendência de validação e integração PR41 encerrada; não repetir. S02a permanece parcial: snapshot autoritativo, cópia atômica, limites/colisões, remotes e UI pendentes. B02 motor e B03 denominador comercial permanecem abertos; risco Node20 ainda não tratado. Próxima frente: snapshot de proprietário e pré-validação de cópia, com testes. Estimativa histórica 30%/70%, sem percentual auditado. Sem publicação ou ativação de DataStore nesta rodada.

## v3.102 — inventário de proprietário e reserva atômica (01/12/2026; proposta)
S02a: BuildLedger agora expõe inventário ordenado e independente de células do proprietário, sem confundir colaboração com propriedade, e reserva em lote sem mutação parcial em caso de duplicidade, ocupação ou limite excedido (7dcd5d4c189df6a09151d4dff36d0cb21fafa971). 18 assertions adicionadas à suíte obrigatória existente (fc4efc082ba121a6a21b263d78f8ef5d963d7d5b); execução CI e merge pendentes. Não representa cópia física: snapshot de cores, transformação espacial, colisões no motor, rollback de instâncias, remotes e UI ainda pendentes. Antiloop: consultas a BuildLedger e BuildPersistence em ReplicatedStorage retornaram 404; caminhos reais ServerScriptService confirmados e utilizados, não repetir caminhos incorretos. PR41 encerrado. B02 motor e B03 denominador comercial permanecem abertos; risco Node20 não tratado. Próximo passo: validar CI e integrar snapshot autoritativo e pré-validação espacial. Estimativa histórica 30%/70%, sem publicação ou DataStore.


## v3.103 — pré-validação de cópia integrada (01/12/2026)
PR #42 integrado em 701f614356fcceb9060576746b5f89b77010d763, head 5134fad81cb4e241a2c282bd14544f0f5e2dad6e. Patch revisado: 18 chamadas assert para inventário exclusivo e reserva em lote, sem mutação parcial em falhas. CI 46694513410, job 142810673910, 25 etapas aprovadas; logs confirmam 38 arquivos Luau compilados e `Creation copy ledger preflight regressions passed`. Build Rojo e upload privado 15514066563 (20049 bytes) confirmados. Antiloop: validação e merge PR42 encerrados, não repetir; caminhos ServerScriptService confirmados na versão anterior. S02a ainda parcial: snapshot de cores/posições, transformação espacial, colisões, rollback de instâncias, remotes e UI pendentes. B02 homologação no motor e B03 denominador comercial permanecem abertos. Node20: aviso persiste, ações v4 executadas sob Node24 sem falha; próxima alternativa é avaliar atualização compatível em PR isolado. Estimativa histórica 30%/70%, sem percentual auditado. Nenhuma publicação ou ativação DataStore nesta rodada.

## v3.104 — snapshot e transformação espacial (01/12/2026; proposta)
S02a: codec captura inventário exclusivo via ledger e leitor de células do servidor, rejeita células ausentes ou inconsistentes, serializa cores e posições sem compartilhar referências e traduz snapshot por âncora com validação de grade e limites (3fed7635013e075fc6e856fd6e81e4eb6d92bd00). Regressões na suíte obrigatória BuildPersistenceCLI (1e72222251d132ee20c7491f35efae3c6923502e); CI ainda não comprovado. Acesso GitHub leitura/escrita confirmado, PR42 encerrado, não repetir. Ainda falta conectar leitor de Parts ao servidor, colisões, reserva/rollback físico, remotes e UI. B02 motor aberto; B03 denominador incompleto; risco Node20 permanece. 30%/70% histórico. Sem publicação ou DataStore. Próximo passo: validar CI e conectar fluxo autoritativo.

## v3.105 — snapshot validado e integrado (01/12/2026)
PR #43 confirmado fechado e integrado em ce5466d71c8227cabf308843b4e64d7fd51a816f, head e69a154fb374b6bc6211379a3c856182bd20383e. CI 46739999318, job 142974222638: 25/25 etapas success; logs confirmam `Compiled 38 Luau files` e `Creation snapshot and translation regressions passed`; artefato privado 15538320699 (20323 bytes). Antiloop: validação e merge PR43 encerrados, não repetir; pendência documental pós-merge encerrada por este registro. S02a parcial: leitor de Parts autoritativo, colisões, reserva/rollback físico, remotes e UI pendentes. B02 motor aberto; B03 denominador comercial incompleto; Node20 permanece como risco não bloqueante, avaliar atualização isolada. Próxima frente: conectar leitor físico e transação de cópia com testes. Estimativa histórica 30%/70%, sem percentual auditado. Sem publicação ou ativação de DataStore nesta rodada.


## v3.106 — proteção de reservas na reversão (02/12/2026; proposta)
S02a: CreationCopy e62b2da, proteção de exceções 5f88fda, oito cenários de teste 47a52d76. Causa raiz adicional: descarte físico malsucedido liberava a célula lógica, permitindo sobreposição. Correção f908900f4b466985012d919678105cfac8d6f015 mantém reserva quando descarte falha; regressão c296857052b9c0cd9802840ceb6a8bfcedbfbca1 verifica proprietário, contagem e rejeição de nova ocupação. CI ainda não confirmado; não integrar ao servidor antes de implementar reconciliação e impedir liberação por outros caminhos. Antiloop: não repetir diagnóstico de liberação indevida; validar correção no CI, depois reconciliação idempotente. B02 motor e B03 denominador comercial permanecem abertos; Node20 risco não bloqueante. 30%/70% histórico, sem percentual auditado. Sem publicação ou DataStore.


## v3.107 — transação lógica validada e integrada (02/12/2026)
PR #44 integrado em 9f329f686197de22726206283214dbd27495f192, head f2b7fdf32d785621422b149abf2218cefadaa031. CI 46833596900, job 143296453276: logs confirmam `Creation copy transaction regressions passed`, `Creation copy ledger preflight regressions passed` e build Rojo; artefato privado 15580473635 (20763 bytes). Revisão do patch e merge com SHA esperado realizados. Antiloop: validação e merge PR44 encerrados; não repetir. S02a parcial: reconciliação idempotente, proteção contra liberação por outros caminhos, leitor físico, colisões, remotes e UI ainda pendentes; não conectar ao servidor antes dessas proteções. B02 motor e B03 denominador comercial permanecem abertos. Node20 aviso não bloqueante confirmado no log. Próxima frente: implementar reconciliação isolada e regressões. Estimativa histórica 30%/70%, sem percentual auditado. Sem publicação ou DataStore.


## v3.108 — quarentena e reconciliação de cópia (02/12/2026; proposta)
S02a: causa raiz remanescente: remove/clear podiam liberar reserva retida após falha física. Ledger protege quarentena por token exclusivo, exclui células de exportação/pintura e mantém contagem (bc5be1d10579d35fa098cb42e772b44b38fcbabf). CreationCopy devolve recuperação idempotente, descarta antes de liberar e não repete limpeza concluída (7a964c221f10f5838a7434299b9527a59515ab9d). Regressões de isolamento, falha repetida, recuperação e token obsoleto escritas (de88b43d684471cb63b2b236c1bd24587dad942d). CI e merge pendentes; não conectar ao servidor até validar e integrar fila de recuperação e adaptador físico. PR44 encerrado, não repetir. B02 motor aberto; B03 denominador comercial incompleto; Node20 aviso não bloqueante. 30%/70% histórico. Sem publicação ou DataStore.


## v3.109 — reconciliação lógica validada e integrada (02/12/2026)
PR #45 integrado em bf9d860dbbc9fb6cfb0819a89052c2a6baaf903e, head d964a5ac95e85523d91981ef1b07a5a0e3edd4be. CI 46863442815, job 143398466472: 25/25 etapas aprovadas, log `Creation copy reconciliation regressions passed`, compilação Luau e build Rojo privado aprovados. Patch revisado e merge com SHA esperado. Antiloop: quarentena e reconciliação lógica validadas; não repetir PR45 sem mudança. S02a permanece parcial: fila automática com limites e backoff, adaptador físico, captura autoritativa, colisões, remotes e UI pendentes. B02 homologação real e B03 denominador comercial continuam abertos. Node20 aviso não bloqueante confirmado. Próxima frente: fila de recuperação isolada com testes e integração segura. Estimativa histórica 30%/70%, sem percentual auditado. Sem publicação ou DataStore.


## v3.110 — fila de recuperação limitada (02/12/2026; proposta)
S02a: CopyRecoveryQueue (18639eefee6ae8728c8cb282a61fc0cc3638a47d) limita capacidade, orçamento por ciclo e tentativas, usa backoff exponencial e devolve callbacks esgotados sem liberar quarentena. Regressões escritas na suíte obrigatória BuildLedger (f0ef58c23b4084d02fe5f33da804ae213b7f6cb3). CI e merge ainda não comprovados. O chamador deve preservar callbacks rejeitados ou esgotados; integração física, retenção segura desses callbacks, captura autoritativa, colisões, remotes e UI pendentes. Antiloop: PR45 encerrado, não repetir; validar novo head e integrar fila ao servidor com retenção explícita. B02 motor e B03 denominador comercial permanecem abertos; Node20 não bloqueante. Estimativa histórica 30%/70%, sem percentual auditado. Sem publicação ou DataStore.


## v3.111 — fila de recuperação validada e integrada (02/12/2026)
PR #46 integrado em 1317703389a37869497b0629e195c3ab036faf74, head 3443c25a53303a244967a45edc79d26b4fc0055b. Revisão dos três patches e inspeção direta do job 143469542520 (run 46883811551): log confirma `Copy recovery queue regressions passed` e `Creation copy reconciliation regressions passed`, compilação do módulo. Merge confirmado pelo GitHub com SHA esperado. Antiloop: validação específica e integração encerradas; não repetir. S02a parcial: retenção explícita de callbacks rejeitados/esgotados, integração física, captura autoritativa, colisões, remotes e UI pendentes. Próxima ação: implementar retenção segura antes de conectar servidor; não liberar quarentena em falhas. B02 motor e B03 denominador comercial permanecem abertos; Node20 não bloqueante. Estimativa histórica 30%/70%, sem percentual auditado. Sem publicação ou DataStore.


## v3.112 — retenção segura e gate obrigatório (02/12/2026; proposta)
S02a: retenção 31b90ce e testes c2922b0 confirmados na branch. Causa raiz do bloqueio de testes: require dependente de script Roblox e especificação retornava função sem executá-la. Corrigidos fallback CLI (ab3f29b2ce2166cff9189e675efd502f5fc509fa), execução explícita das assertions (6f6a20c504bac8125032f07833bfabf47df885c3) e gate obrigatório CI (64d528455f3daef5a60e398fa466be831275d9bf). Consulta de spec isolada da fila retornou 404; v3.110 registra regressões em BuildLedger, não repetir caminho inexistente. PR46 encerrado; não repetir. CI novo pendente, não declarar testes aprovados. Integração física, captura, colisões, remotes e UI pendentes. B02 motor e B03 denominador comercial abertos; Node20 não bloqueante. 30%/70% histórico. Sem publicação ou DataStore. Próximo passo: validar novo CI e integrar somente após sucesso.

## v3.113 — injeção explícita da fila (03/12/2026; proposta)
Antiloop: run 46986442765, job 143841357803, log confirma erro de require na linha 4 de CopyRecoveryRetention mesmo após extensão .luau (2a16405). Não repetir alteração de extensão. Nova hipótese: eliminar require aninhado no CLI, mantendo require Roblox e injetando módulo real no teste. Commits d3f322a5eef096733f35e9f73738369fda7c28ae e fe24a7ea3b2a1bec7c3fe83f9b44cbb2470d3cb1. CI pendente; não integrar antes de sucesso. B02 motor, B03 denominador comercial, integração física e UI pendentes. 30%/70% histórico; sem publicação ou DataStore.

## v3.114 — retenção validada e integrada (03/12/2026)
PR #47 confirmado fechado e integrado em 9f51f40bd0cf9b991cac0ed8994f1ff9dadb0c61. Reconsulta direta do job 144064856209 (run 47051664926): 26/26 etapas success, incluindo 15 grupos funcionais, compilação Luau, retenção e build Rojo. Artefato 15691894458, 22094 bytes, não expirado, head 5605d3bb736e6434d26fd0714e8c3faf6d0940ce. Antiloop: falha de require resolvida no CLI por injeção explícita; não repetir alteração de extensão nem merge PR47. Registro pós-merge concluído por este incremento. S02a parcial: adaptador físico, captura autoritativa, colisões, integração ao servidor, remotes e UI pendentes. B02 homologação no motor e B03 denominador comercial abertos. Próxima frente: adaptador físico isolado com regressões de descarte e reserva; não liberar quarentena em falhas. Estimativa histórica 30%/70%, sem percentual auditado. Sem publicação ou ativação DataStore.


## v3.115 — adaptador físico isolado integrado (03/12/2026)
PR #48: consulta confirmou mergeable=true, head 6740152c0ce9fc11e2021f3339e9bf62bdb0b511; run push 47164628568 confirmado completed/success. Merge com SHA esperado retornou merged=true, commit 0bab5058d4923570a6da48115c289c325668a97d. Antiloop: indisponibilidade inicial de merge não se repetiu após mudança concreta do estado mergeable; integração do PR encerrada, não repetir. Validação pós-merge ainda pendente. S02a permanece parcial: conectar adaptador ao servidor, captura autoritativa, colisões reais, remotes e UI; preservar quarentena em falhas. B02 homologação Roblox e B03 denominador comercial permanecem abertos. Estimativa histórica 30%/70%, sem auditoria integral. Sem publicação ou ativação DataStore nesta rodada.
