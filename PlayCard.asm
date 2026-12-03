.386
.model flat, stdcall
INCLUDE Irvine32.inc
INCLUDE GameData.inc

.data
; energy cost table indexed for cards 1 through 23
 cardCostTable	BYTE 1, 1, 2			; Strike, Defend, Bash
				BYTE 1, 2, 1, 0, 2		; Overclock, Firewall, Zeroday, cache-hit, core dump
				BYTE 1, 1, 2, 1, 0		; mem leak, thread pool, deadlock, stack smash, bit shift
				BYTE 3, 1, 1, 0, 1		; kernel panic, hot patch, garbage coll, inline asm, branch predict
				BYTE 2, 1, 2, 1, 2		; Pipline flush, rootkit, sandbox, syscall, hardreboot
; jump table for all card effects.
cardJumpTable   DWORD OFFSET Eff_Strike, OFFSET Eff_Defend, OFFSET Eff_Bash
                DWORD OFFSET Eff_Overclock, OFFSET Eff_Firewall, OFFSET Eff_ZeroDay, OFFSET Eff_CacheHit, OFFSET Eff_CoreDump
                DWORD OFFSET Eff_MemLeak, OFFSET Eff_ThreadPool, OFFSET Eff_Deadlock, OFFSET Eff_StackSmash, OFFSET Eff_BitShift
                DWORD OFFSET Eff_KernelPanic, OFFSET Eff_HotPatch, OFFSET Eff_GarbageColl, OFFSET Eff_InlineASM, OFFSET Eff_BranchPred
                DWORD OFFSET Eff_PipelineFlush, OFFSET Eff_Rootkit, OFFSET Eff_Sandbox, OFFSET Eff_Syscall, OFFSET Eff_Reboot

