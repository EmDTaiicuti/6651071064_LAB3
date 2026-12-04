.data
    m_n:    .asciiz "Nhap n: "
    ngoac1: .asciiz "[ "
    ngoac2: .asciiz " ] = "
    m_min:  .asciiz "Gia tri nho nhat: "
    m_max:  .asciiz " Gia tri lon nhat: "
    .align 2
    X:      .space 400
    Min:    .word 0
    Max:    .word 0

.text
main:
    li $v0, 4
    la $a0, m_n
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    la $s1, X
    li $t0, 0
nhap_mang:
    bge $t0, $s0, goi_ham
    li $v0, 4
    la $a0, ngoac1
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, ngoac2
    syscall
    li $v0, 5
    syscall
    sw $v0, 0($s1)
    addi $s1, $s1, 4
    addi $t0, $t0, 1
    j nhap_mang

goi_ham:
    la $a0, X
    move $a1, $s0
    la $a2, Min
    la $a3, Max
    jal MinMax

    li $v0, 4
    la $a0, m_min
    syscall
    lw $a0, Min
    li $v0, 1
    syscall

    li $v0, 4
    la $a0, m_max
    syscall
    lw $a0, Max
    li $v0, 1
    syscall

    li $v0, 10
    syscall

MinMax:
    lw $t5, 0($a0)
    lw $t6, 0($a0)
    li $t7, 1
    addi $t0, $a0, 4
vong_mm:
    bge $t7, $a1, luu_mm
    lw $t1, 0($t0)
    bge $t1, $t5, ktra_max
    move $t5, $t1
ktra_max:
    ble $t1, $t6, tang_i
    move $t6, $t1
tang_i:
    addi $t0, $t0, 4
    addi $t7, $t7, 1
    j vong_mm
luu_mm:
    sw $t5, 0($a2)
    sw $t6, 0($a3)
    jr $ra
