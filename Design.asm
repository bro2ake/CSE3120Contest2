.386
.model flat, stdcall
option casemap:none
; RenderScreen.asm - Win32 Console UI and Menu Rendering
INCLUDE Irvine32.inc
INCLUDE Constants.inc
INCLUDE Structs.inc
INCLUDE GameData.inc
.data
; monster 1 stuff
monster1 BYTE "                                       _,--~~~ ",0
monster2 BYTE "                                     .'    `.  ",0
monster3 BYTE "                                   /' .  .  \` ",0 
monster4 BYTE "                                   |           |  ",0
monster5 BYTE "                                   |           :   ",0
monster6 BYTE "                                  /_,-==/     .'  ",0
monster7 BYTE "                                 /'`\*  ;      :   ",0
monster8 BYTE "                                 :'    `-        :   ",0
monster9 BYTE "                                 `~*,'     .     :   ",0
monster10 BYTE "                                :__.,._  `;  :       ",0
monster11 BYTE "                                 `\'    )  '  `,      ",0
monster12 BYTE "                                     \-/  '     )      ",0
monster13 BYTE "                                     :'          \ _   ",0
monster14 BYTE "                                    `~---,-~    `,)    ",0
monster15 BYTE "                                 `~---,-~    `,)    ",0
monster16 BYTE "    \---__ `;~~~-------------~~~(| _-'    `,",0
monster17 BYTE "  ---, ' \`-._____     _______.---'         \",0
monster18 BYTE " \--- `~~-`,      ~~~~~~                     `,",0
monster19 BYTE "\----      )                                   \",0
monster20 BYTE "\----.  __ /                                    `-",0
monster21 BYTE " \----'` -~____  ",0
monster22 BYTE "               ~~~~~--------,.___     -FIRE SENTRY",0
monster23 BYTE "                                 ```\_",0


;second monster stuff
kernel_daemon1 BYTE "                        __,-----,,,,  ,,,--------,__  ",0
kernel_daemon2 BYTE "                     _-/|\\/|\\/|\\\|\//\\\//|/|//|\\_ ",0
kernel_daemon3 BYTE "                    /|\/\//\\\\\\\\\\//////////////\\\\ ",0
kernel_daemon4 BYTE "                  //|//           \\\///            |\\|\  ",0
kernel_daemon5 BYTE "                  //|//           \\\///            |\\|\ ",0
kernel_daemon6 BYTE "                 ///|\/             \/               \|\|\ ",0
kernel_daemon7 BYTE "                |/|//                                 |\\|\   ",0
kernel_daemon8 BYTE "                |/|/                                    \|\|\ ",0
kernel_daemon9 BYTE "                ///;    ,,=====,,,  ~~-~~  ,,,=====,,    ;|\|\ ",0
kernel_daemon10 BYTE "               |/|/   '""          `'     '""          ""'   ;|\|",0
kernel_daemon11 BYTE "              ||/`;   _--~~~~--__         __--~~~~--_   ;/|\|       ",0
kernel_daemon12 BYTE "              /|||;  :  /       \~~-___-~~/       \  :  ;|\|      ",0
kernel_daemon13 BYTE "              /\|;    -_\  (o)  / ,'; ;', \  (o)  /_-    ;||    ",0
kernel_daemon14 BYTE "                |\|;      ~-____--~'  ; ;  '~--____-~      ;\|     ",0
kernel_daemon15 BYTE "                ||;            ,`   ;   ;   ',            ;||    ",0
kernel_daemon16 BYTE "                 |\ ;        ,'`    (  _  )    `',        ;/|__   ",0
kernel_daemon17 BYTE "           _,-~###\|/;    ,'`        ~~ ~~        `',    ;|\###~-,_    ",0
kernel_daemon18 BYTE "        ,'#########||;  '                           '  ;\|/#######`, ",0
kernel_daemon19 BYTE "        .############; ,         _--~~-~~--_           ;#############'. ",0
kernel_daemon20 BYTE "        ,-' `;-,########;        ,; |_| | |_| ;,       ;;########,-;' `-,  ",0
kernel_daemon21 BYTE "             ;@`,######;       ;_| :%`~'~'%: |_;       ;######,'@;      ",0
kernel_daemon22 BYTE "              ;@@`,#####;     :%%`\/%%%%%%%\/'%%:     ;#####,'@@;        ",0
kernel_daemon23 BYTE "               ;@@@`,####;     :%%%%%%%%%%%%%%%;     ;####,'@@@;       - KERNEL DAEMON  ",0
kernel_daemon24 BYTE "                ;@@@@`,###;     ;./\_%%%%%_/\.;     ;####,@@@@;              ",0
kernel_daemon25 BYTE "             _-'@@@@@@@@;-~;     ~~--|~|~|--~~     ;~--;@@@@@@@'-_                ",0
kernel_daemon26 BYTE "         _,-'@@@@@@@@@@@@;  ;        ~~~~~        ;   ;@@@@@@@@@@@`-,_",0
kernel_daemon27 BYTE "        ,~@@@@@@@@@@@@@@@@@;  \`~--__         __--~/  ;@@@@@@@@@@@@@@@@~,   ",0
kernel_daemon28 BYTE "        @@@@@@@@@@@@@@@@@@@@;   \   ~~-----~~    /   ;@@@@@@@@@@@@@@@@@@@  ",0
kernel_daemon29 BYTE "        @@@@@@@@@@@@@@@@@@@@@~-_  \  /  |  \   /  _-~@@@@@@@@@@@@@@@@@@@@   ",0
kernel_daemon30 BYTE "        @@@@@@@@@@@@@@@@@@@@@@@@~~-\/   |   \/ -~~@@@@@@@@@@@@@@@@@@@@@@@   ",0
kernel_daemon31 BYTE "        @@@@@@@@@@@@@@@@@@@@@@@(=)=;==========;=(=)@@@@@@@@@@@@@@@@@@@@@@ ",0
kernel_daemon32 BYTE "        @@@@@@@@@@@@@@@@@@@@@@@@@@@;    |     ;@@@@@@@@@@@@@@@@@@@@@@@@@@   ",0

