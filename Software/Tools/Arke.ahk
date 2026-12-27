
RegisterSoftware( "arke" , "Arke" )

RegisterPosition( "Arke" , Position(1900 , 1234) )


#HotIf CheckWindowActive( "Arke" )

    Help::VSCodeRun("A:\#Software\Arke\")

    NumLock::WinClose("A")

    >^F1::ChromeRun("github.com/Koimsurai/Arke")

#HotIf
