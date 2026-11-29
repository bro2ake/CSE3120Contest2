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

HandleCombatKey:

HandleCombatMouse:

CheckHandClick:

DoEndTurn:

CombatWon:

CombatLost:

RunCombatStage ENDP
END
