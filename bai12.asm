.data
    hoi_so:   .asciiz "Nhap so nguyen duong: "
    bao_loi:  .asciiz "invalid Entry"
    khoang:   .asciiz " "
    s0: .asciiz "Zero"
    s1: .asciiz "One"
    s2: .asciiz "Two"
    s3: .asciiz "Three"
    s4: .asciiz "Four"
    s5: .asciiz "Five"
    s6: .asciiz "Six"
    s7: .asciiz "Seven"
    s8: .asciiz "Eight"
    s9: .asciiz "Nine"
    .align 2
    bang_chu: .word s0, s1, s2, s3, s4, s5, s6, s7, s8, s9

.text
main:
    li $v0, 4
    la $a0, hoi_so
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    blez $s0, sai_so

    li $s1, 0
    li $s2, 10
tach_so:
    beqz $s0, in_chu
    div $s0, $s2
    mflo $s0
    mfhi $t0
    addi $sp, $sp, -4
    sw $t0, 0($sp)
    addi $s1, $s1, 1
    j tach_so

in_chu:
    beqz $s1, ket_thuc
    lw $t0, 0($sp)
    addi $sp, $sp, 4
    sll $t0, $t0, 2
    la $t1, bang_chu
    add $t1, $t1, $t0
    lw $a0, 0($t1)
    li $v0, 4
    syscall

    addi $s1, $s1, -1
    beqz $s1, ket_thuc
    li $v0, 4
    la $a0, khoang
    syscall
    j in_chu

sai_so:
    li $v0, 4
    la $a0, bao_loi
    syscall

ket_thuc:
    li $v0, 10
    syscall
