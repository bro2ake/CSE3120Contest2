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
   ResetRewardPool;
    cmp esi, CATALOG_SIZE
    jge RollThreeCards
    mov eax, esi
    mov catalogPool[esi], al
    inc esi
    jmp ResetRewardPool

  RunCardReward ENDP
  END
