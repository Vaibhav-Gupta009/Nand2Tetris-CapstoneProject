
// Box.asm (K=09)
// Starting row: 9
// Starting address: 16672
// Width: 16 pixels
// Height: 20 rows

(MAIN)
@KBD
D=M
@SET_BLACK
D;JNE

@0
D=A
@fill
M=D
@DRAW
0;JMP

(SET_BLACK)
@1
D=-A
@fill
M=D

(DRAW)
@16672
D=A
@ptr
M=D

@20
D=A
@row_count
M=D

(DRAW_ROW)
@fill
D=M
@ptr
A=M
M=D

@32
D=A
@ptr
M=D+M

@row_count
M=M-1
D=M
@DRAW_ROW
D;JGT

@MAIN
0;JMP