boss1 BYTE "ASSEMBLY OF GOD",0
boss2 BYTE "     ,     .",0
boss3 BYTE "        /(     )\               A",0
boss4 BYTE "   .--.( `.___.' ).--.         /_\",0
boss5 BYTE "   `._ `%_&%#%$_ ' _.'     /| <___> |\",0
boss6 BYTE "      `|(@\*%%/@)|'       / (  |L|  ) \",0
boss7 BYTE "       |  |%%#|  |       J d8bo|=|od8b L",0
boss8 BYTE "        \ \$#%/ /        | 8888|=|8888 |",0
boss9 BYTE "        |\|%%#|/|        J Y8P""|=|""Y8P F",0
boss10 BYTE "        | (.""."")%|         \ (  |L|  ) /",0
boss11 BYTE "    ___.'  `-'  `.___      \|  |L|  |/",0
boss12 BYTE "  .'#*#`-       -'$#*`.       / )|",0
boss13 BYTE " /#%^#%*_ *%^%_  #  %$%\    .J (__)",0
boss14 BYTE " #&  . %%%#% ###%*.   *%\.-'&# (__)",0
boss15 BYTE " %*  J %.%#_|_#$.\J* \ %'#%*^  (__)",0
boss16 BYTE " *#% J %$%%#|#$#$ J\%   *   .--|(_)",0
boss17 BYTE " |%  J\ `%%#|#%%' / `.   _.'   |L|",0
boss18 BYTE " |#$%||` %%%$### '|   `-'      |L|",0
boss19 BYTE "(#%%||` #$#$%%% '|            |L|",0
boss20 BYTE " | ##||  $%%.%$%  |            |L|",0
boss21 BYTE " |$%^||   $%#$%   |  VK/cf     |L|",0
boss22 BYTE " |&^ ||  #%#$%#%  |            |L|",0
boss23 BYTE " |#$*|| #$%$$#%%$ |\           |L|",0
boss24 BYTE " ||||||  %%(@)$#  |\\          |L|",0
boss25 BYTE " `|||||  #$$|%#%  | L|         |L|",0
boss26 BYTE "      |  #$%|$%%  | ||l        |L|",0
boss27 BYTE "      |  ##$H$%%  | |\\        |L|",0
boss28 BYTE "      |  #%%H%##  | |\\|       |L|",0
boss29 BYTE "      |  ##% $%#  | Y|||       |L|",0
boss30 BYTE "      J $$#* *%#% L  |E/",0
boss31 BYTE "      (__ $F J$ __)  F/",0
boss32 BYTE "      J#%$ | |%%#%L",0
boss33 BYTE "      |$$%#& & %%#|",0
boss34 BYTE "      J##$ J % %%$F",0
boss35 BYTE "       %$# * * %#&",0
boss36 BYTE "       %#$ | |%#$%",0
boss37 BYTE "     /#$# /   \ %$%\ ",0
boss38 BYTE "    ooooO'     `Ooooo    ",0

; ---- pointer tables ----
monsterTable DWORD OFFSET monster1
            DWORD OFFSET monster2
            DWORD OFFSET monster3
            DWORD OFFSET monster4
            DWORD OFFSET monster5
            DWORD OFFSET monster6
            DWORD OFFSET monster7
            DWORD OFFSET monster8
            DWORD OFFSET monster9
            DWORD OFFSET monster10
            DWORD OFFSET monster11
            DWORD OFFSET monster12
            DWORD OFFSET monster13
            DWORD OFFSET monster14
            DWORD OFFSET monster15
            DWORD OFFSET monster16
            DWORD OFFSET monster17
            DWORD OFFSET monster18
            DWORD OFFSET monster19
            DWORD OFFSET monster20
            DWORD OFFSET monster21
            DWORD OFFSET monster22
            DWORD OFFSET monster23
