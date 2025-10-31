
.text
initBoard:
	addi	$sp, $sp, -40	# allocate room in stack
	sw	$ra, 36($sp)	# push $ra to stack
	sw	$s0, 32($sp)	# push $s0 to stack
	sw	$s1, 28($sp)	# push $s1 to stack
	sw	$s2, 24($sp)	# push $s2 to stack
	sw	$s3, 20($sp)	# push $s3 to stack
	sw	$s4, 16($sp)	# push $s4 to stack
	move	$s4, $sp	# push byte[16] emptyCardPositions to stack
	li	$t0, 16		# int i = 16;
L0:				# do {
	addi	$t0, $t0, -1	# i--;
	add	$t1, $s4, $t0	# $t1 = &(emptyCardPositions[i]);
	sb	$t0, 0($t1)	# emptyCardPositions[i] = i;
	bnez	$t0, L0		# } while (i != 0);
	
	li	$s0, 16		# int numEmptyCards = 16;
	
initPair:			# do {

	li	$s1, 3		# int numVariations = 3;
	li	$a1, 10		# upperBound = 10;
	li	$v0, 42		# function = randIntRange;
	syscall	
	move	$s2, $a0	# int baseValue = randIntRange(10);

	slti	$t0, $s2, 6	# $t0 = baseValue < 6;
	bnez	$t0, initCard	# if (baseValue >= 6) {
	addi	$s1, $s1, -1	# numVariations--;
initCard:			# } do {
	move	$a1, $s0	# upperBound = numEmptyCards;
	li	$v0, 42
	syscall			# nextPosIndex = randIntRange(numEmptyCards);
	add	$t0, $a0, $s4	# $t0 = &(emptyCardPositions[nextPosIndex]);
	lbu	$s3, 0($t0)	# nextPos = emptyCardPositions[nextPosIndex];
	lbu	$t1, 0($s4)	# $t1 = emptyCardPositions[0];
	sb	$t1, 0($t0)	# emptyCardPositions[nextPosIndex] = emptyCardPositions[0];
	move	$a1, $s1	# upperBound = numVariations;
	li	$v0, 42
	syscall			# variationIndex = randIntRange(numVariations);
	mul	$t0, $a0, 10	# variationOffset = variationIndex * 10;
	add	$t0, $t0, $s2	# cardValue = baseValue + variationOffset;
	la	$t1, board	# $t1 = &board;
	add	$t1, $t1, $s3	# $t1 = &(board[nextPos]);
	sb	$t0, 0($t1)	# board[nextPos] = cardValue;
	addi	$s4, $s4, 1	# deallocate position of card that was just initialized
	addi	$s0, $s0, -1	# numEmptyCards--;

	sll	$t0, $s0, 31	# $t0 = {numEmptyCards[0], 31'b0};

	bnez	$t0, initCard	# } while (numEmptyCards % 2 != 0);
	bnez	$s0, initPair	# } while (numEmptyCards != 0);

	lw	$s4, 16($sp)	# pop $s4 from stack
	lw	$s3, 20($sp)	# pop $s3 from stack
	lw	$s2, 24($sp)	# pop $s2 from stack
	lw	$s1, 28($sp)	# pop $s1 from stack
	lw	$s0, 32($sp)	# pop $s0 from stack
	lw	$ra, 36($sp)	# pop $ra from stack
	addi	$sp, $sp, 40	# deallocate space from stack
	jr	$ra		# return
