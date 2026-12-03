.386
.model flat, stdcall
option casemap:none
; RenderScreen.asm - Win32 Console UI and Menu Rendering
INCLUDE Irvine32.inc
INCLUDE Constants.inc
INCLUDE Structs.inc
INCLUDE GameData.inc

.data
;title line
;Add ASCII Art for the title of the game, and then some simple rules.
; CACHE (32 chars wide -> center at dl = 44)
cache1 BYTE"  ____    _    ____ _   _ _____ ",0
cache2 BYTE" / ___|  / \  / ___| | | | ____|",0
cache3 BYTE"| |     / _ \| |   | |_| |  _|  ",0
cache4 BYTE"| |___ / ___ \ |___|  _  | |___ ",0
cache5 BYTE" \____/_/   \_\____|_| |_|_____|",0

;INTERRUPT (52 chars wide -> center at dl = 32)
inter1 BYTE" ___ _   _ _____ _____ ____  ____  _   _ ____ _____ ",0
inter2 BYTE"|_ _| \ | |_   _| ____|  _ \|  _ \| | | |  _ \_   _|",0
inter3 BYTE" | ||  \| | | | |  _| | |_) | |_) | | | | |_) || |  ",0
inter4 BYTE" | || |\  | | | | |___|  _ <|  _< | |_| |  __/ | |  ",0
inter5 BYTE"|___|_| \_| |_| |_____|_| \_\_| \_\\___/|_|    |_|  ",0
; Divider line ( 56 chars wide -> center at dl = 32)
divider BYTE"-======================================================-",0

;rule lines
ruleLine1 BYTE " * Play cards using keys [1]-[5] (costs Energy; resets every turn)",0
ruleLine2 BYTE " * Read Enemy Intent before ending your turn with [E]",0
ruleLine3 BYTE " * Defeat 3 consecuitive daemons & draw new cards between combats",0

;start/exit prompts
promptStr BYTE "          >>> PRESS [ENTER] OR CLICK TO INITIALIZE <<<",0
quitStr	  BYTE "                     (Press [ESC] to abort)"			 ,0

strHudHeader    BYTE "================ CACHE INTERRUPT // STAGE ", 0
strHudBar       BYTE " ================", 0
strEnemyLabel   BYTE "ENEMY:  ", 0
strIntentLabel  BYTE "INTENT: ", 0
strIntentAtk    BYTE "ATTACK for ", 0
strIntentDef    BYTE "DEFEND for ", 0
strIntentBuff   BYTE "BUFF (+", 0
strIntentStrEnd BYTE " Strength)", 0

strPlayerLabel  BYTE "PLAYER: ", 0
strHpSep        BYTE " / ", 0
strHpTag        BYTE " HP   |   BLOCK: ", 0
strEnergyTag    BYTE "ENERGY: ", 0
strPileTag      BYTE "   |   DRAW: ", 0
strDiscardTag   BYTE "   |   DISCARD: ", 0
strStatusStr    BYTE "   [STR +", 0
strStatusVuln   BYTE " [VULN ", 0
strStatusWeak   BYTE " [WEAK ", 0
strBracketEnd   BYTE "]", 0

strHandHeader   BYTE "--- YOUR HAND (Press [1]-[9] or Click Card) ---", 0
strEndTurnBtn   BYTE "[ END TURN (E) ]", 0
strDivider      BYTE "----------------------------------------------------------------------------", 0

;Cost Table for UI 
uiCostTable     BYTE 1, 1, 2
                BYTE 1, 2, 1, 0, 2
                BYTE 1, 1, 2, 1, 0
                BYTE 3, 1, 1, 0, 1
                BYTE 2, 1, 2, 1, 2

vicArt1     BYTE " __   __ ___   ___  _____   ___   ___  __   __", 0
vicArt2     BYTE " \ \ / /|_ _| / __||_   _| / _ \ | _ \ \ \ / /", 0
vicArt3     BYTE "  \ V /  | | | (__   | |  | (_) ||   /  \ V / ", 0
vicArt4     BYTE "   \_/  |___| \___|  |_|   \___/ |_|_\   |_|  ", 0

lossArt1    BYTE "  ___    _    __  __  ___    ___  __   __ ___  ___ ", 0
lossArt2    BYTE " / __|  /_\  |  \/  || __|  / _ \ \ \ / /| __|| _ \", 0
lossArt3    BYTE "| (_ | / _ \ | |\/| || _|  | (_) | \ V / | _| |   /", 0
lossArt4    BYTE " \___|/_/ \_\|_|  |_||___|  \___/   \_/  |___||_|_\", 0

