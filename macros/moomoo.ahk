; =====================================================
; macros\moomoo.ahk — Contagem do cooldown do Moomoo Milk
; =====================================================
;
; Não é um macro: não envia nada ao jogo. A tecla Geral/teclaMoomoo (com
; Ctrl/Alt/Shift ou botão lateral do mouse, se o jogador usa assim no jogo)
; é registrada com "~" em AtualizarHotkeyCombo (macros\hotkeys.ahk) —
; continua chegando ao jogo, o app só escuta. Só conta com o jogo em foco
; e Geral/moomooAtivo = true; a combinação tem que bater exatamente (V não
; conta Shift+V, que no jogo pode ser outra hotkey).
;
; Ao apertar, conta MOOMOO_MS e mostra a contagem "moomoo" (lib\hint.ahk)
; em segundos inteiros só nos últimos GetMoomooMostrar() s; no fim pisca "PRONTO" verde por MOOMOO_PRONTO_MS e
; some. Apertar de novo durante a contagem é ignorado (no jogo o item
; também não é usado). A tecla de pânico não mexe nela — o cooldown é real
; no jogo; desligar a opção na tela de Configurações Gerais some com ela.

global MOOMOO_MS := 30000
global MOOMOO_PRONTO_MS := 1000
global _moomooFim := 0

GetMoomooAtivo() {
    return CfgLer("Geral", "moomooAtivo", "false") = "true"
}

; Critério da hotkey (ver AtualizarHotkeyCombo).
_CriterioMoomoo(*) {
    return JogoAtivo() && GetMoomooAtivo()
}

MoomooUsado(*) {
    global _moomooFim
    if (_moomooFim && A_TickCount < _moomooFim)
        return   ; ainda em cooldown: o jogo também ignora
    _moomooFim := A_TickCount + MOOMOO_MS
    _MoomooTick()
    SetTimer(_MoomooTick, 200)
}

; Quantos segundos antes do fim a contagem aparece (Geral/moomooMostrar,
; 1–30; 30 = o tempo todo). Antes disso ela roda escondida — apertar a
; tecla continua sendo ignorado e o PRONTO aparece no fim do mesmo jeito.
GetMoomooMostrar() {
    v := CfgLer("Geral", "moomooMostrar", MOOMOO_MS // 1000)
    return IsInteger(v) ? Max(1, Min(MOOMOO_MS // 1000, Integer(v))) : MOOMOO_MS // 1000
}

_MoomooTick() {
    global _moomooFim
    resta := _moomooFim - A_TickCount
    if (resta <= 0) {
        SetTimer(_MoomooTick, 0)
        _moomooFim := 0
        MostrarContador("moomoo", 0, MOOMOO_PRONTO_MS, false, true)   ; fecha sozinho
        return
    }
    ; "<=" com o valor em ms: em 10 s, aparece já mostrando "10s"
    if (resta <= GetMoomooMostrar() * 1000)
        MostrarContador("moomoo", resta, resta + 1000)
    else
        FecharContador("moomoo")   ; o slider pode ter mudado no meio
}

; Para e some com a contagem (opção desligada na tela de config).
MoomooParar() {
    global _moomooFim
    SetTimer(_MoomooTick, 0)
    _moomooFim := 0
    FecharContador("moomoo")
}
