.data
    m_chuoi:  .asciiz "Nhap mot chuoi: "
    m_dodai:  .asciiz "Chieu dai cua chuoi: "
    chuoi_in: .space 128

.text
main:
    li $v0, 4
    la $a0, m_chuoi
    syscall

    li $v0, 8
    la $a0, chuoi_in
    li $a1, 128
    syscall

    la $s0, chuoi_in
    li $s1, 0
    li $t1, 10
dem_kt:
    lb $t0, 0($s0)
    beqz $t0, het_chuoi
    beq $t0, $t1, het_chuoi
    addi $s1, $s1, 1
    addi $s0, $s0, 1
    j dem_kt

het_chuoi:
    li $v0, 4
    la $a0, m_dodai
    syscall
    move $a0, $s1
    li $v0, 1
    syscall

    li $v0, 10
    syscall
