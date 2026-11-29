INCLUDE Irvine32.inc
INCLUDE GameData.inc

.code
RunCombatStage PROC USES ebx ecx edx esi
TurnStart:
 ;call StartTurn

ActionLoop:
; Render current combat HUD, enemy intent, and handPile
 ;call RenderCombat

 cmp enemyHP, 0
 jle CombatWon

 INVOKE ReadConsoleInputA, hStdIn, ADDR inputRec, 1, ADDR eventsRead	;wait for keyboard or mouse input
 lea esi, inputRec.Event

 cmp inputRec.EventType, KEY_EVENT	; if input is keyboard
 je HandleCombatKey
 cmp inputRec.EventType, MOUSE_EVENT	; if input is mouse
 je HandleCombatMouse
 jmp ActionLoop

HandleCombatKey:

HandleCombatMouse:

CheckHandClick:

DoEndTurn:

CombatWon:
 call RenderCombat
 mov eax, 400
 calll Delay
 mov eax,1	; return 1 means stage is cleared
 ret

CombatLost:

RunCombatStage ENDP
END
