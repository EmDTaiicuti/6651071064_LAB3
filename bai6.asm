.data
    so1: .asciiz "Nhap so thu nhat: "
    so2: .asciiz "Nhap so thu hai: "
    kq:  .asciiz "So lon hon la: "

.text
main:
    li $v0, 4
    la $a0, so1
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    li $v0, 4
    la $a0, so2
    syscall
    li $v0, 5
    syscall
    move $s1, $v0

    li $v0, 4
    la $a0, kq
    syscall

    slt $t0, $s0, $s1
    beq $t0, $zero, s0_lon
    move $a0, $s1
    j in_kq
s0_lon:
    move $a0, $s0
in_kq:
    li $v0, 1
    syscall

    li $v0, 10
    syscall
