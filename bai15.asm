.data
    nhap_x: .asciiz "Nhap so thu nhat: "
    nhap_y: .asciiz "Nhap so thu hai: "
    k_tong: .asciiz "\nTong: "
    k_hieu: .asciiz "\nHieu: "
    k_tich: .asciiz "\nTich: "
    k_thg:  .asciiz "\nThuong: "
    k_du:   .asciiz " du "
    Z:      .word 0

.text
main:
    li $v0, 4
    la $a0, nhap_x
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    li $v0, 4
    la $a0, nhap_y
    syscall
    li $v0, 5
    syscall
    move $s1, $v0

    # SUM(X, Y, &Z)
    move $a0, $s0
    move $a1, $s1
    la $a2, Z
    jal SUM

    li $v0, 4
    la $a0, k_tong
    syscall
    lw $a0, Z
    li $v0, 1
    syscall

    # Hieu
    move $a0, $s0
    move $a1, $s1
    jal SUB_PROC
    move $t0, $v0
    li $v0, 4
    la $a0, k_hieu
    syscall
    move $a0, $t0
    li $v0, 1
    syscall

    # Tich
    move $a0, $s0
    move $a1, $s1
    jal MUL_PROC
    move $t0, $v0
    li $v0, 4
    la $a0, k_tich
    syscall
    move $a0, $t0
    li $v0, 1
    syscall

    # Thuong va du
    move $a0, $s0
    move $a1, $s1
    jal DIV_PROC
    move $t0, $v0
    move $t1, $v1
    li $v0, 4
    la $a0, k_thg
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, k_du
    syscall
    move $a0, $t1
    li $v0, 1
    syscall

    li $v0, 10
    syscall

SUM:
    add $t0, $a0, $a1
    sw $t0, 0($a2)
    jr $ra

SUB_PROC:
    sub $v0, $a0, $a1
    jr $ra

MUL_PROC:
    mult $a0, $a1
    mflo $v0
    jr $ra

DIV_PROC:
    div $a0, $a1
    mflo $v0
    mfhi $v1
    jr $ra