strVicSub   BYTE "ALL DAEMONS TERMINATED // SYSTEM INTEGRITY RESTORED", 0
strVicHp    BYTE "Remaining Core Integrity: ", 0
strVicDeck  BYTE "Final Compiled Deck Size: ", 0
strLossSub  BYTE "FATAL EXCEPTION 0xC0000005 // KERNEL COMPROMISED ON STAGE ", 0
strLossBy   BYTE "Terminated By: ", 0
strReplay   BYTE ">>> Press [R] to Reboot Run   |   Press any other key to Exit <<<", 0
strVicCards BYTE " cards",0

.code
RenderTitle PROC USES edx
 mov eax, lightGray + (BG_COLOR * 16) ;set background black with light gray text
 call SetTextColor
 call Clrscr

 mov eax, lightCyan + (BG_COLOR * 16)
 call SetTextColor

 mov dh, 2 
 mov dl, 32
 call Gotoxy
 mov edx, OFFSET divider
 call WriteString ;write divider

 mov dh, 4
 mov dl,44
 call Gotoxy
 mov edx, OFFSET cache1
 call WriteString ;write cache1

 mov dh, 5
 mov dl,44
 call Gotoxy
 mov edx, OFFSET cache2
 call WriteString ;write cache2

 mov dh, 6
 mov dl,44
 call Gotoxy
 mov edx, OFFSET cache3
 call WriteString ;write cache3

 mov dh, 7
 mov dl,44
 call Gotoxy
 mov edx, OFFSET cache4
 call WriteString ;write cache4

 mov dh, 8
 mov dl,44
 call Gotoxy
 mov edx, OFFSET cache5
 call WriteString ;write cache5

 mov dh, 10
 mov dl,34
 call Gotoxy
 mov edx, OFFSET inter1
 call WriteString ;write inter1

 mov dh, 11
 mov dl,34
 call Gotoxy
 mov edx, OFFSET inter2
 call WriteString ;write inter2

 mov dh, 12
 mov dl,34
 call Gotoxy
 mov edx, OFFSET inter3
 call WriteString ;write inter3

 mov dh, 13
 mov dl,34
 call Gotoxy
 mov edx, OFFSET inter4
 call WriteString ;write inter4

 mov dh, 14
 mov dl,34
 call Gotoxy
 mov edx, OFFSET inter5
 call WriteString ;write inter5

 mov dh, 16
 mov dl, 32
 call Gotoxy
 mov edx, OFFSET divider
 call WriteString ;write divider

 mov eax, 333	;add delay for aesthetic 
 call Delay

 mov dh, 18
 mov dl, 26
 call Gotoxy
 mov edx, OFFSET ruleLine1
 call WriteString
 call Delay

 mov dh, 19
 mov dl, 30
 call Gotoxy
 mov edx, OFFSET ruleLine2
 call WriteString
 call Delay

 mov dh, 20
 mov dl, 26
 call Gotoxy
 mov edx, OFFSET ruleLine3
 call WriteString
 call Delay

 mov dh, 22
 mov dl, 26
 call Gotoxy
 mov edx, OFFSET promptStr
 call WriteString
 call Delay

 mov dh, 23
 mov dl, 26
 call Gotoxy
 mov edx, OFFSET quitStr
 call WriteString
 call Delay

 INVOKE GetStdHandle, STD_INPUT_HANDLE	;input
 mov hStdIn, eax

 mov eax, ENABLE_EXTENDED_FLAGS or ENABLE_MOUSE_INPUT or ENABLE_WINDOW_INPUT
 INVOKE SetConsoleMode, hStdIn, eax

 INVOKE FlushConsoleInputBuffer, hStdIn ;flush any buffered events

 TitleInputLoop:
 INVOKE ReadConsoleInputA, hStdIn, ADDR inputRec, 1, ADDR eventsRead

 lea esi, inputRec.Event	;Point ESI directly to the Event
 ;check if event is a key press
 cmp inputRec.EventType, KEY_EVENT
 jne CheckMouseEvent

 cmp (KEY_EVENT_RECORD PTR [esi]).bKeyDown,0 ;only on key down movement
 je TitleInputLoop

 movzx eax, (KEY_EVENT_RECORD PTR [esi]).wVirtualKeyCode 
 cmp eax, 0Dh			; ENTER key
 je StartSelected
 cmp eax, 20h			; SPACE key
 je StartSelected
 cmp eax, 1Bh			; ESCAPE key
 je ExitProgram
 jmp TitleInputLoop

 ExitProgram:
  mov eax, lightGray + (black * 16)
  call SetTextColor
  call Clrscr
  INVOKE ExitProcess,0

 StartSelected:
  ; Reset the text color and clear screen before entering next screen
  mov eax, lightGray + (BG_COLOR * 16)
  call SetTextColor
  call Clrscr
  ret
  
 CheckMouseEvent:
  cmp inputRec.EventType, MOUSE_EVENT	;check if mouse click
  jne TitleInputLoop
  
  test (MOUSE_EVENT_RECORD PTR [esi]).dwButtonState, 0001h
  jnz StartSelected
  jmp TitleInputLoop


 ret
 RenderTitle ENDP

 RenderCombat PROC USES eax ebx ecx edx esi
  mov eax, lightGray + (BG_COLOR * 16)
  call SetTextColor
  call Clrscr

  ; Top Stage Banner on Row 1
  mov eax, lightCyan + (BG_COLOR * 16)
  call SetTextColor
  mov dl, 2
  mov dh, 1
  call Gotoxy
  mov edx, OFFSET strHudHeader
  call WriteString
  mov eax, currentStage
  inc eax
  call WriteDec
  mov edx, OFFSET strHudBar
  call WriteString
  ; Enemy Name, HP, Block & Statuses on Rows 3,4
  mov eax, lightRed + (BG_COLOR * 16)
  call SetTextColor
  mov dl, 4
  mov dh, 3
  call Gotoxy
  mov edx, OFFSET strEnemyLabel
  call WriteString
  mov edx, enemyNamePtr
  call WriteString

  mov dl, 4
  mov dh, 4
  call Gotoxy
  mov eax, white + (BG_COLOR * 16)
  call SetTextColor
  mov eax, enemyHP
  call WriteDec
  mov edx, OFFSET strHpSep
  call WriteString
  mov eax, enemyMaxHP
  call WriteDec
  mov edx, OFFSET strHpTag
  call WriteString
  mov eax, enemyBlock
  call WriteDec

  ;Enemy Next Intent on Row 5
  cmp enemyStrength, 0
  je CheckEnemyVulnUI
  mov edx, OFFSET strStatusStr
  call WriteString
  mov eax, enemyStrength
  call WriteDec
  mov edx, OFFSET strBracketEnd
  call WriteString

  CheckEnemyVulnUI:     ;Checks in enemy is vuln, if so draws it, if not, skips
   cmp enemyVulnerable, 0
   jle CheckEnemyWeakUI
   mov edx, OFFSET strStatusVuln
   call WriteString
   mov eax, enemyVulnerable
   call WriteDec
   mov edx, OFFSET strBracketEnd
   call WriteString

  CheckEnemyWeakUI:     ;Checks in enemy is weak, if so draws it, if not, skips
   cmp enemyWeak, 0
   jle DrawEnemyIntent
   mov edx, OFFSET strStatusWeak
   call WriteString
   mov eax, enemyWeak
   call WriteDec
   mov edx, OFFSET strBracketEnd
   call WriteString
   
  DrawEnemyIntent:
   mov dl, 4
   mov dh, 5
   call Gotoxy
   mov eax, yellow + (BG_COLOR * 16)
   call SetTextColor
   mov edx, OFFSET strIntentLabel
   call WriteString

   mov eax, enemyIntentType
   cmp eax, INTENT_ATTACK
   je  PrintAtkIntent
   cmp eax, INTENT_DEFEND
   je  PrintDefIntent
   mov edx, OFFSET strIntentBuff

   call WriteString
   mov eax, enemyIntentVal
   call WriteDec
   mov edx, OFFSET strIntentStrEnd
   call WriteString
   jmp DrawDivider
  
  PrintAtkIntent:
   mov edx, OFFSET strIntentAtk
   call WriteString
   mov eax, enemyIntentVal
   add eax, enemyStrength          ; Show effective incoming attack including Strength
   call WriteDec
   jmp DrawDivider

  PrintDefIntent:
   mov edx, OFFSET strIntentDef
   call WriteString
   mov eax, enemyIntentVal
   call WriteDec

  DrawDivider:
   mov eax, lightGray + (BG_COLOR * 16) ; you had edx bro
   call SetTextColor
   mov dl, 2
   mov dh, 7
   call Gotoxy
   mov edx, OFFSET strDivider
   call WriteString

   ;Player HP, Block, Energy and Pile Counts on Rows 9 and 10
   mov dl, 4
   mov dh, 9
   call Gotoxy
   mov eax, lightGreen + (BG_COLOR * 16)
   call SetTextColor
   mov edx, OFFSET strPlayerLabel
   call WriteString
   mov eax, playerHP
   call WriteDec
   mov edx, OFFSET strHpSep
   call WriteString
   mov eax, playerMaxHP
   call WriteDec
   mov edx, OFFSET strHpTag
   call WriteString
   mov eax, playerBlock
   call WriteDec

   cmp playerStrength,0
   jle CheckPlayerVulnUI
   mov edx, OFFSET strStatusStr
   call WriteString
   mov eax, playerStrength
   call WriteDec
   mov edx, OFFSET strBracketEnd
   call WriteString

  CheckPlayerVulnUI:    ;Checks in player is vuln, if so draws it, if not, skips
   cmp playerVulnerable, 0
   jle CheckPlayerWeakUI
   mov edx, OFFSET strStatusVuln
   call WriteString
   mov eax, playerVulnerable
   call WriteDec
   mov edx, OFFSET strBracketEnd
   call WriteString

  CheckPlayerWeakUI:    ;Checks in player is weak, if so draws it, if not, skips
   cmp playerWeak,0
   jle DrawEnergyAndPiles
   mov edx, OFFSET strStatusWeak
   call WriteString
   mov eax, playerWeak
   call WriteDec
   mov edx, OFFSET strBracketEnd
   call WriteString

  DrawEnergyAndPiles:       ; Drawn on Row 10
  ;Draws energy
   mov dl, 4
   mov dh, 10
   call Gotoxy
   mov eax, lightCyan + (BG_COLOR * 16)
   call SetTextColor
   mov edx, OFFSET strEnergyTag
   call WriteString
   mov eax, playerEnergy
   call WriteDec
   mov edx, OFFSET strHpSep
   call WriteString
   mov eax, maxEnergy
   call WriteDec

   ;Draws the discard and hand pile tags
   mov eax, lightGray + (BG_COLOR * 16)
   call SetTextColor
   mov edx, OFFSET strPileTag
   call WriteString
   mov eax, drawCount
   call WriteDec
   mov edx, OFFSET strDiscardTag
   call WriteString
   mov eax, discardCount
   call WriteDec

   ;Hand Header on Row 12 and Hands Cards on Rows 14 Through 14 + handCount
   mov dl, 4
   mov dh,12
   call Gotoxy
   mov eax, white + (BG_COLOR * 16)
   call SetTextColor
   mov edx, OFFSET strHandHeader
   call WriteString
   
   xor ebx, ebx     ; EBX is hand slot index.
  DrawHandLoop:
  cmp ebx, handCount
  jge DrawEndTurnButton
  
  mov dl,6
  mov dh, bl
  add dh, 14    ; Row Y - 14 + slot index for each card.
  call Gotoxy

  ;highlight the card if it is affordable, dim to gray if it costs more than current energy.
   movzx esi, handPile[ebx]
   movzx eax, uiCostTable[esi-1]
   cmp playerEnergy, eax
   jl CardUnaffordable
   mov eax, white+(BG_COLOR * 16)
   jmp ApplyCardColor
  CardUnaffordable:
   mov eax, lightGray + (BG_COLOR * 16)
  ApplyCardColor:
   call SetTextColor
   ; Print the card number [1] through [9]
   mov al, '['
   call WriteChar
   mov eax, ebx
   inc eax
   call WriteDec
   mov al, ']'
   call WriteChar
   mov al, ' '
   call WriteChar

   ;Print card description via the table
   mov edx, allCardStrTable[esi * 4 - 4]
   call WriteString

   inc ebx
   jmp DrawHandLoop
  
  DrawEndTurnButton:
   ;Draw end turn button at Row Y = 22, x = 60 through 75
   mov dl, 60
   mov dh, 22
   call Gotoxy
   mov eax, black + (yellow * 16)
   call SetTextColor
   mov edx, OFFSET strEndTurnBtn
   call WriteString

   ;Reset default text color
   mov eax, lightGray + (BG_COLOR * 16)
   call SetTextColor
   mov eax, currentStage
   cmp eax, 0
   je  DrawArtStage1
   cmp eax, 1
   je  DrawArtStage2
   call DrawBoss
   jmp DrawArtDone
