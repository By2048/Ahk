
; 源码
Insert & F10::Send "^u"

; 选择元素
Insert & F11::Send "^+c"

; 开发者
Insert & F12::Send "{F12}"

; 主页
Insert & Delete::Send "^r"

; 新 窗口 标签
Insert & BackSpace::Send "^t"
Insert & \::        Send "^n"
Insert & Enter::    Send "^+n"

; 刷新
Delete::Delete
Delete & Insert::Send "!{Home}"  ;在当前标签页中打开主页
Delete & BackSpace::Send "!+n"   ;在活动标签页中打开拆分视图
