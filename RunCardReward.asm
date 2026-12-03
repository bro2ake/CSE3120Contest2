.386
.model flat, stdcall
INCLUDE Irvine32.inc
INCLUDE GameData.inc

REWARD_POOL_SIZE	EQU	3

.data
 rewardChoices		BYTE REWARD_POOL_SIZE DUP(0)
 rewardPickedIdx	DWORD -1
 strRewardBanner     BYTE "============== STAGE CLEARED // SYSTEM UPGRADE ==============", 0
 strRewardPrompt     BYTE "Choose 1 new module to install into your Master Deck:", 0
 strRewardSkip       BYTE "[0] SKIP REWARD (Do not add a card)", 0
 strRewardAddedTag   BYTE "  [ADDED TO DECK]", 0
 strRewardDeckInfo   BYTE "Current Master Deck Size: ", 0
 strRewardCardsWord  BYTE " cards", 0

 .code
  RunCardReward PROC USES eax ebx ecx edx esi edi
   mov rewardPickedIdx, -1

   ;reset catalog for a clean role every stage reward
   xor esi, esi
   ResetRewardPool:
    cmp esi, CATALOG_SIZE
    jge RollThreeCards
    mov eax, esi
    mov catalogPool[esi], al
    inc esi
    jmp ResetRewardPool
 
  RollThreeCards:
   ;Shuffle for three distinct cards, using same technique as in InitNewRun
   xor esi, esi
  SampleRewardLoop:
   cmp esi, REWARD_POOL_SIZE
   jge DrawRewardScreen
   mov eax, CATALOG_SIZE
   sub eax,esi
   call RandomRange     ;call random range for the amount of unique cards
   add eax, esi

   mov bl, catalogPool[esi]
   mov dl, catalogPool[eax]
   mov catalogPool[esi], dl
   mov catalogPool[eax], bl

   add dl, 4
   mov rewardChoices[esi], dl
   inc esi
   jmp SampleRewardLoop

  DrawRewardScreen:
   mov eax, lightGray + (BG_COLOR * 16)
   call SetTextColor
   call Clrscr

   ;Header Banner at row 2
   mov eax, lightCyan + (BG_COLOR * 16)
   call SetTextColor
   mov dl, 4
   mov dh, 2
   call Gotoxy
   mov edx, OFFSET strRewardBanner
   call WriteString
   ;Subtitle Prompt at row 4
   mov eax, lightGray + (BG_COLOR * 16)
   call SetTextColor
   mov dl, 4
   mov dh, 4
   call Gotoxy
   mov edx, OFFSET strRewardPrompt
   call WriteString

   ;Three card choices at rows 6, 7, 8
   xor ebx, ebx
  DrawRewardRows:
   cmp ebx, REWARD_POOL_SIZE
   jge DrawSkipAndFooter

   mov dl, 6
   mov dh, bl
   add dh, 6
   call Gotoxy

   cmp ebx, rewardPickedIdx
   je PickedRewardColor
   mov eax, white + (BG_COLOR * 16)
   jmp ApplyRewardColor     ;If card is selected, jump to change color to green
  PickedRewardColor:
   mov eax, lightGreen + (BG_COLOR * 16)
  ApplyRewardColor:
   call SetTextColor

   ;Print numbers in front of card rewards
   mov al, '['
   call WriteChar
   mov eax, ebx
   inc eax
   call WriteDec
   mov al, ']'
   call WriteChar
   mov al, ' '
   call WriteChar

   ;Print the card descriptions
   movzx eax, rewardChoices[ebx]
   sub eax, 4
   mov edx, catalogStrTable[eax*4]
   call WriteString

   cmp ebx, rewardPickedIdx
   jne NextRewardRow
   mov edx, OFFSET strRewardAddedTag
   call WriteString

  NextRewardRow:
   inc ebx
   jmp DrawRewardRows

  DrawSkipAndFooter:
    ;Draw Skip option at row 10
    mov dl, 6
    mov dh, 10
    call Gotoxy
    mov eax, yellow + (BG_COLOR * 16)
    call SetTextColor
    mov edx, OFFSET strRewardSkip
    call WriteString

    ;show current amount of cards in master deck
    mov dl, 4
    mov dh, 13
    call Gotoxy
    mov eax, lightGray + (BG_COLOR * 16)
    call SetTextColor
    mov edx, OFFSET strRewardDeckInfo
    call WriteString
    mov eax, masterDeckCount
    call WriteDec
    mov edx, OFFSET strRewardCardsWord
    call WriteString

    ;pause briefly if a card was selected, so player can verify it was added.
    cmp rewardPickedIdx, -1     ; -1 means no card was selected.
    jne FinishRewardPause

   INVOKE FlushConsoleInputBuffer, hStdIn
  
  RewardInputLoop:      ;Wait for user to select a card reward
   INVOKE ReadConsoleInputA, hStdIn, ADDR inputRec, 1, ADDR eventsRead
   lea esi, inputRec.Event

   cmp inputRec.EventType, KEY_EVENT
   je HandleRewardKey
   cmp inputRec.EventType, MOUSE_EVENT
   je HandleRewardMouse
   jmp RewardInputLoop          ;If nothing happens loop back

  HandleRewardKey:      ; If action committed was a key press jump here
   cmp (KEY_EVENT_RECORD PTR [esi]).bKeyDown, 0
   je RewardInputLoop

   movzx eax, (KEY_EVENT_RECORD PTR [esi]).wVirtualKeyCode
   cmp eax, 1Bh     ; ESC skips reward
   je DoneReward
   cmp eax, 'S'     ;Skips reward 'S'
   je DoneReward

   mov al, (KEY_EVENT_RECORD PTR [esi]).uChar.AsciiChar
   cmp al, '0'  ; '0' also skips reward
   je DoneReward

   ;Invalid Key Presses
   cmp al, '1'
   jl RewardInputLoop
   cmp al, '3'
   jg RewardInputLoop

   sub al, '1'      ;Convert key press of '1' through '3' to '0' through '2'
   movzx ebx, al
   jmp ConfirmRewardPick

  HandleRewardMouse:    ; If action committed was a mouse click jump here
   cmp (MOUSE_EVENT_RECORD PTR [esi]).dwEventFlags, 0
   jne RewardInputLoop
   test (MOUSE_EVENT_RECORD PTR[esi]).dwButtonState, 0001h
   jz RewardInputLoop

   mov eax, (MOUSE_EVENT_RECORD PTR [esi]).dwMousePosition
   shr eax, 16      ;EAX is the clicked Y row
   cmp eax, 10      ;Row 10 is the skip reward row.
   je DoneReward

   cmp eax, 6
   jl RewardInputLoop
   cmp eax, 8
   jg RewardInputLoop

   sub eax, 6
   mov ebx, eax     ;Convert rows '6' through '8' to slots '0' through '2'

  ConfirmRewardPick:
   mov rewardPickedIdx, ebx
   mov al, rewardChoices[ebx]
   mov edi, masterDeckCount
   mov masterDeck[edi], al
   inc masterDeckCount
   jmp DrawRewardScreen     ;redraw to show card added to deck.

  FinishRewardPause:
   mov eax, 450
   call Delay

  DoneReward:
   mov eax, lightGray + (BG_COLOR * 16)
   call SetTextColor
   call Clrscr
   ret
 RunCardReward ENDP
 END