DrawArtStage1:
   call DrawMonster1
   jmp DrawArtDone
DrawArtStage2:
   call DrawKernelDaemon
DrawArtDone:
   mov eax, lightGray + (BG_COLOR * 16)
   call SetTextColor
ret
RenderCombat ENDP

RenderVictory PROC USES eax edx
 ; TODO: Show game victory screen, delay for a few seconds, and then return to home screen for replayability.

    mov eax, lightGray + (BG_COLOR * 16)
    call SetTextColor
    call Clrscr

    ; Top Divider
    mov eax, lightGreen + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 3
    mov dl, 32
    call Gotoxy
    mov edx, OFFSET divider
    call WriteString

    ; Victory Banner
    mov dh, 5
    mov dl, 37
    call Gotoxy
    mov edx, OFFSET vicArt1
    call WriteString

    mov dh, 6
    mov dl, 37
    call Gotoxy
    mov edx, OFFSET vicArt2
    call WriteString

    mov dh, 7
    mov dl, 37
    call Gotoxy
    mov edx, OFFSET vicArt3
    call WriteString

    mov dh, 8
    mov dl, 37
    call Gotoxy
    mov edx, OFFSET vicArt4
    call WriteString

    ; Bottom Divider
    mov dh, 10
    mov dl, 32
    call Gotoxy
    mov edx, OFFSET divider
    call WriteString

    ; Subtitle and Run  Stats
    mov eax, lightCyan + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 13
    mov dl, 34
    call Gotoxy
    mov edx, OFFSET strVicSub
    call WriteString

    mov eax, white + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 16
    mov dl, 42
    call Gotoxy
    mov edx, OFFSET strVicHp
    call WriteString
    mov eax, playerHP
    call WriteDec
    mov edx, OFFSET strHpSep
    call WriteString
    mov eax, playerMaxHP
    call WriteDec

    mov dh, 17
    mov dl, 42
    call Gotoxy
    mov edx, OFFSET strVicDeck
    call WriteString
    mov eax, masterDeckCount
    call WriteDec
    mov edx, OFFSET strVicCards
    call WriteString

    ; Replay Prompt
    mov eax, yellow + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 21
    mov dl, 27
    call Gotoxy
    mov edx, OFFSET strReplay
    call WriteString

    mov eax, lightGray + (BG_COLOR * 16)
    call SetTextColor
    INVOKE FlushConsoleInputBuffer, hStdIn
    ret
