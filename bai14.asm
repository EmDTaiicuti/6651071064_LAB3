.data
    m_in:  .asciiz "Nhap mot chuoi: "
    m_out: .asciiz "Chuoi da nhap: "
    buf:   .space 128

.text
main:
    li $v0, 4
    la $a0, m_in
    syscall

    li $v0, 8
    la $a0, buf
    li $a1, 128
    syscall

    li $v0, 4
    la $a0, m_out
    syscall

    la $a0, buf
    jal PRINT

    li $v0, 10
    syscall

PRINT:
    li $v0, 4
    syscall
    jr $ra
