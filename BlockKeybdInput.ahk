#Requires AutoHotkey v2.0.0+
;==============================================================
; BlockKeybdInput — Keyboard input blocking helper using InputHook
;
; GitHub: https://github.com/SevenKeyboard/block-keybd-input
; Author: SevenKeyboard Ltd. (2025)
; License: The Unlicense
;==============================================================
class VersionManager_BlockKeybdInput
{
    static _ := this._init()
    static _init()    {
        global
        BLOCKKEYBDINPUT_VERSION := "1.0.0"
    }
}
class BlockKeybdInput
{ ;  No administrator rights required
    static on(obj := "ih", timeout := 0)    {
        if (!this.hasProp(obj))
            this.%obj% := inputHook()
        this.%obj%.Timeout := timeout
        if (!this.%obj%.InProgress)    {
            this.%obj%.MinSendLevel := 101
            this.%obj%.VisibleNonText := false
            this.%obj%.start()
        }
    }
    static off(obj := "ih")    {
        if (!this.hasProp(obj))
            this.%obj% := inputHook()
        if (this.%obj%.InProgress)
            this.%obj%.stop()
    }
}