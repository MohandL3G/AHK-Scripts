; This line sets the hotkey. You can change "F8" to any key you prefer.
F8::  ; activates the script when F8 is pressed

  ; Loop to keep pressing the keys
  Loop {

    ; Send W key press
    Send, w

    ; Set delay between presses (adjust in milliseconds, 100ms is very fast)
    Sleep, 100

    ; Send D key press
    Send, d

    ; Set delay between presses (adjust in milliseconds)
  }

; Create a new hotkey to deactivate the script using F9
F9:: return