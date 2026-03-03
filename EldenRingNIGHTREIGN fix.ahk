#SingleInstance Force
#UseHook
SendMode Input
SetKeyDelay -1, -1

#IfWinActive ahk_exe nightreign.exe

; Fully ignore Shift+Tab so Steam sees it
$Tab::
if GetKeyState("Shift", "P") {
    SendInput {Blind}{Tab}  ; Let Steam handle it — no override
    return
}
if GetKeyState("Alt", "P") {
    SendInput {Blind}{Tab}  ; Let Alt+Tab work normally
    return
}
; Otherwise, remap Tab to M
SendInput {sc032 down}
Sleep 30
SendInput {sc032 up}
return

#IfWinActive