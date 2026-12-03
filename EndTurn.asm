.386
.model flat, stdcall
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
  ; total damage is enemyIntentVal + enemyStrength
  mov eax, enemyIntentVal
  add eax, enemyStrength

  ; Apply weak (-25% damage is equal to * 3/4)) if enemy is weak
  cmp enemyWeak,0
  jle CheckPlayerVuln
  imul eax, 3 ; Multiply by 3
  shr eax, 2 ; divide by 2^2 (4)

 CheckPlayerVuln:
  ; +50% more damage if player is vulnerable
  cmp playerVulnerable, 0
  jle ApplyBlockToPlayer
  imul eax, 3	;Multiply by 3
  shr eax,1		; divide by 2
 
 ApplyBlockToPlayer:
  mov ebx, playerBlock
  cmp ebx, eax
  jge BlockAbsorbedAll	;no real damage taken

  sub eax, ebx
  mov playerBlock,0
  sub playerHP, eax
  jge TickStatuses	;If still alive move to next section
  mov playerHP,0	; If not alive, move playerHP to 0
  jmp TickStatuses

 BlockAbsorbedAll:
  sub playerBlock, eax
  jmp TickStatuses

 ExecEnemyDefend:	;add block to enemy for next turn
  mov eax, enemyIntentVal
  add enemyBlock,eax
  jmp TickStatuses

 ExecEnemyBuff:
  mov eax, enemyIntentVal
  add enemyStrength, eax

 TickStatuses:
  ; decrement vulnerable and weakness counters at end of turn
  cmp playerVulnerable,0
  jle Skip1
  dec playerVulnerable
 Skip1:
  cmp playerWeak,0
  jle Skip2
  dec playerWeak
 Skip2:
  cmp enemyVulnerable,0
  jle Skip3
  dec enemyVulnerable
 Skip3:
  cmp enemyWeak,0
  jle QueueNextIntent
  dec enemyWeak
 
 QueueNextIntent:
  inc enemyTurnIndex
  mov eax, currentStage
  cmp eax,0
  je AIStage0
  cmp eax,1
  je AIStage1
  jmp AIStage2

  AIStage0:	;Firewall Sentry: alternates between Attack 8 -> Attack 11 -> Defend 6
   mov eax, enemyTurnIndex
   xor edx, edx
   mov ebx, 3
   div ebx
   cmp edx,0
   je S0M0
   cmp edx, 1
   je S0M1
   jmp S0M2

   S0M0:	;Attack 8
    mov EnemyIntentType, INTENT_ATTACK
    mov enemyIntentVal, 8
    ret
   S0M1:	;Attack 11
    mov EnemyIntentType, INTENT_ATTACK
    mov enemyIntentVal, 11
    ret
   S0M2:	;Defend 6
   mov EnemyIntentType, INTENT_DEFEND
   mov enemyIntentVal, 6
   ret

  AIStage1: ;Kernel Daemon: alternates between Defend 12 -> Attack 14 -> Buff +2 Strength
   mov eax, enemyTurnIndex
   xor edx, edx
   mov ebx, 3
   div ebx
   cmp edx,0
   je S1M0
   cmp edx, 1
   je S1M1
   jmp S1M2

   S1M0:    ;Defend 12
   mov EnemyIntentType, INTENT_DEFEND
   mov enemyIntentVal, 12
   ret
   S1M1:    ; Attack 14
   mov EnemyIntentType, INTENT_ATTACK
   mov enemyIntentVal, 14
   ret
   S1M2:    ; Buff +2 Strength
   mov EnemyIntentType, INTENT_BUFF
   mov enemyIntentVal, 2
   ret

  AIStage2: ;Assembly of God: alternates between Attack 14 -> Buff +3 Strength -> Heavy Attack 20
   mov eax, enemyTurnIndex
   xor edx, edx
   mov ebx, 3
   div ebx
   cmp edx,0
   je S2M0
   cmp edx, 1
   je S2M1
   jmp S2M2

   S2M0:    ;Attack 14
   mov EnemyIntentType, INTENT_ATTACK
   mov enemyIntentVal, 14
   ret
   S2M1:    ;Buff +3 Strength
   mov EnemyIntentType, INTENT_BUFF
   mov enemyIntentVal, 3
   ret
   S2M2:    ; Heavy Attack 20
   mov EnemyIntentType, INTENT_ATTACK
   mov enemyIntentVal, 20
   ret
EndTurn ENDP
END
