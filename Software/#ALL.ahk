
RegisterHelpInfo( "Default" , "Key\Win.help"       )
RegisterHelpInfo( "Default" , "Key\Win.Other.help" )

; 开启关闭 Windows 功能
RegisterPosition( "OptionalFeatures_NativeHWNDHost" , Position(800 , 1000) )

; 搜索
RegisterSoftware( "SearchApp" , "Search" )
RegisterSoftware( "SearchUI"  , "Search" )

; 开始菜单
RegisterSoftware( "ShellExperienceHost"     , "Start" )
RegisterSoftware( "StartMenuExperienceHost" , "Start" )
RegisterPosition( "Start" , Position(488 , 600) )

; 画图
RegisterPosition( "MsPaint" , Position(0.62 , 0.82) )

; 资源监视器
RegisterSoftware( "perfmon" , "SystemMonitor" )
RegisterPosition( "SystemMonitor" , Position(2250 , 1350) )

RegisterPosition( "Calibre" , Position(0.8 ,  0.8) )

RegisterSoftware( "哔哩哔哩"  , "BiliBili" )
RegisterPosition( "BiliBili" , Position(0.7 , 0.88) )

RegisterPosition( "DouYin" , Position(2333 , 1333) )

RegisterPosition( "PikPak" , Position(1666 , 1100) )

RegisterPosition( "Upscayl" , Position(2233 , 1357) )

RegisterPosition( "Office Tool Plus" , Position(1900 , 1100) )

RegisterPosition( "Python__Anaconda" , Position(2666, 1666) )

RegisterPosition( "Thunder"             , Position(0.7 , 0.8) )
RegisterPosition( "Thunder__新建任务面板" , Position(0.3 , 0.4) )

RegisterPosition( "OneCommander" , Position(-9 , -9) )

RegisterSoftware("antimicrox" , "AntiMicroX")
RegisterPosition("AntiMicroX" , Position(1234 , 1111))
RegisterPosition("AntiMicroX__按键" , Position(1600 , 666))
#HotIf CheckWindowActive("AntiMicroX")
    $RWin::MoveWindowDefault()
#HotIf

RegisterSoftware( "localsend_app" , "LocalSend" )
RegisterPosition( "LocalSend" , Position(1111 , 777) )

RegisterSoftware( "dopus" , "ExplorerDO" )
RegisterPosition( "ExplorerDO" , Position(2468 , 1357) )

RegisterSoftware("Duplicate Cleaner 5" , "DuplicateCleaner")
RegisterPosition("DuplicateCleaner" , Position(-100 , -50))
#HotIf CheckWindowActive("DuplicateCleaner")
    NumLock::{
        window := GetActiveWindowInfo()
        if ( window.title == "图片预览" )
            WinClose("A")
        else
            Send "{Enter}"
    }
    #\::MoveWindowPosition( Position(2500 , 1357) )
    `;:::
    +;::`;
    !c::Send "^{F6}" ;复制文件夹
#HotIf

RegisterSoftware("NVIDIA Share" , "GeForceTool")
#HotIf CheckWindowActive( "GeForceTool" )
    Esc::Send "^!{Insert}"
#HotIf

; 火绒U盘工具
#HotIf CheckWindowActive("HipsTray")
    #\::{
        GetActiveWindowInfo()
        win_w := window.w
        win_h := window.h
        win_x := Screen.x + Screen.w - win_w - 10
        win_y := Screen.y + Screen.h - win_h - 10
        MoveWindowPosition(Position(win_x, win_y, win_w, win_h))
    }
#HotIf

RegisterPosition( "Maye" , Position(1000 , 900) )
#HotIf CheckWindowActive("Maye")
    Space::Send "{Esc}"
#HotIf

; 文件预览
#HotIf CheckWindowActive("PowerToys.Peek.UI")
      Esc::Send "#z"
    Space::Send "#z"
#HotIf

; 游戏模拟器
#HotIf CheckWindowActive("WinKawaks")
    ; 存档
    F5::Return
    !Enter::Send "{F5}"
    ; 读档
    F7::Return
    AppsKey::Send "{F7}"
#HotIf

#HotIf CheckWindowActive("MediaInfo")
    AppsKey::Send "!ys"
#HotIf

#HotIf CheckWindowActive("PicView")
    NumLock::WinClose("A")
#HotIf

#HotIf CheckWindowActive("PiliPlus")
    NumLock::Send "{Esc}"
#HotIf

RegisterSoftware( "happ"  , "THS" )
#HotIf CheckWindowActive( "THS" )
    #BackSpace::Run PSLMini LN("Script\Tool") "THS-Close.ps1", Disk.Temp, "Hide"
#HotIf
