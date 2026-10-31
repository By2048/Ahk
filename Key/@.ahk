
; ~*NumLock::Return
~*NumLock Up::SetNumLockState("Off")

; ~*ScrollLock::Return
~*ScrollLock Up::SetScrollLockState("Off")

; 输入法管理
LCtrl & LWin::{
    ZH()
    HelpText("`n  中文  `n", "Center", "Screen", 300)
}
LAlt & LWin::{
    EN()
    HelpText("`n  English  `n", "Center", "Screen", 300)
}

; 快速功能键
LCtrl & LAlt::Send "{NumLock}"
LAlt & LCtrl::Send "{ScrollLock}"

LAlt & RAlt::Send "^!{NumLock}"
RAlt & LAlt::Send "^!{ScrollLock}"

LCtrl & RCtrl::Send "{F13}"
RCtrl & LCtrl::Send "{F24}"
