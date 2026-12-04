.data
    nhap_n: .asciiz "Nhap n: "
    ngoac1: .asciiz "[ "
    ngoac2: .asciiz " ] = "
    xuat_m: .asciiz "Mang vua nhap: "
    cach:   .asciiz " "
    .align 2
    mang:   .space 400

.text
main:
    li $v0, 4
    la $a0, nhap_n
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    la $s1, mang
    li $t0, 0
nhap_pt:
    bge $t0, $s0, in_mang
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
    j nhap_pt

in_mang:
    li $v0, 4
    la $a0, xuat_m
    syscall

    la $s1, mang
    li $t0, 0
xuat_pt:
    bge $t0, $s0, thoat
    lw $a0, 0($s1)
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, cach
    syscall

    addi $s1, $s1, 4
    addi $t0, $t0, 1
    j xuat_pt

thoat:
    li $v0, 10
    syscall
