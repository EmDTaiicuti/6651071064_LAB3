.data
    m_in:   .asciiz "Nhap vao mot ky tu: "
    m_out:  .asciiz "\nKy tu vua nhap: "
    loai_1: .asciiz " la so"
    loai_2: .asciiz " la chu thuong"
    loai_3: .asciiz " la chu hoa"
    loai_0: .asciiz " khong hop le"

.text
main:
    li $v0, 4
    la $a0, m_in
    syscall

    li $v0, 12
    syscall
    move $s0, $v0

    li $v0, 4
    la $a0, m_out
    syscall

    move $a0, $s0
    li $v0, 11
    syscall

    blt $s0, '0', kt_hoa
    bgt $s0, '9', kt_hoa
    la $a0, loai_1
    j ket_thuc

kt_hoa:
    blt $s0, 'A', kt_thg
    bgt $s0, 'Z', kt_thg
    la $a0, loai_3
    j ket_thuc

kt_thg:
    blt $s0, 'a', khong_thuoc
    bgt $s0, 'z', khong_thuoc
    la $a0, loai_2
    j ket_thuc

khong_thuoc:
    la $a0, loai_0

ket_thuc:
    li $v0, 4
    syscall
    li $v0, 10
    syscall
