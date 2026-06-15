#Persistent
#SingleInstance Force

; --- Global State Variables ---
ItemList := []
CurrentIndex := 1
SendEnter := true

; --- Ctrl + U: Copy selected text and append to buffer ---
^u::
{
    Clipboard := ""
    SendInput, ^c
    ClipWait, 1
    if (Clipboard = "")
    {
        ToolTip, No text selected
        SetTimer, RemoveToolTip, 1000
        return
    }
    ItemList.Push(Clipboard)
    ToolTip, % "Item " . ItemList.Length() . " saved: " . Clipboard
    SetTimer, RemoveToolTip, -1500
    return

    RemoveToolTip:
        ToolTip
    return
}

; --- Shift + . : Paste next item from buffer ---
+.:: 
{
    if (ItemList.Length() = 0)
    {
        ToolTip, Buffer is empty. Copy text with Ctrl+U first.
        SetTimer, RemoveToolTip, 1000
        return
    }
    if (CurrentIndex > ItemList.Length())
    {
        ToolTip, All items used. Press Ctrl+R to reset.
        SetTimer, RemoveToolTip, 1000
        return
    }

    ; Select all existing text in the field
    SendInput, ^a
    Sleep, 30

    ; Paste current item
    SendInput, % ItemList[CurrentIndex]
    Sleep, 30

    ; Execute Enter and Click if enabled
    if (SendEnter)
    {
        SendInput, {Enter}
        Sleep, 30
        Click
        Sleep, 30
    }

    CurrentIndex++

    remaining := ItemList.Length() - CurrentIndex + 1
    if (remaining > 0)
        ToolTip, % "Item " . CurrentIndex-1 . " of " . ItemList.Length() . " (Remaining: " . remaining . ")"
    else
        ToolTip, Last item deployed.
    SetTimer, RemoveToolTip, 1000
    return
}

; --- Shift + ` : Step backward and re-paste previous item ---
+`::
{
    if (CurrentIndex <= 1)
    {
        ToolTip, Already at the start of the list.
        SetTimer, RemoveToolTip, 1000
        return
    }
    CurrentIndex--
    SendInput, ^a
    Sleep, 30
    SendInput, % ItemList[CurrentIndex]
    Sleep, 30

    if (SendEnter)
    {
        SendInput, {Enter}
        Sleep, 30
        Click
        Sleep, 30
    }

    ToolTip, Returned to item %CurrentIndex%
    SetTimer, RemoveToolTip, 1000
    return
}

; --- Ctrl + R: Reset buffer and counter ---
^r::
{
    ItemList := []
    CurrentIndex := 1
    ToolTip, Buffer and counter reset.
    SetTimer, RemoveToolTip, 1000
    return
}

; --- Ctrl + Shift + E: Toggle Enter + Click feature ---
^+e::
{
    SendEnter := !SendEnter
    if (SendEnter)
        ToolTip, ✓ Enter + Click ENABLED
    else
        ToolTip, ✗ Enter + Click DISABLED
    SetTimer, RemoveToolTip, 1000
    return
}