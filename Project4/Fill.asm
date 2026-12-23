// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Fill.asm

// Runs an infinite loop that listens to the keyboard input. 
// When a key is pressed (any key), the program blackens the screen,
// i.e. writes "black" in every pixel. When no key is pressed, 
// the screen should be cleared.

// SCREEN_SIZE = 8192
@8192
D=A
@SCREEN_SIZE
M=D

// SCREEN_LIMIT = SCREEN + SCREEN_SIZE
@SCREEN_SIZE
D=M
@SCREEN
D=D+A
@SCREEN_LIMIT
M=D

(BEGIN)
// SCREEN_P = SCREEN
@SCREEN
D=A
@SCREEN_P
M=D

@FILL
M=0

// If RAM[KBD] != 0 , Fill Black
@KBD
D=M
@FILL_BLACK
D;JNE

// Fill white, set bit to 0
(FILL_WHITE)
@FILL
M=0
@FILL_COLOR
0;JMP

// Fill black, set bit to -1
(FILL_BLACK)
@FILL
M=-1
@FILL_COLOR
0;JMP

(FILL_COLOR)
// Check if we have reached the Limit (SCREEN_LIMIT-SCREEN_P == 0), if so exit
@SCREEN_LIMIT
D=M
@SCREEN_P
D=D-M
@END
D;JEQ
// If we are not at the limit, fill in the current RAM location specified by SCREEN_P
// RAM[SCREEN_P] = FILL value
@FILL
D=M
@SCREEN_P
A=M // Do not override the SCREEN_P itself, get the address and change that memory location
M=D
// Increment SCREEN_P , SCREEN_P = SCREEN_P + 1
@SCREEN_P
M=M+1
@FILL_COLOR
0;JMP

(END)
@BEGIN
0;JMP