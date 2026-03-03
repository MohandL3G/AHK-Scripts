#Requires AutoHotkey v2.0

:*:199903::
{
    MyGui := Gui("+AlwaysOnTop -MinimizeBox", "تذكير")
    MyGui.SetFont("s14", "Segoe UI")

    MyGui.Add("Text", "w300 Center", "لا تنسى ان تخرج واصل ايراد امس")

    MyBtn := MyGui.Add("Button", "w100 h40 x100 yp+40 Disabled", "انتظر... (2)")

    MyBtn.OnEvent("Click", (*) => ExitApp())
    MyGui.OnEvent("Close", (*) => ExitApp())

    MyGui.Show()

    Sleep 1000
    MyBtn.Text := "انتظر... (1)"
    Sleep 1000

    MyBtn.Enabled := true
    MyBtn.Opt("+Default")
    MyBtn.Text := "تم / OK"
}
