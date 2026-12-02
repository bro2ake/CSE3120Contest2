
IFNDEF INPUT_RECORD

KEY_EVENT_RECORD STRUCT
    bKeyDown          DWORD ?
    wRepeatCount      WORD  ?
    wVirtualKeyCode   WORD  ?
    wVirtualScanCode  WORD  ?
    UNION uChar
        UnicodeChar   WORD  ?
        AsciiChar     BYTE  ?
    ENDS
    dwControlKeyState DWORD ?
KEY_EVENT_RECORD ENDS

MOUSE_EVENT_RECORD STRUCT
    dwMousePosition   DWORD ?
    dwButtonState     DWORD ?
    dwControlKeyState DWORD ?
    dwEventFlags      DWORD ?
MOUSE_EVENT_RECORD ENDS

INPUT_RECORD STRUCT
    EventType WORD ?
              WORD ?    ; 2-byte alignment padding for DWORD-aligned Event union
    UNION Event
        KeyEvent   KEY_EVENT_RECORD   <>
        MouseEvent MOUSE_EVENT_RECORD <>
    ENDS
INPUT_RECORD ENDS

ENDIF
