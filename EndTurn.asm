INCLUDE Irvine32.inc
INCLUDE GameData.inc

.code
EndTurn PROC USES eax ebx ecx edx esi
 ; Move all remaining cards in hand into discard
 xor esi,esi
 mov ecx, handCount
 DiscardHandLoop:

 ClearHand:

EndTurn ENDP
END
