#Requires AutoHotkey v2.0
DllCall("SetThreadDpiAwarenessContext", "ptr", -4, "ptr")

; ═══ Hotkeys ═══════════════════════════════════════════
!+1::MoveWindowToMonitor(1)
!+2::MoveWindowToMonitor(2)

SC029 & 1::MoveMouseToCenterOfMonitor(1)
SC029 & 2::MoveMouseToCenterOfMonitor(2)
SC029 & w::TileOnCurrentMonitor(3)
$SC029::Send "{SC029}"

Capslock::Send "{Ctrl Down}{Shift Down}"
Capslock Up::Send "{Ctrl Up}{Shift Up}"

; ═══ FP primitives ═════════════════════════════════════
Each(arr, f) {                      ; forEach: apply f to all
    for v in arr
        f(v)
}

Keep(arr, pred) {                   ; filter -> new array
    out := []
    for v in arr
        if pred(v)
            out.Push(v)
    return out
}

; Higher-order combinator: run f() while hwnd is in normal`
; state, then re-maximize if it was maximized
WithRestorableWindow(hwnd, f) {
    state := WinGetMinMax(hwnd)
    if (state != 0) {
        WinRestore(hwnd)
        Sleep(50)
    }
    f()
    if (state = 1)
        WinMaximize(hwnd)
}

; ═══ Pure geometry (no side effects) ═══════════════════
PointInRect(x, y, r) => x >= r[1] && x < r[3] && y >= r[2] && y < r[4]

MonitorRect(n, work := false) {     ; -> [l, t, r, b] or 0
    ok := work ? MonitorGetWorkArea(n, &l, &t, &r, &b) : MonitorGet(n, &l, &t, &r, &b)
    return ok ? [l, t, r, b] : 0
}

MonitorFromPoint(x, y) {
    Loop MonitorGetCount()
        if PointInRect(x, y, MonitorRect(A_Index))
            return A_Index
    return MonitorGetPrimary()
}

MonitorFromWindow(hwnd) {
    WinGetPos(&x, &y, &w, &h, hwnd)
    return MonitorFromPoint(x + w // 2, y + h // 2)
}

; ═══ Features (declarative, one-liner pipelines) ═══════
MoveMouseToCenterOfMonitor(n) {
    if (m := MonitorRect(n))
        DllCall("SetCursorPos", "int", (m[1] + m[3]) // 2, "int", (m[2] + m[4]) // 2)
}

MoveWindowToMonitor(n) {
    if !(hwnd := WinExist("A")) || !(m := MonitorRect(n, true))
        return
    WithRestorableWindow(hwnd, () => (
        WinGetPos(&x, &y, &w, &h, hwnd),
        WinMove(m[1] + (m[3] - m[1] - w) // 2,
                m[2] + (m[4] - m[2] - h) // 2, w, h, hwnd)
    ))
}

TileOnCurrentMonitor(pct) {
    if !(hwnd := WinExist("A"))
        return
    mon := MonitorFromWindow(hwnd)          ; detect BEFORE restore
    m := MonitorRect(mon, true)
    mx := Round((m[3] - m[1]) * pct / 100)
    my := Round((m[4] - m[2]) * pct / 100)
    Each(WindowsOnMonitor(mon, hwnd), WinMinimize)
    WithRestorableWindow(hwnd, () =>
        WinMove(m[1] + mx, m[2] + my, m[3] - m[1] - 2 * mx, m[4] - m[2] - 2 * my, hwnd))
}

; ═══ Window query as a filter pipeline ═════════════════
SHELL_CLASSES := ["Shell_TrayWnd", "Progman", "WorkerW"]

WindowsOnMonitor(mon, except := 0) {
    m := MonitorRect(mon)
    return Keep(WinGetList(), hwnd => (hwnd != except
        && DllCall("IsWindowVisible", "ptr", hwnd)
        && WinGetTitle(hwnd) != ""
        && !SHELL_CLASSES.Has(WinGetClass(hwnd))
        && CenterOn(m, hwnd)))
}

CenterOn(m, hwnd) {                 ; is window center inside rect m?
    try WinGetPos(&x, &y, &w, &h, hwnd)
    catch
        return false
    return PointInRect(x + w // 2, y + h // 2, m)
}