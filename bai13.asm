.data
    m_vao:     .asciiz "Nhap vao mot chuoi: "
    m_nguoc:   .asciiz "Chuoi nguoc la: "
    day_ky_tu: .space 128

.text
main:
    li $v0, 4
    la $a0, m_vao
    syscall

    li $v0, 8
    la $a0, day_ky_tu
    li $a1, 128
    syscall

    la $s0, day_ky_tu
    li $s1, 0
    li $t1, 10
day_stack:
    lb $t0, 0($s0)
    beqz $t0, xuat_nguoc
    beq $t0, $t1, xuat_nguoc
    addi $sp, $sp, -4
    sw $t0, 0($sp)
    addi $s1, $s1, 1
    addi $s0, $s0, 1
    j day_stack

xuat_nguoc:
    li $v0, 4
    la $a0, m_nguoc
    syscall

lay_stack:
    beqz $s1, xong
    lw $a0, 0($sp)
    addi $sp, $sp, 4
    li $v0, 11
    syscall
    addi $s1, $s1, -1
    j lay_stack

xong:
    li $v0, 10
    syscall
