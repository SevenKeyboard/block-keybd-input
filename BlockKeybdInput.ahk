#Requires AutoHotkey v1.1.31+
;==============================================================
; BlockKeybdInput — Keyboard input blocking helper using InputHook
;
; GitHub: https://github.com/SevenKeyboard/block-keybd-input
; Author: SevenKeyboard Ltd. (2025)
; License: The Unlicense
;==============================================================
class VersionManager_BlockKeybdInput
{
    static _ := VersionManager_BlockKeybdInput._init()
    _init()    {
        global
        BLOCKKEYBDINPUT_VERSION := "1.0.0"
    }
}
class BlockKeybdInput
{ ;  No administrator rights required
    on(obj := "ih", timeout := 0)    {
        if (!this.hasKey(obj))
            this[obj] := inputHook()
        this[obj].Timeout := timeout
        if (!this[obj].InProgress)    {
            this[obj].MinSendLevel := 101
            this[obj].VisibleNonText := false
            this[obj].start()
        }
    }
    off(obj:="ih")    {
        if (!this.hasKey(obj))
            this[obj] := inputHook()
        if (this[obj].InProgress)
            this[obj].stop()
    }
}