.386
.model flat, stdcall
INCLUDE Irvine32.inc
INCLUDE GameData.inc

.code
RunCombatStage PROC USES ebx ecx edx esi
TurnStart:
 call StartTurn
 ; Render current combat HUD, enemy intent, and handPile
 call RenderCombat
ActionLoop:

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
 cmp (KEY_EVENT_RECORD PTR [esi]).bKeyDown, 0
 je ActionLoop

 movzx eax, (KEY_EVENT_RECORD PTR [esi]).wVirtualKeyCode

 cmp eax, 'E'	;'E' or SPACE ends the players turn
 je DoEndTurn
 cmp eax, 20h	;SPACEBAR
 je DoEndTurn

 mov al, (KEY_EVENT_RECORD PTR [esi]).uChar.AsciiChar	;keys '1' through '9' are for playing card hands slots.
 cmp al, '1'
 jl ActionLoop
 cmp al,'9'
 jg ActionLoop

 sub al, '1'
 movzx eax, al
 cmp eax, handCount
 jge ActionLoop

 call PlayCard
 call RenderCombat
 jmp ActionLoop

HandleCombatMouse:
 cmp (MOUSE_EVENT_RECORD PTR [esi]).dwEventFlags, 0
 jne ActionLoop
 test (MOUSE_EVENT_RECORD PTR [esi]).dwButtonState, 0001h
 jz  ActionLoop

 mov eax, (MOUSE_EVENT_RECORD PTR [esi]).dwMousePosition	;extract X and Y
 movzx ebx,ax
 shr eax,16

 cmp eax, 22		;Check end turn button with hitbox (Y =22, X = 60..74; SUBJECT TO CHANGE)
 jne CheckHandClick
 cmp ebx, 60
 jl CheckHandClick
 cmp ebx, 74
 jg CheckHandClick
 jmp DoEndTurn

CheckHandClick:
 cmp eax, 14
 jl ActionLoop
 sub eax, 14
 cmp eax, handCount
 jge ActionLoop

 call PlayCard
 call RenderCombat
 jmp ActionLoop
DoEndTurn:
 call EndTurn		;Discards hand, executes enemy intent, ticks statuses

 cmp enemyHP, 0		;Player Won
 jle CombatWon

 cmp playerHP, 0	;Player Lost
 jle CombatLost

 jmp TurnStart

CombatWon:
 call RenderCombat
 mov eax, 400
 call Delay
 mov eax,1	; return 1 means stage is cleared
 ret

CombatLost:
 call RenderCombat
 mov eax, 400
 call Delay
 mov eax,0		; return 0 means stage was lost
 ret

RunCombatStage ENDP
END
