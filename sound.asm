	.text
flipSound:
	li	$a0, 127
	li	$a1, 200
	li	$a2, 118
	li	$a3, 120
	li	$v0, 31
	syscall
	jr	$ra
	
invalidSound:
	li	$a0, 30
	li	$a1, 100
	li	$a2, 19
	li	$a3, 100
	li	$v0, 33
	syscall
	syscall
	jr	$ra
	
matchSound:
	li	$a0, 78
	li	$a1, 150
	li	$a2, 0
	li	$a3, 127
	li	$v0, 33
	syscall
	addi	$a0, $a0, 5
	syscall
	jr	$ra
	
victorySound:
	li	$a0, 65
	li	$a1, 300
	li	$a2, 56
	li	$a3, 127
	li	$v0, 33
	syscall
	addi	$a1, $a1, -150
	syscall
	addi	$a0, $a0, 5
	addi	$a1, $a1, 350
	syscall
	jr	$ra