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

.code
DrawMonster1 PROC USES eax ebx ecx edx esi
    mov eax, lightRed + (black * 16)
    call SetTextColor
    mov esi, OFFSET monsterTable
    mov ecx, 23
    mov bl, 1 
ColumnOK:
    mov bh, dl                ; bh = start column

    mov eax, lightRed + (black * 16)
    call SetTextColor
    mov esi, OFFSET monsterTable
    mov ecx, 23               ; number of art lines
    mov bl, 1                 ; bl = current row                ; starting row
MonsterLoop:
    mov dl, bh
    mov dh, bl
    call Gotoxy
    mov edx, [esi]            ; edx now holds the string pointer
    call WriteString
    add esi, 4
    inc bl
    loop MonsterLoop
    ret
DrawMonster1 ENDP