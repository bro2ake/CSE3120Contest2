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
monster1 BYTE "                     _,--~~~,
                       .'        `.
                       |           ;
                       |           :
                      /_,-==/     .'
                    /'`\*  ;      :      
                  :'    `-        :      
            