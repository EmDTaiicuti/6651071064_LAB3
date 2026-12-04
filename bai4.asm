.data
    nhap_hoa:   .asciiz "Nhap mot ky tu: "
    xuat_thg:   .asciiz "\nKy tu thuong: "

.text
main:
    li $v0, 4
    la $a0, nhap_hoa
    syscall

    li $v0, 12
    syscall
    move $s0, $v0

    li $v0, 4
    la $a0, xuat_thg
    syscall

    addi $a0, $s0, 32
    li $v0, 11
    syscall

    li $v0, 10
    syscall
