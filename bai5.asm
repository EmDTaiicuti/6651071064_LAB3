.data
    m_a:      .asciiz "Nhap so thu nhat: "
    m_b:      .asciiz "Nhap so thu hai: "
    r_tong:   .asciiz "\nTong: "
    r_hieu:   .asciiz "\nHieu: "
    r_tich:   .asciiz "\nTich: "
    r_thuong: .asciiz "\nThuong: "
    r_du:     .asciiz " du "

.text
main:
    li $v0, 4
    la $a0, m_a
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    li $v0, 4
    la $a0, m_b
    syscall
    li $v0, 5
    syscall
    move $s1, $v0

    # Tong
    li $v0, 4
    la $a0, r_tong
    syscall
    add $a0, $s0, $s1
    li $v0, 1
    syscall

    # Hieu
    li $v0, 4
    la $a0, r_hieu
    syscall
    sub $a0, $s0, $s1
    li $v0, 1
    syscall

    # Tich
    li $v0, 4
    la $a0, r_tich
    syscall
    mult $s0, $s1
    mflo $a0
    li $v0, 1
    syscall

    # Thuong va du
    li $v0, 4
    la $a0, r_thuong
    syscall
    div $s0, $s1
    mflo $a0
    li $v0, 1
    syscall

    li $v0, 4
    la $a0, r_du
    syscall
    mfhi $a0
    li $v0, 1
    syscall

    li $v0, 10
    syscall
