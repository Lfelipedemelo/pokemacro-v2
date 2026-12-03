; =====================================================
; ui\config_geral.ahk — Configurações Gerais (GDI+)
; =====================================================

GetUsarPrefixoF() {
    return CfgLer("Geral", "usarPrefixoF", "true")
}

GetModoLegado() {
    return CfgLer("Geral", "modoLegado", "false")
}

; Orientação da barra de ícones da HUD — "horizontal" (padrão, ícones
; lado a lado) ou "vertical" (ícones empilhados numa coluna). Lida em
; tempo real por _HudRedraw (ui\mini_menu.ahk) — barato, vem do cache
; de config em memória (lib\config.ahk).
GetHudOrientacao() {
    return CfgLer("Geral", "hudOrientacao", "horizontal")
}

; Fechar a tela fecha também a prévia da contagem do Moomoo Milk.
AbrirConfigGeral() {
    _GCfg_Abrir(288, 734, _DesenharConfigGeral, FecharPreviewContador)
}

; ── Tamanho da interface (HUD + telas de config) ──
; Mapeamento simples índice (pílula de 3 opções) <-> nome salvo no INI.
_ConfigGeral_EscalaIdx(nome) {
    switch nome {
        case "pequeno": return 1
        case "grande":  return 3
        default:        return 2
    }
}

_ConfigGeral_EscalaNome(idx) {
    switch idx {
        case 1:  return "pequeno"
        case 3:  return "grande"
        default: return "normal"
    }
}

; ── Macros que podem ser exibidos/ocultados na HUD (Ctrl+F12) ──
; Mesma seção/chave "showInMini" usada pelo toggle "EXIBIR NO MINI MENU"
; de cada tela de macro (_GCfg_ShowInMini em lib\gdip_config.ahk) — este
; painel só dá um lugar único para ver e mexer em todos de uma vez.
_ConfigGeral_MacrosVisiveis() {
    return [
        Map("secao", "comboPrincipal",  "label", "COMBO PRINCIPAL"),
        Map("secao", "comboSecundario", "label", "COMBO SECUNDÁRIO"),
        Map("secao", "Revive",          "label", "REVIVER"),
        Map("secao", "comboRevive",     "label", "COMBO REVIVE"),
        Map("secao", "Cooldown",        "label", "COOLDOWN"),
        Map("secao", "Rotacao",         "label", "ROTAÇÃO"),
    ]
}

; Cartão de alternância "exibir na HUD" para um macro específico. idBase
; inclui a seção para não colidir com o hover dos outros cartões da
; lista (todos usariam "showmini" se reaproveitassem _GCfg_ShowInMini).
_GCfg_VisibilidadeItem(g, boxes, x, y, w, secao, label, hoverId) {
    atual := GetShowInMini(secao)
    return _GCfg_Toggle(g, boxes, "vis_" secao, x, y, w, label, "SIM", "NÃO", atual,
        (*) => (SalvarCfg(secao, "showInMini", "true"),  _RecriarMini(), _GCfg_Redraw()),
        (*) => (SalvarCfg(secao, "showInMini", "false"), _RecriarMini(), _GCfg_Redraw()), hoverId)
}

; Cartão de atualização: status na linha de cima e dois botões embaixo.
; "VERIFICAR" consulta o GitHub; "ATUALIZAR" só fica clicável depois que
; a verificação achou uma versão nova (ver lib\atualizacao.ahk).
_ConfigGeral_CartaoAtualizacao(g, boxes, x, y, w, hoverId) {
    ch := 44
    cardBrush := Gdip_BrushSolid(Gdip_Argb(255, T()["BG2"]))
    Gdip_FillRoundRect(g, cardBrush, x, y, w, ch, 8)
    Gdip_DeleteBrush(cardBrush)

    st := AtualizacaoStatus()
    switch st.tipo {
        case "erro":     corSt := "0xff8484"
        case "nova":     corSt := "0x4ade80"   ; verde: versão nova encontrada
        case "destaque": corSt := T()["ACCENT2"]
        default:         corSt := T()["MUTED"]
    }
    Gdip_DrawText(g, st.texto, 9, true, Gdip_Argb(255, corSt), x + 8, y + 5, w - 16, 14, false)

    btnY := y + 21, btnH := 17, gap := 6
    btnW := (w - 16 - gap) // 2
    bxVer := x + 8, bxAtu := bxVer + btnW + gap

    ocupado := AtualizacaoOcupada()
    hovVer := !ocupado && (hoverId = "upd_verificar")
    br := Gdip_BrushSolid(Gdip_Argb(255, hovVer ? T()["BG3"] : T()["BG"]))
    Gdip_FillRoundRect(g, br, bxVer, btnY, btnW, btnH, 5)
    Gdip_DeleteBrush(br)
    Gdip_DrawText(g, "VERIFICAR", 9, true, Gdip_Argb(ocupado ? 90 : 255, hovVer ? T()["TEXT"] : T()["MUTED"]),
        bxVer, btnY, btnW, btnH, true)
    if (!ocupado)
        boxes.Push({ id: "upd_verificar", x: bxVer, y: btnY, w: btnW, h: btnH, onClick: VerificarAtualizacao })

    ; Desabilitado: fundo apagado, texto transparente e sem área de clique.
    pode := AtualizacaoPodeInstalar()
    hovAtu := pode && (hoverId = "upd_atualizar")
    br := Gdip_BrushSolid(Gdip_Argb(255, pode ? (hovAtu ? T()["ACCENT"] : T()["ACCENT2"]) : T()["BG"]))
    Gdip_FillRoundRect(g, br, bxAtu, btnY, btnW, btnH, 5)
    Gdip_DeleteBrush(br)
    Gdip_DrawText(g, "ATUALIZAR", 9, true, Gdip_Argb(pode ? 255 : 70, pode ? T()["TEXT"] : T()["MUTED"]),
        bxAtu, btnY, btnW, btnH, true)
    if (pode)
        boxes.Push({ id: "upd_atualizar", x: bxAtu, y: btnY, w: btnW, h: btnH, onClick: InstalarAtualizacao })

    return ch
}

