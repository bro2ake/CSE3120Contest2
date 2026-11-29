INCLUDE Irvine32.inc
INCLUDE GameData.inc

.code
EndTurn PROC USES eax ebx ecx edx esi
 ; Move all remaining cards in hand into discard
 xor esi,esi
 mov ecx, handCount
 DiscardHandLoop:
  cmp esi, ecx
  jge Clearhand
  mov al, handPile[esi]
  mov edx, discardCount
  mov discardPile[edx],al
  inc discardCount
  inc esi
  jmp DiscardHandLoop

 ClearHand:
  mov handCount,0	;reset card count value
  mov enemyBlock,0	; reset enemy block value

  ;Execute enemies current intent
  mov eax, enemyIntentType
  cmp eax, INTENT_ATTACK
  je ExecEnemyAttack
  cmp eax, INTENT_DEFEND
  je ExecEnemyDefend
  cmp eax, INTENT_BUFF
  je ExecEnemyBuff
  jmp TickStatuses
 
 ExecEnemyAttack:

 ExecEnemyDefend:

 ExecEnemyBuff:

EndTurn ENDP
END
