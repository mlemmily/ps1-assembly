.psx
.create "ps1.bin", 0x80010000
.org 0x80010000

IO_BASE_ADDR equ 0x1F80

GP0 equ 0x1810
GP1 equ 0x1814

TIMER equ 3763200
COLOR equ 0
Main:
    lui $t0, IO_BASE_ADDR

    li $t1, 0x00000000; #resets gpu
    sw $t1, GP1($t0); #writes packets to gp1

    li $t1, 0x03000000; #03 = display
    sw $t1, GP1($t0); #writing to gp1

    li $t1, 0x08000001; #08 display mode, 320x240, 15bit, ntsc
    sw $t1, GP1($t0); #write gp1

    li $t1, 0x06C60260; #hrz range
    sw $t1, GP1($t0); #write gp1

    li $t1, 0x07042018; # vert display range
    sw $t1, GP1($t0); #write gp1


    li $t1, 0xE1000400; #E1 = Draw Mode Settings
    sw $t1, GP0($t0); #Write to GP0

    li $t1, 0xE3000000; #E3 = Drawing Area TopLeft - 0bYYYYYYYYYYXXXXXXXXXX (10 bits for Y and X)
    sw $t1, GP0($t0); #Write to GP0

    li $t1, 0xE403BD3F; #E4 = Drawing area BottomRight - 0bYYYYYYYYYYXXXXXXXXXX (10 bits for X=319 and Y=239)
    sw $t1, GP0($t0); #Write to GP0

    li $t1, 0xE5000000; #E5 = Drawing Offset - 0bYYYYYYYYYYYXXXXXXXXXXXX (X=0, Y=0)
    sw $t1, GP0($t0); #Write to GP0

    li $t1, 0x200000FF; ##sets default red
    li $t2, 0; # sets default colour num

triangle:
    sw $t1, GP0($t0);

    li $t1, 0x00640014; # triangle left corner
    sw $t1, GP0($t0);

    li $t1, 0x0064003C; # triangle right corner
    sw $t1, GP0($t0);

    li $t1, 0x00A00020; # triangle bottom corner
    sw $t1, GP0($t0);

    li $t3, TIMER;
    j delay;

delay:
    addiu $t3, $t3, -1;   #reduces timer
    bne   $t3, $zero, delay;
    nop; #must come after a branch,,,
    addiu $t2, $t2, 1;
    nop;

    li $t1, 0x200000FF;
    beq $t2, 0, triangle; #red triangle
    nop;

    li $t1, 0x2000FFFF;
    beq $t2, 1, triangle; #yellow triangle
    nop;
    
    li $t1, 0x20FFFFFF;
    beq $t2, 2, triangle; #white triangle
    nop;

    li $t1, 0x200000FF;
    li $t2, 0;
    j triangle;
.close
