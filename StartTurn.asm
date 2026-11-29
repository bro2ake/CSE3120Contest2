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

 ; Check if drawPile has any available cards

 ; if drawPile is empty, check discardPile to reshuffle

 ; Move all cards from discard to draw and shuffle.

 DrawOneCard ENDP
END