RenderVictory ENDP

RenderGameOver PROC USES eax
 ; TODO: Show game loss screen, delay for a few seconds, and then return to home screen for replayability.
    mov eax, lightGray + (BG_COLOR * 16)
    call SetTextColor
    call Clrscr

    ; Top Divider
    mov eax, lightRed + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 3
    mov dl, 32
    call Gotoxy
    mov edx, OFFSET divider
    call WriteString

    ; GAME OVER ASCII Banner (Rows 5..8)
    mov dh, 5
    mov dl, 34
    call Gotoxy
    mov edx, OFFSET lossArt1
    call WriteString

    mov dh, 6
    mov dl, 34
    call Gotoxy
    mov edx, OFFSET lossArt2
    call WriteString

    mov dh, 7
    mov dl, 34
    call Gotoxy
    mov edx, OFFSET lossArt3
    call WriteString

    mov dh, 8
    mov dl, 34
    call Gotoxy
    mov edx, OFFSET lossArt4
    call WriteString

    ; Bottom Divider
    mov dh, 10
    mov dl, 32
    call Gotoxy
    mov edx, OFFSET divider
    call WriteString

    ; Failure Reason and Stage
    mov eax, yellow + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 13
    mov dl, 31
    call Gotoxy
    mov edx, OFFSET strLossSub
    call WriteString
    mov eax, currentStage
    inc eax                         ; Convert 0-based stage index to 1 through 3
    call WriteDec

    mov eax, white + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 16
    mov dl, 38
    call Gotoxy
    mov edx, OFFSET strLossBy
    call WriteString
    mov edx, enemyNamePtr
    call WriteString

    ; Replay Prompt
    mov eax, lightCyan + (BG_COLOR * 16)
    call SetTextColor
    mov dh, 21
    mov dl, 27
    call Gotoxy
    mov edx, OFFSET strReplay
    call WriteString

    mov eax, lightGray + (BG_COLOR * 16)
    call SetTextColor
    INVOKE FlushConsoleInputBuffer, hStdIn
    ret
RenderGameOver ENDP
END