kernelDaemonTable DWORD OFFSET kernel_daemon1
            DWORD OFFSET kernel_daemon2
            DWORD OFFSET kernel_daemon3
            DWORD OFFSET kernel_daemon4
            DWORD OFFSET kernel_daemon5
            DWORD OFFSET kernel_daemon6
            DWORD OFFSET kernel_daemon7
            DWORD OFFSET kernel_daemon8
            DWORD OFFSET kernel_daemon9
            DWORD OFFSET kernel_daemon10
            DWORD OFFSET kernel_daemon11
            DWORD OFFSET kernel_daemon12
            DWORD OFFSET kernel_daemon13
            DWORD OFFSET kernel_daemon14
            DWORD OFFSET kernel_daemon15
            DWORD OFFSET kernel_daemon16
            DWORD OFFSET kernel_daemon17
            DWORD OFFSET kernel_daemon18
            DWORD OFFSET kernel_daemon19
            DWORD OFFSET kernel_daemon20
            DWORD OFFSET kernel_daemon21
            DWORD OFFSET kernel_daemon22
            DWORD OFFSET kernel_daemon23
            DWORD OFFSET kernel_daemon24
            DWORD OFFSET kernel_daemon25
            DWORD OFFSET kernel_daemon26
            DWORD OFFSET kernel_daemon27
            DWORD OFFSET kernel_daemon28
            DWORD OFFSET kernel_daemon29
            DWORD OFFSET kernel_daemon30
            DWORD OFFSET kernel_daemon31
            DWORD OFFSET kernel_daemon32

boss_table DWORD OFFSET boss1
          DWORD OFFSET boss2
          DWORD OFFSET boss3
          DWORD OFFSET boss4
          DWORD OFFSET boss5
          DWORD OFFSET boss6
          DWORD OFFSET boss7
          DWORD OFFSET boss8
          DWORD OFFSET boss9
          DWORD OFFSET boss10
          DWORD OFFSET boss11
          DWORD OFFSET boss12
          DWORD OFFSET boss13
          DWORD OFFSET boss14
          DWORD OFFSET boss15
          DWORD OFFSET boss16
          DWORD OFFSET boss17
          DWORD OFFSET boss18
          DWORD OFFSET boss19
          DWORD OFFSET boss20
          DWORD OFFSET boss21
          DWORD OFFSET boss22
          DWORD OFFSET boss23
          DWORD OFFSET boss24
          DWORD OFFSET boss25
          DWORD OFFSET boss26
          DWORD OFFSET boss27
          DWORD OFFSET boss28
          DWORD OFFSET boss29
          DWORD OFFSET boss30
          DWORD OFFSET boss31
          DWORD OFFSET boss32
          DWORD OFFSET boss33
          DWORD OFFSET boss34
          DWORD OFFSET boss35
          DWORD OFFSET boss36
          DWORD OFFSET boss37
          DWORD OFFSET boss38

.code
MONSTER_LINES EQU 23
MONSTER_WIDTH EQU 55
KERNEL_LINES  EQU 32
KERNEL_WIDTH  EQU 88    
BOSS_LINES    EQU 38
BOSS_WIDTH    EQU 42    
;drawings for the first boss
DrawArtRight PROC USES eax ebx ecx edx esi edi
    mov edi, eax              ; save color
    call GetMaxXY             ; AX = rows, DX = columns
    sub dx, bx                ; start column = columns - width
    jns ColumnOK
    xor dx, dx
ColumnOK:
    mov bh, dl                ; bh = start column

    ; clamp: don't draw more lines than the screen has
    movzx eax, ax             ; AX rows -> EAX
    cmp ecx, eax
    jle LinesOK
    mov ecx, eax              ; truncate line count
LinesOK:

    mov eax, edi
    call SetTextColor
    mov bl, 1
MonsterLoop:
    mov dl, bh
    mov dh, bl
    call Gotoxy
    mov edx, [esi]
    push ecx
    call WriteString
    pop ecx
    add esi, 4
    inc bl
    loop MonsterLoop
    ret
DrawArtRight ENDP
DrawMonster1 PROC USES eax ebx ecx esi
    mov esi, OFFSET monsterTable
    mov ecx, MONSTER_LINES
    mov ebx, MONSTER_WIDTH
    mov eax, lightRed + (BG_COLOR * 16)
    call DrawArtRight
    ret
DrawMonster1 ENDP
DrawKernelDaemon PROC USES eax ebx ecx esi
    mov esi, OFFSET kernelDaemonTable
    mov ecx, KERNEL_LINES
    mov ebx, KERNEL_WIDTH
    mov eax, lightCyan + (BG_COLOR * 16)
    call DrawArtRight
    ret
DrawKernelDaemon ENDP
DrawBoss PROC USES eax ebx ecx esi
    mov esi, OFFSET boss_table
    mov ecx, BOSS_LINES
    mov ebx, BOSS_WIDTH
    mov eax, lightMagenta + (BG_COLOR * 16)
    call DrawArtRight
    ret
DrawBoss ENDP
END
