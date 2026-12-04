.data
    hoi:    .asciiz "Nhap mot ky tu: "
    truoc:  .asciiz " Ky tu lien truoc: "
    sau:    .asciiz " Ky tu lien sau: "

.text
main:
    li $v0, 4
    la $a0, hoi
    syscall

    li $v0, 12
    syscall
    move $s0, $v0

    li $v0, 4
    la $a0, truoc
    syscall
    addi $a0, $s0, -1
    li $v0, 11
    syscall

    li $v0, 4
    la $a0, sau
    syscall
    addi $a0, $s0, 1
    li $v0, 11
    syscall

    li $v0, 10
    syscall
