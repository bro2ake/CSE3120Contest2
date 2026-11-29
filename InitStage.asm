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

 ; Configure stage specific stats

 SetupStage1:

 SetupStage2:

 SetupStage3:

InitStage ENDP
END
