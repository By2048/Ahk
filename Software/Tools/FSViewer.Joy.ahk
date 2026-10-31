
Numpad8::FVJoy("U")
Numpad2::FVJoy("D")
Numpad4::FVJoy("L")
Numpad6::FVJoy("R")

Numpad9::FVJoy("Up"   )
Numpad3::FVJoy("Down" )
Numpad7::FVJoy("Left" )
Numpad1::FVJoy("Right")

NumpadAdd:: FVJoy("Add" )
NumpadMult::FVJoy("Mult")
NumpadDiv:: FVJoy("Div" )
NumpadSub:: FVJoy("Sub" )

Numpad0::    FVJoy("Zero" )
NumpadEnter::FVJoy("Enter")

;------------------------------------------------;

FVJoy(key)
{
    Switch key
    {
        Case "U" :
            Send "{Left}"
        Case "D" :
            Send "{Right}"
        Case "L" :
            Send "{Right}"
            Sleep 99
        Case "R" :
            Send "{Right}"
            Sleep 33

        Case "Up"    :
            fsviewer_move_to_collection("Cartoon Main")
        Case "Down"  :
            fsviewer_move_to_collection("Delete")
        Case "Left"  :
            fsviewer_move_to_collection("Cartoon Xxxx")
        Case "Right" :
            fsviewer_move_to_collection("Cartoon Other")

        Case "Add"  :
            Send "{End}!{Right}"
        Case "Mult" :
            Send "{Home}!{Left}{Home}"
        Case "Div"  :
            fsviewer_move_to_collection("Cartoon LoLi")
        Case "Sub"  :
            fsviewer_move_to_collection("Cartoon Mark")

        Case "Zero"  :
            fsviewer_move_to_collection("Collection BDSM")
        Case "Enter" :
            fsviewer_move_to_collection("Collection GURO")
    }
}