_DesenharConfigGeral(g, w, h, hoverId) {
    boxes := []

    Gdip_SetClipRoundRect(g, 0, 0, w, h, 14)
    bodyBrush := Gdip_BrushSolid(Gdip_Argb(255, T()["BG"]))
    Gdip_FillRect(g, bodyBrush, 0, 0, w, h)
    Gdip_DeleteBrush(bodyBrush)

    hH := _GCfg_Header(g, boxes, w, "CONFIGURAÇÕES GERAIS", T()["ACCENT2"], 0, (*) => _GCfg_Fechar(), hoverId)

    pad  := 14
    colW := (w - pad*2 - 10) // 2
    col2 := pad + colW + 10
    y := hH + 10

    usarF := GetUsarPrefixoF()
    _GCfg_Toggle(g, boxes, "prefF", pad, y, colW, "PREFIXO [F]", "F1..F9", "1..9", usarF = "true",
        (*) => SalvarCfg("Geral", "usarPrefixoF", "true"),
        (*) => SalvarCfg("Geral", "usarPrefixoF", "false"), hoverId)

    modoLegado := GetModoLegado()
    _GCfg_Toggle(g, boxes, "legado", col2, y, colW, "MODO LEGADO", "ATIVO", "INATIVO", modoLegado = "true",
        (*) => SalvarCfg("Geral", "modoLegado", "true"),
        (*) => SalvarCfg("Geral", "modoLegado", "false"), hoverId)
    y += 44 + 8

    ; "Normal" é o tamanho de sempre da HUD e das telas de config — ver
    ; AplicarEscalaInterface (lib\gdip_config.ahk) e _HUD_SCALE (ui\mini_menu.ahk).
    _GCfg_Segmented(g, boxes, "escala", pad, y, w - pad*2, "TAMANHO DA INTERFACE",
        ["PEQUENO", "NORMAL", "GRANDE"], _ConfigGeral_EscalaIdx(GetEscalaInterface()),
        (idx) => AplicarEscalaInterface(_ConfigGeral_EscalaNome(idx)), hoverId)
    y += 44 + 8

    orientVertical := GetHudOrientacao() = "vertical"
    _GCfg_Toggle(g, boxes, "orient", pad, y, colW, "ÍCONES DA HUD", "HORIZ.", "VERT.", !orientVertical,
        (*) => (SalvarCfg("Geral", "hudOrientacao", "horizontal"), _RecriarMini()),
        (*) => (SalvarCfg("Geral", "hudOrientacao", "vertical"), _RecriarMini()), hoverId)

    ; Tecla de pânico: desliga todos os macros e para o que estiver
    ; rodando (combo, cooldown) — ver DesligarTodosMacros.
    _GCfg_CampoTecla(g, boxes, "panico", col2, y, colW, "TECLA DE PÂNICO", "Geral", "teclaPanico",
        (*) => (CapturarCombo("Geral", "teclaPanico", 0, "TECLA DE PÂNICO"), _GCfg_Redraw()), hoverId)
    y += 44 + 8

    _GCfg_CampoTecla(g, boxes, "fa", pad, y, colW, "FULL ATTACK", "Geral", "fullAttack",
        (*) => (CapturarTecla("Geral", "fullAttack", 0, "FULL ATTACK"), _GCfg_Redraw()), hoverId)

    _GCfg_CampoTecla(g, boxes, "fd", col2, y, colW, "FULL DEFENSE", "Geral", "fullDefense",
        (*) => (CapturarTecla("Geral", "fullDefense", 0, "FULL DEFENSE"), _GCfg_Redraw()), hoverId)
    y += 44 + 8

    ; Tecla Pokestop do jogo — a Rotação a aperta logo depois de soltar o
    ; pokémon nos passos com STOP ligado. Também editável na tela da Rotação.
    _GCfg_CampoTecla(g, boxes, "pokestop", pad, y, w - pad*2, "TECLA POKESTOP (ROTAÇÃO)", "Geral", "teclaPokestop",
        (*) => (CapturarTecla("Geral", "teclaPokestop", 0, "POKESTOP"), _GCfg_Redraw()), hoverId, "POKESTOP")
    y += 44 + 8

    ; ── Moomoo Milk: contagem de 30 s na tela ao apertar a tecla do item
    ; no jogo (macros\moomoo.ahk). A tecla continua chegando ao jogo.
    Gdip_DrawText(g, "MOOMOO MILK (COOLDOWN 30s)", 9, true, Gdip_Argb(255, T()["MUTED"]), pad, y, w - pad*2, 14, false)
    y += 20
    _GCfg_Toggle(g, boxes, "moomoo", pad, y, colW, "MOSTRAR NA TELA", "SIM", "NÃO", GetMoomooAtivo(),
        (*) => SalvarCfg("Geral", "moomooAtivo", "true"),
        (*) => (SalvarCfg("Geral", "moomooAtivo", "false"), MoomooParar()), hoverId)
    _GCfg_CampoTecla(g, boxes, "moomooTecla", col2, y, colW, "TECLA DO ITEM", "Geral", "teclaMoomoo",
        (*) => (CapturarCombo("Geral", "teclaMoomoo", 0, "MOOMOO MILK"), _GCfg_Redraw()), hoverId, "MOOMOO MILK")
    y += 44 + 8
    _GCfg_Toggle(g, boxes, "moomooTam", pad, y, colW, "CONTAGEM", "NORMAL", "COMPACTA",
        CfgLer("Geral", "moomooCompacta", "false") != "true",
        (*) => (SalvarCfg("Geral", "moomooCompacta", "false"), _ContadorPrevDesenhar()),
        (*) => (SalvarCfg("Geral", "moomooCompacta", "true"), _ContadorPrevDesenhar()), hoverId)
    _GCfg_Field(g, boxes, "moomooPos", col2, y, colW, "POSIÇÃO", ContadorPosTexto("moomoo"),
        (*) => AlternarPreviewContador("moomoo"), hoverId)
    y += 44 + 8
    ; Só mostra a contagem quando faltar até este tempo (30 = sempre).
    y += _GCfg_Slider(g, boxes, "moomooMostrar", pad, y, w - pad*2, "APARECER NOS ÚLTIMOS", GetMoomooMostrar(),
        1, MOOMOO_MS // 1000, 1, "s", (v) => SalvarCfg("Geral", "moomooMostrar", v), hoverId) + 8

    Gdip_DrawText(g, "MACROS EXIBIDOS NA INTERFACE", 9, true, Gdip_Argb(255, T()["MUTED"]), pad, y, w - pad*2, 14, false)
    y += 20

    itens := _ConfigGeral_MacrosVisiveis()
    _GCfg_VisibilidadeItem(g, boxes, pad,  y, colW, itens[1]["secao"], itens[1]["label"], hoverId)
    _GCfg_VisibilidadeItem(g, boxes, col2, y, colW, itens[2]["secao"], itens[2]["label"], hoverId)
    y += 44 + 8

    _GCfg_VisibilidadeItem(g, boxes, pad,  y, colW, itens[3]["secao"], itens[3]["label"], hoverId)
    _GCfg_VisibilidadeItem(g, boxes, col2, y, colW, itens[4]["secao"], itens[4]["label"], hoverId)
    y += 44 + 8

    _GCfg_VisibilidadeItem(g, boxes, pad,  y, colW, itens[5]["secao"], itens[5]["label"], hoverId)
    _GCfg_VisibilidadeItem(g, boxes, col2, y, colW, itens[6]["secao"], itens[6]["label"], hoverId)
    y += 44 + 8

    Gdip_DrawText(g, "ATUALIZAÇÕES", 9, true, Gdip_Argb(255, T()["MUTED"]), pad, y, w - pad*2, 14, false)
    y += 20
    _ConfigGeral_CartaoAtualizacao(g, boxes, pad, y, w - pad*2, hoverId)
    y += 44

    Gdip_ResetClip(g)
    borderPen := Gdip_Pen(Gdip_Argb(255, T()["SEP"]), 1)
    Gdip_DrawRoundRect(g, borderPen, 0.5, 0.5, w - 1, h - 1, 14)
    Gdip_DeletePen(borderPen)

    return boxes
}
