.data
    m_nhap: .asciiz "Nhap mot chuoi: "
    m_xuat: .asciiz "Chuoi da nhap: "
    chuoi:  .space 128

.text
main:
    li $v0, 4
    la $a0, m_nhap
    syscall

    li $v0, 8
    la $a0, chuoi
    li $a1, 128
    syscall

    li $v0, 4
    la $a0, m_xuat
    syscall

    la $a0, chuoi
    li $v0, 4
    syscall

    li $v0, 10
    syscall