.code
PlayCard PROC USES eax ebx ecx edx esi edi
 ; takes eax in as input where it equals the hand slot / card played.
 mov esi, eax		; ESI is hand slot index
 cmp esi, handCount
 jge DonePlayCard

 movzx ebx, handPile[esi]	; ebx = Card ID (1...23)
 cmp ebx, 1
 jl DonePlayCard
 cmp ebx, 23
 jg DonePlayCard

 movzx ecx, cardCostTable[ebx-1]	; ecx is energy cost
 cmp playerEnergy, ecx
 jl DonePlayCard					; Not enough energy, ignore play

 sub PlayerEnergy, ecx				; deduct energy of card played
 mov edi, esi						;remove card from handPile by shifting subsequence cards left.

 ShiftHandLoop:
  mov eax, edi
  inc eax
  cmp eax, handCount
  jge FinishHandRemove
  mov dl, handPile[eax]
  mov handPile[edi], dl
  inc edi
  jmp ShiftHandLoop

 FinishHandRemove:
  dec handCount

  ;send card to discard pile, skip this step if card exhausts, like with HotPatch and InlineASM
  cmp ebx, CARD_HOT_PATCH
  je DispatchEffect
  cmp ebx, CARD_INLINE_ASM
  je DispatchEffect

  mov edi, discardCount
  mov discardPile[edi], bl
  inc discardCount

 DispatchEffect:		;jmp to card effect handler from the jump table.
  mov eax, cardJumpTable[ebx*4-4]
  jmp eax
 
 ;Starter Card ( 1, 2, 3 )
 Eff_Strike::
  mov eax, 6
  call DealDamageToEnemy
  jmp DonePlayCard

 Eff_Defend::
  mov eax, 5
  call GainPlayerBlock
  jmp DonePlayCard

 Eff_Bash::
  mov eax, 8
  call DealDamageToEnemy
  add enemyVulnerable, 2
  jmp DonePlayCard

 ; Draftable card catalog
 Eff_Overclock::		; Draw 2 cards
  call DrawOneCard
  call DrawOneCard
  jmp DonePlayCard

 Eff_Firewall::		; Gain 12 block, draw 1 card
  mov eax, 12
  call GainPlayerBlock
  call DrawOneCard
  jmp DonePlayCard

 Eff_ZeroDay::		; Deal 10 Damage, then apply 2 vulnerable
  mov eax,10
  call DealDamageToEnemy
  add enemyVulnerable, 2
  jmp DonePlayCard
 
 Eff_CacheHit::		; Deal 4 Damage, Draw One card
  mov eax, 4
  call DealDamageToEnemy
  call DrawOneCard
  jmp DonePlayCard
 
 Eff_CoreDump::		; Deal 18 Damage
  mov eax, 18
  call DealDamageToEnemy
  jmp DonePlayCard

 Eff_MemLeak::		; Decrease enemy strength by 2
  sub enemyStrength,2
  cmp enemyStrength,0
  jge DonePlayCard
  mov enemyStrength,0
  jmp DonePlayCard

 Eff_ThreadPool::	; Deal 5 Damage to enemy twice
  mov eax, 5
  call DealDamageToEnemy
  mov eax, 5
  call DealDamageToEnemy
  jmp DonePlayCard

 Eff_Deadlock::		; Gain 10 Block, inflict 2 weakness to enemy
  mov eax, 10
  call GainPlayerBlock
  add enemyWeak, 2
  jmp DonePlayCard

 Eff_StackSmash::	; Deal 6 Damage, gain 6 block
  mov eax, 6
  call DealDamageToEnemy
  mov eax, 6
  call GainPlayerBlock
  jmp DonePlayCard
 
 Eff_BitShift::		; Gain 4 block, Draw One card
  mov eax, 4
  call GainPlayerBlock
  call DrawOneCard
  jmp DonePlayCard

 Eff_KernelPanic::	; Deal 26 Damage
  mov eax, 26
  call DealDamageToEnemy
  jmp DonePlayCard

 Eff_HotPatch::		; Heal 6 HP
  add playerHP, 6
  mov eax, playerMaxHP
  cmp playerHP, eax
  jle DonePlayCard
  mov playerHP, eax
  jmp DonePlayCard

 Eff_GarbageColl::	; Gain 8 Block, Draw One card
  mov eax, 8
  call GainPlayerBlock
  call DrawOneCard
  jmp DonePlayCard

 Eff_InlineASM::		; Add One energy
  inc playerEnergy
  jmp DonePlayCard

 Eff_BranchPred::	; Deal 8 damage, draw one card
  mov eax, 8
  call DealDamageToEnemy
  call DrawOneCard
  jmp DonePlayCard

 Eff_PipelineFlush::	;Deal 14 Damage, then apply Weak
  mov eax, 14
  call DealDamageToEnemy
  inc enemyWeak
  jmp DonePlayCard

 Eff_Rootkit::		; Add 2 Strength to Player
  add playerStrength, 2
  jmp DonePlayCard

 Eff_Sandbox::		; Gain 15 Block
  mov eax, 15
  call GainPlayerBlock
  jmp DonePlayCard

 Eff_SysCall::		; Deal 8 Damage
  mov eax,9
  call DealDamageToEnemy
  jmp DonePlayCard

 Eff_Reboot::		; Gain 12 Block, Heal 4
 mov eax, 12
 call GainPlayerBlock
 add playerHP, 4
 mov eax, playerMaxHP
 cmp playerHP, eax
 jle DonePlayCard
 mov playerHP, eax
 jmp DonePlayCard

 DonePlayCard:
  ret
PlayCard ENDP

GainPlayerBlock PROC		; Takes in EAX as input
 add playerBlock, eax
 ret
GainPlayerBlock ENDP

DealDamageToEnemy PROC USES eax ebx	;Takes in EAX as input
 add eax, playerStrength
 cmp eax, 0
 jge CheckPlayerWeak
 xor eax, eax

 CheckPlayerWeak:
  cmp playerWeak,0
  jle CheckEnemyVuln
  imul eax, 3	; Multiple by 3
  shr eax, 2		; Divide By 4		(*0.75)
 
 CheckEnemyVuln:
  cmp enemyVulnerable,0
  jle ApplyEnemyBlock
  imul eax, 3
  shr eax, 1
 
 ApplyEnemyBlock:
  mov ebx, enemyBlock
  cmp ebx, eax
  jge EnemyBlockedAll

  sub eax, ebx
  mov enemyBlock, 0
  sub enemyHP, eax
  cmp enemyHp, 0
  jge DoneEnemyDmg
  mov enemyHP, 0
  jmp DoneEnemyDmg
 
 EnemyBlockedAll:
  sub enemyBlock, eax

 DoneEnemyDmg:
  ret
DealDamageToEnemy ENDP
END
