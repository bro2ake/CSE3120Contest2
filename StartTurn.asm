.386
.model flat, stdcall
INCLUDE Irvine32.inc
INCLUDE GameData.inc

.code
StartTurn PROC USES eax ecx
 ; refresh player energy and reset block at start of each turn
 mov eax, maxEnergy
 mov playerEnergy, eax
 mov playerBlock, 0

 ; Draw 5 cards into handPile
 mov ecx, 5
 DrawHandLoop:
  call DrawOneCard
  loop DrawHandLoop
 ret
StartTurn ENDP

DrawOneCard PROC USES eax ecx esi
 ; Prevent hand overflow of 10 cards
 cmp handCount, 10
 jge DoneDraw
 ; Check if drawPile has any available cards
 cmp drawCount,0
 jg PopTopCard
 ; if drawPile is empty, check discardPile to reshuffle
 mov ecx, discardCount
 cmp ecx,0
 jle DoneDraw
 ; Move all cards from discard to draw and shuffle.
 xor esi,esi
 MoveDiscardLoop:
  cmp esi, ecx
  jge FinishReshuffle
  mov al, discardPile[esi]
  mov drawPile[esi],al
  inc esi
  jmp MoveDiscardLoop

 FinishReshuffle: 
  mov drawCount,ecx
  mov discardCount,0
  call ShuffleDrawPile

 PopTopCard:
  ;pop top card (drawPile[drawCount-1])
  dec drawCount
  mov esi, drawCount
  mov al, drawPile[esi]
  cmp al, 1
  jl DoneDraw
  cmp al, 23
  jg DoneDraw

  ;push into handPile
  mov esi, handCount
  mov handPile[esi],al
  inc handCount
 DoneDraw:
  ret
 DrawOneCard ENDP
END
