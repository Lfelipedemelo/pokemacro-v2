# 🎮 PokéMacro — Documentação Completa

> Sistema de macros para jogos Pokémon MMO, desenvolvido em **AutoHotkey v2.0**.  
> Interface visual com tema Pokémon, totalmente configurável sem editar código.

---

> ### ✅ Uso Autorizado pela Equipe PXG
>
> O uso de macros no **PokéXGames** foi oficialmente autorizado pela equipe do jogo.  
> Confira o comunicado oficial no fórum:  
> 🔗 [Mass Ban por uso Ilegal de Software — Posicionamento Oficial da Equipe PXG](https://forum.pokexgames.com/threads/248931-Mass-Ban-por-uso-Ilegal-de-Software?p=4586067)

---

> ### ⚠️ Disclaimer
>
> Este projeto foi desenvolvido com o auxílio do **Claude AI** (Anthropic).  
> O código, a arquitetura modular, a interface gráfica e esta documentação foram criados em colaboração entre o desenvolvedor e a IA.  
> O uso é de responsabilidade exclusiva do usuário. Verifique sempre as regras do servidor/jogo antes de utilizar macros.

---

## 📖 Guias Passo a Passo (com imagens)

Tutoriais ilustrados de como configurar e usar cada função, tela por tela:

| # | Guia | Conteúdo |
|:-:|------|----------|
| 1 | [Primeiros passos](docs/01-primeiros-passos.md) | Abrir o programa, usar a HUD, capturar teclas e posições, avisos, reset |
| 2 | [Combo Principal / Secundário](docs/02-combos.md) | Sequência de habilidades com Full Attack / Full Defense e contagem do stun na tela |
| 3 | [Revive](docs/03-revive.md) | Reviver com um botão + detecção do pokémon (ícone do dedo) |
| 4 | [Combo Revive](docs/04-combo-revive.md) | Reviver e já soltar um combo |
| 5 | [Cooldown](docs/05-cooldown.md) | Rotação de pokémons com `Ctrl + N` e tempos por posição |
| 6 | [Rotação](docs/06-rotacao.md) | Uma tecla que troca de pokémon numa ordem salva (e, se quiser, aperta o Pokestop e solta um combo logo depois — com pausa no meio para mover o pokémon e contagem do stun —, e alterna Elixir de Ataque / Revive), com o próximo `Ctrl + N` na HUD |
| 7 | [Configurações Gerais](docs/07-configuracoes-gerais.md) | Prefixo F, Modo Legado, tamanho, HUD vertical, Tecla de Pânico, Full Attack/Defense, Tecla Pokestop, contagem do Moomoo Milk, atualizações |

<p align="center"><img src="docs/img/hud-hover.png" width="480" alt="HUD do PokéMacro"></p>

---

## 📋 Índice

1. [Requisitos](#requisitos)
2. [Instalação](#instalação)
3. [Estrutura de Pastas](#estrutura-de-pastas)
4. [Como Usar](#como-usar)
5. [Interface Principal](#interface-principal)
6. [Macros Disponíveis](#macros-disponíveis)
   - [Combo Principal](#combo-principal)
   - [Combo Secundário](#combo-secundário)
   - [Revive](#revive)
   - [Combo Revive](#combo-revive)
   - [Cooldown](#cooldown)
   - [Rotação](#rotação)
7. [Configurações Gerais](#configurações-gerais)
8. [Sistema de Hotkeys](#sistema-de-hotkeys)
9. [Perguntas Frequentes](#perguntas-frequentes)
10. [Iniciar Automaticamente com o Windows](#-iniciar-automaticamente-com-o-windows)

---

## Requisitos

| Requisito | Versão mínima |
|-----------|--------------|
| AutoHotkey | **v2.0** (não funciona com v1.x) |
| Windows | 7 / 10 / 11 |

> ⚠️ **Importante:** Certifique-se de instalar o AutoHotkey **v2.0** e não v1.1.  
> Download oficial: https://www.autohotkey.com/

---

## Instalação

1. Baixe ou clone este repositório para uma pasta de sua escolha.
2. Certifique-se de que a pasta `icons\` existe e contém os arquivos `.png` dos macros.
3. Dê um duplo clique em **`pokemacro.ahk`** para iniciar o sistema.
4. A interface aparecerá na tela. Se não aparecer, pressione **Ctrl+F12**.

> O arquivo `config.ini` é criado automaticamente na primeira vez que você salva qualquer configuração. Não é necessário criá-lo manualmente.

**Para atualizar** depois de instalado, não precisa baixar tudo de novo: em [Configurações Gerais](#configurações-gerais), clique em **VERIFICAR** e, se houver versão nova, em **ATUALIZAR**. Suas configurações são mantidas.

---

## Estrutura de Pastas

```
macro_modular/
│
├── pokemacro.ahk                ← Ponto de entrada — execute este arquivo
├── config.ini                   ← Gerado automaticamente com suas configurações
│
├── icons\                       ← Ícones PNG exibidos na interface
│   ├── combo_principal.png
│   ├── combo_secundario.png
│   ├── revive.png
│   ├── combo_revive.png
│   ├── cooldown.png
│   └── rotacao.png              ← ligada, a HUD escurece o ícone e mostra o próximo Ctrl+N por cima
│
├── lib\                         ← Utilitários internos (não edite)
│   ├── globals.ahk              ← Estado global, mapa de macros e tema de cores
│   ├── config.ahk               ← Leitura/escrita do config.ini (com cache)
│   ├── gdip.ahk                 ← Wrapper GDI+ usado para desenhar a HUD
│   ├── hint.ahk                 ← Notificações flutuantes na tela
│   ├── window.ahk               ← Helpers de janela, detecção do jogo e checagem de admin
│   ├── input.ahk                ← Captura de teclas e posição do mouse
│   └── atualizacao.ahk          ← Verificar/instalar versão nova pelo GitHub
│
├── ui\                          ← Telas da interface gráfica
│   ├── mini_menu.ahk            ← HUD flutuante — interface principal (Ctrl+F12)
│   ├── config_combo.ahk         ← Tela de configuração dos Combos
│   ├── config_revive.ahk        ← Tela de configuração do Revive
│   ├── config_combo_revive.ahk  ← Tela de configuração do Combo Revive
│   ├── config_cooldown.ahk      ← Tela de configuração do Cooldown
│   ├── config_rotacao.ahk       ← Tela de configuração da Rotação
│   └── config_geral.ahk         ← Configurações globais do sistema
│
└── macros\                      ← Lógica de execução dos macros
    ├── hotkeys.ahk              ← Estado dos macros, registro e despacho de hotkeys
    ├── combo.ahk                ← Lógica do Combo Principal/Secundário
    ├── revive.ahk               ← Lógica do Revive
    ├── combo_revive.ahk         ← Lógica do Combo Revive
    ├── cooldown.ahk             ← Lógica do Cooldown Progressivo
    └── rotacao.ahk              ← Lógica da Rotação (uma tecla que cicla os pokémons)
```

---

## Como Usar

### Abrindo e fechando a interface

- Pressione **Ctrl+F12** para abrir ou fechar a HUD flutuante.
- Você também pode fechar clicando no botão **✕** dentro da própria barra.
- A HUD pode ser **arrastada** para qualquer posição da tela. A posição é salva automaticamente.

### Ativando um macro

1. Clique no **ícone** do macro desejado na barra da HUD.
2. O ícone ganha um anel/brilho na cor de destaque do tema quando ativo.
3. Clique novamente para **desativar**.

> 💡 **Exclusividade entre Combos:** Combo Principal e Combo Secundário são mutuamente exclusivos — ativar um desliga automaticamente o outro. O Combo Revive pode ficar ligado junto com qualquer um deles.
>
> 💡 **Mesma Tecla do Macro:** os combos, o Revive e o Combo Revive podem usar a mesma Tecla do Macro. Macros com a mesma tecla não ficam ligados juntos — ativar um desliga o outro (ex.: Revive e Combo Revive na mesma tecla viram "um ou outro").

> 💡 **Dica:** Passe o mouse sobre um ícone da barra para ver em um tooltip o nome do macro.

### Configurando um macro

1. Passe o mouse sobre a barra da HUD — aparece um botão **⚙** abaixo de cada ícone (ou ao lado, com a barra na vertical).
2. Clique no **⚙** do macro desejado.
3. A tela de configuração será aberta.
4. Configure cada opção conforme descrito nas seções abaixo.
5. Feche com o botão **X** — as configurações são salvas automaticamente.

---

## Interface Principal

A interface é uma **HUD flutuante compacta**, desenhada com GDI+ (cantos arredondados, hover animado e transições suaves). Normalmente ela mostra só os ícones dos macros; com o mouse sobre a barra aparecem os botões de configuração.

```
┌──────────────────────┐
│ (◉)(◉)(◉)(◉)(◉)(2) │ ✕  │  ← ícones dos macros | fechar
│  ⚙  ⚙  ⚙  ⚙  ⚙  ⚙  │ ⚙  │  ← config de cada macro | config geral (só no hover)
└─────────────────────────┘
```

Com os ícones na vertical (Configurações Gerais → ÍCONES DA HUD), vira uma coluna de ícones (com o ✕ no fim) e, à direita dela, uma coluna de ⚙ (com o ⚙ geral ao lado do ✕).

| Elemento | Função |
|----------|--------|
| Ícone do macro | Ativa/desativa o macro. Hover mostra tooltip com o nome |
| ⚙ do macro (abaixo/ao lado do ícone) | Abre a tela de configuração daquele macro. Fica apagado e acende com o mouse sobre o ícone ou o próprio ⚙ |
| ⚙ geral | Abre as Configurações Gerais |
| ✕ | Fecha a HUD |

---

## Macros Disponíveis

---

### Combo Principal

**O que faz:** Pressiona automaticamente uma sequência de teclas de habilidade (ex: F3 até F8), com um intervalo configurável entre cada uma. Opcionalmente envia Full Attack antes e Full Defense depois.

**Como funciona:**
1. Ao pressionar a **Tecla do Macro**, o sistema envia as teclas da sequência uma por uma.
2. Cada tecla fica configurável entre usar prefixo `F` (ex: `F3`) ou só o número (ex: `3`) — veja [Configurações Gerais](#configurações-gerais).
3. Pressionar a **Tecla do Macro** novamente enquanto o combo executa **não faz nada** — ele não é interrompido nem reiniciado. O combo só para se for interrompido pelo Revive/Combo Revive, pela Tecla de Pânico, se o macro for desligado ou se o jogo perder o foco.

#### Opções de Configuração

| Campo | O que configura |
|-------|----------------|
| **Botão Inicial** | Número da primeira tecla da sequência (ex: `F3` → número `3`) |
| **Botão Final** | Número da última tecla da sequência (ex: `F8` → número `8`) |
| **Tecla do Macro** | Tecla ou botão do mouse que dispara o combo |
| **Full Attack** | Ativa/desativa o envio da tecla de Full Attack (global) antes do combo |
| **Full Defense** | Ativa/desativa o envio da tecla de Full Defense (global) após o combo |
| **Delay Entre Teclas (ms)** | Intervalo entre cada tecla do combo — valor **compartilhado por todos os combos** (veja abaixo) |
| **Contar Stun (6s)** / **Botão do Stun** | Com `SIM`, quando o combo envia o botão escolhido (a skill de stun, ex.: `F5`), aparece na tela uma contagem de **6 segundos** — o tempo para trocar de pokémon e agir. Ela roda à parte (o combo não espera), continua mesmo trocando de pokémon e recomeça se o botão sair de novo; a tecla de pânico a encerra |
| **Contagem do Stun** / **Posição** | Tamanho (`NORMAL`, número grande com `STUN` em cima, ou `COMPACTA`) e lugar da contagem do stun — iguais nos dois combos. **Posição** abre uma prévia para arrastar; **Usar a mesma no stun** copia a posição e o tamanho da contagem da pausa da Rotação |
| **Hotkey Ligar/Desligar** | Tecla para ativar/desativar o macro sem abrir a interface |

**Como configurar passo a passo:**

1. Abra a configuração do Combo Principal (passe o mouse na HUD e clique no ⚙ do ícone do Combo Principal).
2. Clique em **▶ DEFINIR BOTÃO INICIAL** e pressione a tecla da sua primeira habilidade.
3. Clique em **▶ DEFINIR BOTÃO FINAL** e pressione a tecla da sua última habilidade.
4. Clique em **▶ DEFINIR TECLA MACRO** e pressione a tecla/botão que vai disparar o combo.
5. Se quiser Full Attack/Defense, vá em [Configurações Gerais](#configurações-gerais) e defina as teclas globais, depois ative-as aqui com o radio **ATIVAR**.
6. Feche a configuração.
7. Na barra da HUD, clique no ícone do **Combo Principal** para ativá-lo.
8. No jogo, pressione a tecla configurada — o combo será executado automaticamente.

> **Exemplo:** Habilidades de F3 a F8.  
> Botão Inicial: `3` → Botão Final: `8` → com prefixo F ativo, o macro envia F3, F4, F5, F6, F7, F8 em sequência.

#### Delay Entre Teclas (ms)

Controla o **intervalo em milissegundos** entre cada tecla enviada no combo. Aparece nas telas do **Combo Principal**, **Combo Secundário** e **Combo Revive**, mas é **um valor só**: mexer em uma tela altera para todos os combos (e resetar um combo não apaga esse valor).

- **Padrão:** 450ms (ajustável de 300 a 1000ms — abaixo de 300ms o jogo perde teclas)
- **Valor menor** = combo mais rápido (mínimo 300ms)
- **Valor maior** = combo mais lento, mais seguro (ex: 600ms)
- O intervalo real entre as teclas é o valor configurado (com ~10ms de margem).

> Se alguma habilidade estiver sendo perdida (ex.: servidor com alta latência), aumente o delay.

---

### Combo Secundário

Funciona exatamente igual ao **Combo Principal**, mas é uma configuração separada e independente.

> Útil para ter dois sets de habilidades diferentes e alternar entre eles rapidamente.

---

### Revive

**O que faz:** Move o mouse até uma posição configurada na tela, executa a ação de revive (clique direito ou Ctrl+1 dependendo do modo), e retorna o mouse à posição original.

**Como funciona:**
1. Ao pressionar a **Tecla do Macro**, o mouse se move instantaneamente para a posição do Pokémon a ser revivido e fica **travado** até o fim (mexer o mouse sem querer não tira o cursor do lugar, e cliques do mouse são ignorados).
2. Executa o comando de revive conforme o **Modo Legado** configurado.
3. Aguarda o **Delay** configurado.
4. Pressiona a tecla de confirmação (Hotkey Revive).
5. Repete o comando de revive para confirmar.
6. O mouse retorna à posição original e é destravado.

> 💡 **Interrupção de Combo:** Ao pressionar a tecla do Revive durante a execução de um Combo, o combo é interrompido imediatamente e o revive é executado.

#### Opções de Configuração

| Campo | O que configura |
|-------|----------------|
| **Posição do Clique** | Coordenadas X,Y na tela onde está o Pokémon a reviver |
| **Hotkey Revive** | Tecla de confirmação pressionada durante o revive |
| **Tecla do Macro** | Tecla ou botão que dispara o revive |
| **Delay entre Cliques (ms)** | Tempo em milissegundos entre o primeiro e segundo comando |
| **Hotkey Ligar/Desligar** | Tecla para ativar/desativar o macro |

**Como configurar passo a passo:**

1. Abra a configuração do Revive (passe o mouse na HUD e clique no ⚙ do ícone do Reviver).
2. Clique em **▶ DEFINIR POSIÇÃO** e depois clique com o botão esquerdo do mouse **sobre o Pokémon** que você quer reviver no jogo.
3. Clique em **▶ DEFINIR HOTKEY** e pressione a tecla que você usa para confirmar/usar o item de revive.
4. Clique em **▶ DEFINIR TECLA MACRO** e pressione a tecla/botão que vai disparar o macro.
5. Ajuste o **Delay** se necessário (padrão: 40ms).
6. Feche e ative o macro na barra da HUD.

> **Dica:** Use um botão extra do mouse (XButton1 ou XButton2) como Tecla do Macro para maior praticidade.

---

### Combo Revive

**O que faz:** Macro combinado que executa o **Revive** e em seguida executa um **Combo** de habilidades. Ideal para situações onde você precisa reviver um Pokémon e imediatamente entrar em combate.

**Como funciona:**
1. Ao pressionar a **Tecla do Macro**, executa o revive completo (usando as configurações da tela de Revive).
2. Aguarda o **Delay Após Revive** configurado.
3. Executa o combo de habilidades configurado nesta tela.

> ⚠️ **Importante:** O Combo Revive usa automaticamente a posição, delay e hotkey configurados na tela do **Revive**. Configure o Revive primeiro.

#### Opções de Configuração

| Campo | O que configura |
|-------|----------------|
| **Botão Inicial** | Primeira tecla do combo após o revive |
| **Botão Final** | Última tecla do combo após o revive |
| **Tecla do Macro** | Tecla que dispara o Combo Revive completo |
| **Full Attack** | Ativa/desativa Full Attack antes do combo |
| **Full Defense** | Ativa/desativa Full Defense após o combo |
| **Delay Após Revive (ms)** | Tempo de espera entre o fim do revive e o início do combo |
| **Delay Entre Teclas (ms)** | Intervalo entre as teclas do combo — compartilhado com os outros combos |
| **Hotkey Ligar/Desligar** | Tecla para ativar/desativar o macro |

> **Delay recomendado:** 500ms a 1500ms dependendo da velocidade do servidor.

---

### Cooldown

**O que faz:** Macro de rotação progressiva que pressiona `Ctrl+N` para cada Pokémon (do configurado até o 1), aguardando um tempo específico entre cada um. A tecla enviada em cada posição é configurável, então a ordem do time no jogo não precisa bater com o número da posição.

**Como funciona:**
1. Ao pressionar a **Hotkey Cooldown**, o macro inicia.
2. Opcionalmente envia a tecla de **Full Defense** antes de começar.
3. Para cada posição (do Pokémon Inicial até a posição 1):
   - Se a janela do jogo não estiver ativa (você foi para outra janela durante a espera), traz o jogo de volta para frente — sem mexer no mouse. Se o jogo tiver sido fechado, o macro é cancelado.
   - Pressiona `Ctrl+N`, onde N é a tecla configurada para aquela posição (por padrão, igual ao número da posição).
   - Aguarda o tempo configurado para aquela posição.
4. Pressionar a **Hotkey Cooldown** novamente durante a execução **cancela** o macro imediatamente.

#### Opções de Configuração

| Campo | O que configura |
|-------|----------------|
| **Hotkey Cooldown** | Tecla que inicia/cancela o macro |
| **Pokémon Inicial** | De qual posição (1-4) começa a rotação |
| **Tempos de Espera** | Tempo em segundos (0 a 60) para cada posição (PKM 1, PKM 2, PKM 3, PKM 4). Ajuste arrastando a barra ou clicando no valor para digitar (Enter salva, Esc cancela) |
| **Tecla Ctrl+N por Posição** | Qual número (1-6) é enviado com Ctrl em cada posição (PKM 1, PKM 2, PKM 3, PKM 4) — útil quando a ordem do time no jogo é diferente da ordem das posições. Clicar no botão abre um seletor com os números 1 a 6 (clicar fora ou `Esc` fecha) |
| **Full Defense** | Ativa/desativa o envio de Full Defense ao iniciar |
| **Hotkey Ligar/Desligar** | Tecla para ativar/desativar o macro |

> **Exemplo:** Pokémon Inicial = 2, tecla da posição 2 = 4, tecla da posição 1 = 3, tempos PKM2 = 10s, PKM1 = 6s.  
> O macro vai: Ctrl+4 → 10s → Ctrl+3 → 6s → fim.

---

### Rotação

**O que faz:** Troca de pokémon com **uma tecla só**, seguindo uma ordem salva. Cada aperto da **Tecla Macro** envia o `Ctrl+N` do passo atual e avança para o próximo. O ícone da Rotação na HUD mostra o número do **próximo** `Ctrl+N` quando ela está ligada. Guia completo: [docs/06-rotacao.md](docs/06-rotacao.md).

**Como funciona:**
1. Dois formatos: **2 × 4** (2 rotações de 4 pokémons, padrão `1-2-3-4 | 1-2-5-6`) ou **3 × 3** (3 rotações de 3, padrão `1-2-3 | 1-4-5 | 1-—-6`). As rotações seguem uma depois da outra, voltando ao início depois da última. Cada formato guarda sua própria configuração.
2. Passos vazios (`—`) são pulados — ex.: o 2º passo da 3ª rotação no 3 × 3 (o pokémon repetido) vem vazio; com um `Ctrl+N` nele, a repetição passa a sair.
3. Ligar a Rotação sempre começa do início; a **Tecla Reiniciar** faz o mesmo no meio do jogo. Por padrão o macro **pula o 1º passo de todas as rotações** (você puxa esse pokémon à mão no começo de cada rotação): no 2 × 4 os apertos enviam `2-3-4 | 2-5-6`, no 3 × 3 `2-3 | 4-5 | 6`, e voltam para o `2`.
4. Cada aperto **interrompe o combo em andamento**, para as skills restantes não saírem no pokémon que acabou de entrar.
5. **Combo depois da troca (opcional, por passo):** cada passo pode soltar o **Combo 1** (config do Combo Principal) ou o **Combo 2** (config do Combo Secundário) logo depois do `Ctrl+N`, após a **Espera antes do combo**. Apertar a Tecla Macro de novo no meio do combo para ele e já faz a próxima troca. Cada passo também pode **pausar o combo** depois de uma tecla (ex.: `F2`) por 500 a 3000 ms, para você mover o pokémon — com a contagem do tempo na tela — e então soltar o resto.
6. **Pokestop (opcional, por passo):** com o `STOP` ligado num passo, o macro aperta a **Tecla Pokestop** depois do `Ctrl+N`, passada a **Espera antes do Pokestop** (padrão 0,4 s — tempo do jogo processar a troca) — antes do combo pós-troca, se houver.
7. **Elixir / Revive (passo `E/R`, opcional):** um passo pode ser `E/R` em vez de um `Ctrl+N` — ex.: o 2º da 3ª rotação no 3 × 3, que fica `1 → E/R → 6`. Ele alterna a cada volta da sequência, sempre no pokémon de antes dele (o 1º): na 1ª volta (e 3ª, 5ª...) é o **Elixir de Ataque**, usado automaticamente quando você aperta a tecla do **Combo Principal/Secundário** nesse pokémon, antes das skills; na 2ª volta (e 4ª, 6ª...) é o **Revive**, feito pela Tecla Macro da Rotação (depois dele, o combo e o Pokestop do passo, se marcados). Cada um pode ser `MACRO` ou `MÃO` (o macro pula aquela volta).

#### Opções de Configuração

| Campo | O que configura |
|-------|----------------|
| **Tecla Macro** | Tecla que envia o próximo pokémon da rotação |
| **Ligar/Desligar** | Tecla para ativar/desativar o macro |
| **Tecla Reiniciar** | Volta a rotação ao início (só com a Rotação ligada) |
| **Tecla Pokestop** | Tecla de Pokestop do jogo (a mesma das Configurações Gerais) |
| **Rotações** | Formato `2 × 4` ou `3 × 3` — a tela mostra um cartão por rotação |
| **1º Pokémon** | `PULAR` (padrão): o 1º passo das rotações nunca é enviado (puxado à mão). `SOLTAR`: o 1º passo sai normalmente |
| **Cartões das rotações** | O `Ctrl+N` de cada passo. Clicar num passo abre um seletor com `1` a `6`, `E/R` (elixir/revive, do 2º passo em diante) e `—` (vazio); clicar fora ou `Esc` fecha. Mexer em um passo reinicia a rotação. No canto de cada cartão, `ATUAL` marca a rotação do próximo aperto e `COMEÇAR AQUI` pula para o começo de outra (ex.: depois de fazer uma rotação à mão). Na rotação com `E/R`, o chip também pergunta se a vez é do `ELIXIR` ou do `REVIVE` |
| **Combo depois da troca** | 2ª linha de cada cartão: `—` (nenhum), `COMBO 1` ou `COMBO 2` — o combo solto logo depois de trocar para aquele passo. Não reinicia a rotação |
| **Pokestop** | 3ª linha de cada cartão: `STOP` (aperta a Tecla Pokestop logo depois da troca, antes do combo) ou `SEM STOP` (padrão). Clique para alternar |
| **Pausa no combo** | 4ª linha de cada cartão: `—` (sem pausa) ou, ex., `F4 · 1500` — o combo pós-troca para depois do `F4` por 1500 ms (aviso com a contagem na tela) e só então solta o resto. Clique para escolher a tecla e o tempo (500 a 3000 ms). Não reinicia a rotação |
| **Stun** | Última linha de cada cartão: `SEM STUN` ou, ex., `STUN F6` — quando o combo pós-troca daquele passo envia o `F6`, aparece a contagem de 6 s do stun (no combo da Rotação vale este chip, não a opção da tela do combo) |
| **Contagem da pausa** / **Posição** | Tamanho da contagem da pausa (`NORMAL`, número grande, ou `COMPACTA`) e onde ela aparece: clique em **Posição** para abrir uma prévia e arrastá-la pela tela (botão direito = volta ao centro); clique de novo para fechar |
| **Tecla Elixir** / **Elixir** | *(só com um passo `E/R`)* A hotkey do Elixir de Ataque no jogo (aceita Ctrl/Alt/Shift + tecla ou botão do mouse, ex.: `CTRL + XBUTTON2`), e se ele é usado pelo `MACRO` ou à `MÃO` |
| **Espera depois do elixir** | *(só com um passo `E/R`)* Tempo (0–1500 ms, padrão 300) entre a Tecla Elixir e a 1ª skill do combo |
| **Revive** | *(só com um passo `E/R`)* Se o revive é feito pelo `MACRO` (com a posição, hotkey e delay da tela do Revive) ou à `MÃO` |
| **Espera antes do Pokestop** | *(só com algum passo em `STOP`)* Tempo (0–1500 ms, padrão 400) entre o `Ctrl+N` e a Tecla Pokestop — logo depois da troca, o jogo ignora |
| **Espera antes do combo** | Tempo (0–2000 ms, padrão 500) entre a troca e o combo, para o pokémon já estar fora |

---

## Configurações Gerais

Acessado pelo botão **⚙** na barra da HUD (ao lado do ✕, visível com o mouse sobre a barra).  
Estas configurações são **globais** — afetam todos os macros do sistema.

---

### 1. Usar Prefixo [F] nas Teclas

Define como as teclas do combo são enviadas ao jogo.

| Opção | Teclas enviadas | Quando usar |
|-------|----------------|-------------|
| **SIM (F1..F9)** | `F1`, `F2`, `F3`... | Quando as habilidades estão mapeadas nas teclas F |
| **NÃO (1..9)** | `1`, `2`, `3`... | Quando as habilidades estão mapeadas nos números |

> **Exemplo:** Botão Inicial `3`, Botão Final `6`:  
> - Com prefixo F: envia `F3`, `F4`, `F5`, `F6`  
> - Sem prefixo F: envia `3`, `4`, `5`, `6`

---

### 2. Modo Legado (Revive)

Altera o comportamento dos macros de **Revive** e **Combo Revive**.

| Modo | Comportamento | Quando usar |
|------|--------------|-------------|
| **INATIVO** (padrão) | Usa `Ctrl+1` para selecionar o slot | Versões mais recentes do jogo |
| **ATIVO** | Usa clique direito do mouse no alvo | Versões mais antigas do jogo |

---

### 3. Tecla Full Attack (Global)

Define a tecla enviada **antes** de iniciar qualquer combo (quando Full Attack está ativado na configuração do combo).

- Compartilhada entre Combo Principal, Combo Secundário e Combo Revive.
- Cada combo tem seu próprio interruptor ATIVAR/DESATIVAR nas configurações individuais.

---

### 4. Tecla Full Defense (Global)

Define a tecla enviada **após** o término de qualquer combo ou ao iniciar o Cooldown (quando Full Defense está ativado).

- Compartilhada entre todos os macros que suportam Full Defense.

---

### 5. Tecla de Pânico

Uma tecla que **desliga todos os macros de uma vez** e interrompe o que estiver rodando (combo, cooldown). Só funciona com o jogo em foco.

---

### 6. Tecla Pokestop (Rotação)

Tecla de Pokestop do jogo. A **Rotação** a aperta logo depois de soltar o pokémon (e antes do combo pós-troca) nos passos com `STOP` ligado. É a mesma tecla do campo **Tecla Pokestop** da tela da Rotação — dá para mudar em qualquer uma das duas.

---

### 7. Moomoo Milk (contagem do cooldown)

Mostra na tela a contagem de **30 segundos** do cooldown do Moomoo Milk, a partir do momento em que você aperta a tecla do item no jogo.

| Opção | Descrição |
|-------|-----------|
| **Mostrar na tela** | `SIM` liga a contagem (padrão `NÃO`) |
| **Tecla do item** | A tecla que você usa no jogo para o Moomoo Milk (ex.: `V`, `Ctrl + V`, botão lateral do mouse). Não pode ser a mesma de um macro |
| **Contagem** | `NORMAL` (segundos sobre o ícone do item) ou `COMPACTA` (só os segundos) |
| **Posição** | Abre uma prévia para arrastar a contagem; botão direito volta para o centro |
| **Aparecer nos últimos** | 1–30 s (padrão 30 = o tempo todo). Com `10 s`, a contagem roda os 30 s escondida e só aparece quando faltam 10 |

- O app **não envia nada**: a tecla continua chegando ao jogo, ele só escuta. Só conta com o jogo em foco, e a combinação tem que ser exata (`V` não conta `Shift + V`).
- Apertar de novo durante a contagem não faz nada. No fim, pisca **PRONTO** em verde e some.
- Funciona com os macros ligados ou não; a Tecla de Pânico não apaga a contagem.

---

### 8. Atualizações

Cartão no fim da tela, com a versão instalada e dois botões:

- **VERIFICAR** — consulta a última versão publicada no GitHub. Só acontece quando você clica.
- **ATUALIZAR** — fica apagado até a verificação achar uma versão nova. Ao clicar, baixa a versão, substitui os arquivos e reinicia o macro sozinho. Seu `config.ini` e o `revive_dedo.bmp` são mantidos.
- Cada tentativa fica registrada em **`atualizacao.log`**, na pasta do macro. Se der erro, mande esse arquivo: ele mostra onde e por que falhou.

Detalhes e mensagens de erro: [guia de Configurações Gerais](docs/07-configuracoes-gerais.md#passo-10--atualizações).

---

## Sistema de Hotkeys

### Tipos de hotkey

O sistema possui dois tipos distintos de hotkey para cada macro:

| Tipo | Função | Restrição |
|------|--------|-----------|
| **Tecla do Macro** | Executa o macro quando pressionada | Só funciona com o jogo em foco e macro ativado |
| **Hotkey Ligar/Desligar** | Ativa ou desativa o macro | Só funciona com o jogo em foco |

> ⚠️ **Todas as hotkeys** — tanto de execução quanto de ligar/desligar — **só funcionam quando o jogo está em foco**. Isso evita acionamentos acidentais ao usar outras janelas.

### Teclas suportadas

Ao pressionar **▶ DEFINIR** em qualquer campo de tecla, o sistema aguarda você pressionar:

- Qualquer tecla do teclado (letras, números, F1-F12, etc.)
- Botões extras do mouse: **XButton1**, **XButton2**, **MButton**

> ⚠️ **LButton** e **RButton** são recusados na captura — virariam hotkey e o clique normal deixaria de chegar ao jogo.

### Prevenção de conflitos

O sistema possui proteção avançada contra conflito de hotkeys:

- **Tecla já usada:** ao definir uma hotkey (tecla do macro, ligar/desligar, reiniciar rotação, pânico ou Moomoo Milk) que já pertence a outra, o sistema avisa e não salva. A única exceção é a tecla do macro dos três combos e do Revive, que pode ser a mesma — macros com a mesma tecla não ficam ligados juntos (ligar um desliga o outro).
- **Limpar uma tecla:** passe o mouse sobre o cartão de uma tecla definida e clique no **✕** do canto direito — ela volta a `—` (sem tecla) na hora, e a tecla antiga volta a chegar normal ao jogo. Vale para todos os cartões de tecla, menos Botão Inicial/Final dos combos.
- **Mesma tecla no macro e no jogo:** Se a Tecla do Macro for a mesma que uma ação do jogo (ex: `F3` é hotkey e primeira habilidade do combo), o sistema usa supressão de input — a tecla não é enviada ao jogo duas vezes.
- **Re-entrada bloqueada:** Enquanto um combo está em execução, apertar a tecla de qualquer combo é ignorado — não interrompe nem inicia outro combo por cima.
- **Revive e Rotação interrompem o Combo:** Pressionar a tecla do Revive, do Combo Revive ou da Rotação durante a execução de um combo **interrompe o combo imediatamente** e executa o revive / a troca de pokémon.
- **Cancelamento do Cooldown:** Pressionar a hotkey do Cooldown durante a execução cancela o macro imediatamente.

### Botão Reset (↺)

Cada tela de configuração possui um botão **↺** vermelho no canto superior direito.  
Ao confirmar, **apaga todas as configurações** daquele macro e retorna tudo para `—` (sem tecla)/padrão.

> Use com cuidado — esta ação não pode ser desfeita.

---

## Perguntas Frequentes

**O macro não está funcionando. O que verificar?**

1. Verifique se o macro está **ativado** (ícone com anel/brilho de destaque na barra da HUD).
2. Verifique se a janela do jogo está em **foco** (em primeiro plano).
3. Verifique se a **Tecla do Macro** está configurada (não deve estar como `—`).
4. Verifique se o processo do jogo é `pxgme.exe` — o sistema monitora especificamente este processo.
5. Se o jogo roda **como administrador**, o macro também precisa rodar assim (o Windows bloqueia as teclas enviadas por um programa sem privilégio). O macro detecta isso sozinho e oferece reiniciar como administrador.

---

**As teclas do combo não estão chegando no jogo.**

- Tente aumentar o **Delay Entre Teclas** na configuração de qualquer combo (vale para todos).
- Verifique se a opção **Prefixo [F]** está correta para o seu jogo.

---

**O revive não está funcionando corretamente.**

- Verifique se a **Posição do Clique** está correta (clique exatamente sobre o Pokémon).
- Aumente o **Delay entre Cliques** na configuração do Revive.
- Tente alternar o **Modo Legado** nas Configurações Gerais.

---

**O Combo Revive executa o revive mas não executa o combo.**

- Aumente o **Delay Após Revive** na configuração do Combo Revive (tente 1000ms ou mais).
- Verifique se o **Botão Inicial** e **Botão Final** estão configurados.

---

**A interface sumiu da tela.**

- Pressione **Ctrl+F12** para reabrir.
- Se a posição foi salva fora da tela (monitor desconectado), delete a seção `[MiniMenu]` do arquivo `config.ini` com um editor de texto.

---

**Posso usar o sistema em outro jogo?**

O sistema está configurado para detectar a janela `pxgme.exe`. Para usar em outro jogo, edite a linha no arquivo `macros\hotkeys.ahk`:
```autohotkey
JanelaAtiva() => WinActive("ahk_exe pxgme.exe")
```
Substitua `pxgme.exe` pelo nome do executável do seu jogo.

---

*Documentação gerada para PokéMacro v1.0 — AutoHotkey v2.0*

---

## 🚀 Iniciar Automaticamente com o Windows

Para que o PokéMacro abra automaticamente toda vez que o computador ligar, siga um dos métodos abaixo:

---

### Método 1 — Pasta de Inicialização (Recomendado)

Este é o método mais simples e não requer permissões de administrador.

1. Pressione **Win + R** para abrir o menu Executar.
2. Digite `shell:startup` e pressione **Enter**.
3. Uma pasta do Windows Explorer será aberta — esta é a **pasta de inicialização automática**.
4. Volte até a pasta onde está o `pokemacro.ahk` do PokéMacro.
5. Segure **Ctrl + Shift** e **arraste** o arquivo `pokemacro.ahk` para a pasta de inicialização.  
   *(Isso cria um atalho — não mova o arquivo original)*
6. Pronto. Na próxima vez que o Windows iniciar, o PokéMacro abrirá automaticamente.

> 💡 **Dica:** Para verificar se funcionou, pressione **Win + R**, digite `shell:startup` e confirme que o atalho do `pokemacro.ahk` está lá.

---

### Método 2 — Agendador de Tarefas (Mais confiável)

Recomendado se o Método 1 não funcionar ou se você quiser que o macro inicie com permissões de administrador.

1. Pressione **Win + R**, digite `taskschd.msc` e pressione **Enter**.
2. No painel direito, clique em **Criar Tarefa Básica...**.
3. Dê um nome como `PokéMacro` e clique em **Avançar**.
4. Em **Gatilho**, selecione **Ao fazer logon** e clique em **Avançar**.
5. Em **Ação**, selecione **Iniciar um programa** e clique em **Avançar**.
6. Clique em **Procurar** e selecione o arquivo `pokemacro.ahk` na pasta do PokéMacro.
7. No campo **Iniciar em**, coloque o caminho completo da pasta do PokéMacro  
   *(ex: `C:\Users\SeuUsuario\Documents\macro_modular`)*
8. Clique em **Avançar** e depois em **Concluir**.

> ✅ Com este método o macro inicia mesmo que o atalho da pasta de inicialização seja ignorado pelo Windows.

---

### Removendo a inicialização automática

**Método 1:** Abra `shell:startup` pelo Win+R e delete o atalho do `pokemacro.ahk`.

**Método 2:** Abra o Agendador de Tarefas (`taskschd.msc`), localize a tarefa `PokéMacro` na lista, clique com o botão direito e selecione **Excluir**.

---

*Documentação gerada para PokéMacro v1.0 — AutoHotkey v2.0*
