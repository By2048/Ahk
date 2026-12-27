
RegisterSoftware( "argus" , "Argus" )

RegisterPosition( "Argus" , Position(2345 , 1357) )


#HotIf CheckWindowActive( "Argus" )

    NumLock::WinClose("A")

#HotIf
