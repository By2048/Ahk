
Numpad8::NVJoy("U")
Numpad2::NVJoy("D")
Numpad4::NVJoy("L")
Numpad6::NVJoy("R")

Numpad9::NVJoy("Up"   )
Numpad3::NVJoy("Down" )
Numpad7::NVJoy("Left" )
Numpad1::NVJoy("Right")

NumpadAdd:: NVJoy("Add" )
NumpadMult::NVJoy("Mult")
NumpadDiv:: NVJoy("Div" )
NumpadSub:: NVJoy("Sub" )

Numpad0::    NVJoy("Zero" )
NumpadEnter::NVJoy("Enter")

;------------------------------------------------;

NextPage()
{
    Send "{Right}"
}


NeeView.Loop        := False
NeeView.LoopTime    := [ 444, 333, 222, 111 ]
NeeView.LoopCurrent := 0


NVJoy(key)
{
    Switch key
    {
        Case "U" :
            Send "{Up}"
            SetTimer(NextPage, 0)
            NeeView.Loop := False
            NeeView.LoopCurrent := NeeView.LoopTime[1]
        Case "D" :
            SendLevel 1
            Send "{Insert}"
            SendLevel 0
            SetTimer(NextPage, 0)
            NeeView.Loop := False
            NeeView.LoopCurrent := NeeView.LoopTime[1]
        Case "L" :
            loop_time := LoopList(NeeView.LoopTime, NeeView.LoopCurrent, 1, True)
            NeeView.LoopCurrent := loop_time
            SetTimer(NextPage, loop_time)
            NeeView.Loop := True
        Case "R" :
            Send "{Right}"
            Sleep 33

        Case "Up"    :
            SendLevel 1
            Send "{Insert}"
            SendLevel 0
        Case "Down"  :
            SendLevel 1
            Send "{F24}"
            SendLevel 0
        Case "Left"  :
            SendLevel 1
            Send "{F12}"  ; Cartoon Main
            SendLevel 0
        Case "Right" :
            SendLevel 1
            Send "{F11}"  ; Cartoon Other
            SendLevel 0

        Case "Add"  :
            Send "/"      ; 书架
        Case "Mult" :
            Send "{F3}"   ; AI
        Case "Div"  :
            Send "{F8}"   ; Collection
        Case "Sub"  :
            Send "."      ; 页面列表

        Case "Zero"  :
            Send "+l"
        Case "Enter" :
            Send "+b"
    }
}
