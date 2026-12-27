
RegisterSoftware( "NeeView" , "NeeView" )

RegisterHelpInfo( "NeeView" , "Software\Tools\NeeView.help" )

RegisterPosition( "NeeView__设置" , Position(-100 , -100) )

NeeView :=
{
    Delete   : False ,
    MoveBook : False ,
}


#Include *i NeeView.Private.ahk


#HotIf CheckWindowActive( "NeeView" ) && ( NeeView.Delete == True )

    Insert::
    {
        Send "{Enter}"
        NeeView.Delete := False
    }

    Delete::
    {
        Send "{Esc}"
        NeeView.Delete := False
    }

#HotIf



#HotIf CheckWindowActive( "NeeView" , "" , "页面列表" )

    Esc::WinClose("A")

#HotIf



#HotIf CheckWindowActive( "NeeView" )

    Help::VSCodeRun("A:\#Software\NeeView\ D:\NeeView\Scripts\")

    ~Delete::
    {
        Send "{Delete}"
        NeeView.Delete := True
    }

    a::
    b::
    i::
    g::
    l::
    c::
    {
        if ( InStr(A_PriorHotkey , A_ThisHotkey) && ( A_TimeSincePriorHotkey < 456 ) )
            Send "+" A_ThisHotkey
    }

    Space::
    {
        if ( InStr(A_PriorHotkey , A_ThisHotkey) && ( A_TimeSincePriorHotkey < 456 ) )
            Send "{F24}"
    }

    ~RWin::
    {
        Send "{Blind}{vkFF}"
        offset := 7
        width  := 531
        height := 555

        x := Screen2.x + Screen2.w - width - offset
        y := Screen2.y + Screen2.h - height - offset
        if ( Abs(window.y - y) < 9 )
            y := y - Taskbar.h
        pos_right := [ x, y, width, height ]

        x := Screen2.x + offset
        y := Screen2.y + Screen2.h - height - offset
        if ( Abs(window.y - y) < 9 )
            y := y - Taskbar.h
        pos_left := [ x, y, width, height ]

        if ( window.title == "历史记录" )
            MoveWindowPosition( pos_left )
        else if ( window.title == "书架" )
            MoveWindowPosition( pos_right )
        else
            MoveWindowCenter()
    }

    #\::
    {
        if ( InStr(window.title, "书架") ) {
            w := 666
            h := 1234
            MoveWindowPosition( Position( 9 , "Center" , w , h ) )
        }
        if ( InStr(window.title, "页面列表") ) {
            w := 2200
            h := 1300
            MoveWindowPosition( Position( w , h ) )
        }
    }

    #Include *i NeeView.Mouse.ahk
    #Include *i NeeView.Joy.ahk

#HotIf
