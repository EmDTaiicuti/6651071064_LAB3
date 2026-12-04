.data
    m_n:     .asciiz "Nhap n: "
    n1:      .asciiz "[ "
    n2:      .asciiz " ] = "
    m_min:   .asciiz "Gia tri nho nhat: "
    m_max:   .asciiz " Gia tri lon nhat: "
    .align 2
    mang_so: .space 400

.text
main:
    li $v0, 4
    la $a0, m_n
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    la $s1, mang_so
    li $t0, 0
nhap_m:
    bge $t0, $s0, tim_mm
    li $v0, 4
    la $a0, n1
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, n2
    syscall
    li $v0, 5
    syscall
    sw $v0, 0($s1)
    addi $s1, $s1, 4
    addi $t0, $t0, 1
    j nhap_m

tim_mm:
    la $s1, mang_so
    lw $s2, 0($s1)
    lw $s3, 0($s1)
    li $t0, 1
    addi $s1, $s1, 4
duyet_m:
    bge $t0, $s0, in_mm
    lw $t1, 0($s1)
    bge $t1, $s2, kt_max
    move $s2, $t1
kt_max:
    ble $t1, $s3, tiep_tuc
    move $s3, $t1
tiep_tuc:
    addi $s1, $s1, 4
    addi $t0, $t0, 1
    j duyet_m

in_mm:
    li $v0, 4
    la $a0, m_min
    syscall
    move $a0, $s2
    li $v0, 1
    syscall

    li $v0, 4
    la $a0, m_max
    syscall
    move $a0, $s3
    li $v0, 1
    syscall

    li $v0, 10
    syscall
