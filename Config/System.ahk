
DllCall("SetThreadDpiAwarenessContext", "Ptr", -3, "Ptr")

Screens := {} ;所有屏幕相关信息
Screen  := {} ;主窗口
Screen0 := {} ;副窗口
Screen1 := {} ;主窗口
Screen2 := {} ;副窗口

Screens.Count   := MonitorGetCount()

Screens.Primary := MonitorGetPrimary()

Loop ( Screens.Count )
{
    screen       := {}
    screen.id    := A_Index
    screen.index := A_Index
    MonitorGet(A_Index, &Left, &Top, &Right, &Bottom)
    screen.x     := Left
    screen.y     := Top
    screen.w     := Right  - Left
    screen.h     := Bottom - Top
    screen.dpi   := 1
    screen.name  := MonitorGetName(A_Index)
    screen.name  := StrReplace(screen.name, "\\.\", "")
    Screens.%A_Index% := screen
    OutputDebug "> Screen " A_Index " " screen.w "x" screen.h " " screen.name
}

Screen := Screens.%Screens.Primary%

OutputDebug "> Screen X " screen.w "x" screen.h " " screen.name


; 补全设置
If ( Screens.Count == 1 )
{
    Screen0 := Screens.1
    Screen1 := Screens.1
    Screen2 := Screens.1
}

If ( Screens.Count >= 2 )
{
    Loop ( Screens.Count ) {
        index := A_Index
        if ( Screens.%index%.w == 2560 ) {
            Screen1 := Screens.%index%
        } else if ( Screens.%index%.w == 1080 ) {
            Screen0 := Screens.%index%
            Screen2 := Screens.%index%
        }
    }
    Screens.1 := Screen1
    Screens.2 := Screen2
}


; 任务栏信息
Taskbar :=
{
    x : 0 ,
    y : 0 ,
    w : 0 ,
    h : 0
}

Try {
    rule := "ahk_exe Explorer.EXE ahk_class Shell_TrayWnd"
    WinGetPos(&x, &y, &w, &h, rule)
    Taskbar.x := x
    Taskbar.y := y
    Taskbar.w := w
    Taskbar.h := h
}
