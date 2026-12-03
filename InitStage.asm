.386
.model flat, stdcall
INCLUDE Irvine32.inc
INCLUDE GameData.inc

.code
InitStage PROC USES eax ecx esi
 ; Reset all player stats that are not preserved across stages
 mov playerBlock,0
 mov playerStrength,0
 mov playerVulnerable,0
 mov playerWeak,0
 mov eax, maxEnergy
 mov playerEnergy,eax

 ; Reset enemy modifiers
 mov enemyBlock,0
 mov enemyStrength,0
 mov enemyVulnerable,0
 mov enemyWeak,0
 mov enemyTurnIndex,0

 ; Reset card piles
 mov handCount,0
 mov discardCount,0
 mov stageClearedFlag,0

 ; Configure stage specific stats
 mov eax, currentStage
 cmp eax,0
 je SetupStage1
 cmp eax,1
 je SetupStage2
 jmp SetupStage3

 SetupStage1:
 ; The Mantissa, (45 HP, opens with 8 DMG attack)
 mov enemyNamePtr, OFFSET strEnemy1
 mov enemyMaxHP, 45
 mov enemyHP, 45
 mov enemyIntentType, INTENT_ATTACK
 mov enemyIntentVal, 8
 jmp CopyMasterToDraw

 SetupStage2:
 ; Kernel Daemon (75 HP, opens with 12 Block)
 mov enemyNamePtr, OFFSET strEnemy2
 mov enemyMaxHP, 75
 mov enemyHP, 75
 mov enemyIntentType, INTENT_DEFEND
 mov enemyIntentVal,12	;12 Block
 jmp CopyMasterToDraw

 SetupStage3:
 ;Assembly of God (115 HP, opens with 14 DMG attack)
 mov enemyNamePtr, OFFSET strEnemy3
 mov enemyMaxHP, 115
 mov enemyHP, 115
 mov enemyIntentType, INTENT_ATTACK
 mov enemyIntentVal,14
 jmp CopyMasterToDraw

 CopyMasterToDraw:
 ; copies the master deck into the draw pile.
 mov ecx, masterDeckCount
 mov drawCount,ecx
 xor esi, esi

 CopyLoop:
  cmp esi, ecx
  jge DoShuffle
  mov al, masterDeck[esi]
  mov drawPile[esi], al
  inc esi
  jmp CopyLoop

 DoShuffle:
  call ShuffleDrawPile
  ret
InitStage ENDP

ShuffleDrawPile PROC USES eax ebx ecx edx
 mov ecx, drawCount
 cmp ecx, 1
 jle DoneShuffle	;nothing to shuffle if there are only 0 or 1 cards

 dec ecx
 ShuffleLoop:
  cmp ecx,0
  jle DoneShuffle

  mov eax, ecx
  inc eax			;upper bound eax+1
  call RandomRange
  ; https://en.wikipedia.org/wiki/Fisher%E2%80%93Yates_shuffle 
  ;swap drawPile[ecx] and drawPile[eax]
  mov bl, drawPile[ecx]
  mov dl, drawPile[eax]
  mov drawPile[ecx], dl
  mov drawPile[eax], bl

  dec ecx
  jmp ShuffleLoop

 DoneShuffle:
  ret
ShuffleDrawPile ENDP
END
