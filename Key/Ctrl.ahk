
#Include *i Ctrl.Private.ahk

 >^q::Return
 >^w::Return
 >^e::Run EXE("Everything")
 >^r::Run EXE("FFRenamePro")
 >^t::Run EXE("Telegram")
 >^y::Return
 >^u::Return
 >^i::Return
 >^o::Return
 >^p::Run EXE("PotPlayer")

 >^a::Return
 >^s::Return
 >^d::Run EXE("DuplicateCleaner")
 >^f::Run EXE("FreeFileSync")
 >^g::Return
 >^h::Run AHK " " AhkSpy
 >^j::Return
 >^k::KeyHistory()
 >^l::Return

 >^z::Return
 >^x::Return
 >^c::Return
 >^v::Return
 >^b::Return
 >^n::Return
  ^m::Run EXE("Music")

 >^0::Return
 >^-::Run EXE("Notepad3")
 >^=::Run PSLMini LN("Script\Software") "VSCode.ps1 --profile #Temp ", Disk.Temp, "Hide"

 >^[::Run EXE("FDM")
 >^]::Run EXE("qBittorrent")
 >^\::Run EXE("NeeView") " --folderlist=" Folders.Temp

   >^`;::Run "::{645FF040-5081-101B-9F08-00AA002F954E}::" ;回收站
    >^'::Run "::{20D04FE0-3AEA-1069-A2D8-08002B30309D}::" ;我的电脑
>^Enter::Run EXE("Arke")

 >^,::Return
 >^.::Return
 >^/::Run EXE("Vpn")

  >^Up:: MoveWindowOffset(   0 , -10 )
>^Down:: MoveWindowOffset(   0 , +10 )
>^Left:: MoveWindowOffset( -10 ,   0 )
>^Right::MoveWindowOffset( +10 ,   0 )

>^Esc::Run "TaskMgr" ;任务管理器

>^Tab::Return

>^Space::Run WTBase

>^BackSpace::Run EXE("Argus")

>^Insert:: Run Disk.Software
>^Delete:: Run Disk.Data
>^AppsKey::VSCodeRun(LN("Config") "Windows.code-workspace")

>^CapsLock::Run EXE("DeepSeek")

RCtrl & RShift::Run PSLMini LN("Script\Software") "Chrome.ps1",        Disk.Temp, "Hide"
RCtrl & LShift::Run PSLMini LN("Script\Software") "ChromeDefault.ps1", Disk.Temp, "Hide"

RCtrl & RWin::
{
    Arg.rctrl_click := -1
    SendLevel 1
    Send "{Help}"
    SendLevel 0
}
RCtrl & RAlt::
{
    Arg.rctrl_click := -1
    SendLevel 1
    Send "{Pause}"
    SendLevel 0
}


Arg.ctrl_show    := False
Arg.ctrl_content := ""

~RCtrl Up::
{
    if ( GetKeyState("CapsLock", "P") )
        return
    if ( Arg.rctrl_click == -1 ) {
        Arg.rctrl_click := 0
        return
    }
    if ( Arg.rctrl_click > 0 ) {
        Arg.rctrl_click += 1
        return
    }
    Arg.rctrl_click := 1
    SetTimer(CtrlTimer, -500)
}

CtrlTimer()
{
    if ( Arg.rctrl_click == 1 ) {
        if ( CheckWindowActive("Maye") )
            Send "{Esc}"
        Arg.rctrl_click := 0
    } else if ( Arg.rctrl_click == 2 ) {
        Run EXE("Maye")
    }
    Arg.rctrl_click := 0
}
