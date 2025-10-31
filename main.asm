	.data
disp:	.space 0x10000			# static byte disp[0x10000];

board:					# static byte board[16] = {26};
	.byte
	26, 26, 26, 26,
	26, 26, 26, 26,
	26, 26, 26, 26,
	26, 26, 26, 26
	
dispBoard:				# static byte dispBoard[16] = {26};
	.byte	
	26, 26, 26, 26,
	26, 26, 26, 26,
	26, 26, 26, 26,
	26, 26, 26, 26
	
selectionPrompt:
	.asciiz "Choose a card and input the integer corresponding to it"
victoryMessage: 
	.asciiz "You Won!\nTime taken (ms): "
invalidInput:
	.asciiz "Invalid input!\n"
alreadyFlipped:
	.asciiz "Card is already flipped!\n"

	.text
	
	.globl main		
main:					# int main() {
	addi	$sp, $sp, -4		#   Make room in stack
	li	$v0, 30			#   $v0 = 0;
	syscall				#   $a0 = time();
	sw	$a0, 0($sp)		#   push(start_time);
	
	jal	initBoard		#   Generate random pairs of cards
	jal	initDisplay		#   Draw table, headers, and counter box
	li	$s0, 16			#   int counter = 16;
	move	$a0, $s0		#   $a0 = counter;
	jal	updateCounter		#   updateCounter(counter);

loop:	beqz	$s0, exit		#   while (counter != 0) {
	jal	cardSelect		#     index1, mod1 = cardSelect();
	move	$s1, $a0		#     $s1 = index1;
	move	$s2, $a1		#     $s2 = mod1;
	jal	updateCard		#     updateCard(index1);
	jal	flipSound		#     flipSound();
	
	jal	cardSelect		#     index2, mod2 = cardSelect();
	move	$s3, $a0		#     $s3 = index2;
	move	$s4, $a1		#     $s4 = mod2;
	jal	updateCard		#     updateCard(index2);
	jal	flipSound		#     flipSound();
	
	bne	$s4, $s2, noMatch	#     if (mod1 == mod2) {
	jal	matchSound		#	matchSound();
	addi	$s0, $s0, -2		#	counter -= 2;
	move	$a0, $s0		#	$a0 = counter;
	la	$ra, loop		#	$ra = &loop;
	j	updateCounter		#	updateCounter(counter);
					#	continue;
noMatch:				#     }
	move	$a0, $s1		#     $a0 = index1;
	move	$a1, $s3		#     $a1 = index2;
	jal	unflip			#     unflip(index1, index2);
	li	$v0, 32			#     $v0 = 30;
	li	$a0, 500		#     $a0 = 500;
	syscall				#     sleep(200);
	move	$a0, $s1		#     $a0 = index1;
	jal	updateCard		#     updateCard(index1);
	move	$a0, $s3		#     $a0 = index2;
	la	$ra, loop		#     $ra = &loop;
	j	updateCard		#     updateCard(index2);
exit:					#   }
	jal	victorySound		#   victorySound();
	lw	$s0, 0($sp)		#   pop(start_time);
	addi	$sp, $sp, 4		#   Free space in stack
	li	$v0, 30			#   $v0 = 30;
	syscall				#   $a0 = time();
	sub	$a1, $a0, $s0		#   $a1 = time() - start_time;
	li	$v0, 56			#   $v0 = 56;
	la	$a0, victoryMessage	#   $a0 = &victoryMessage;
	syscall				#   MessageDialogInt(&victoryMessage, totalTime);
	li	$v0, 10			#   $v0 = 10;
	syscall				#   return;
					# }
	
cardSelect:				# index, mod10 cardSelect() {
	addi	$sp, $sp, -4		#   Make room in stack
	sw	$ra, 0($sp)		#   push($ra);
	
	li	$v0, 51			#   $v0 = 51;
	la	$a0, selectionPrompt	#   $a0 = &selectionPrompt;
	syscall				#   input, status = InputDialogInt(&selectionPrompt);
	
	bnez	$a1, invalid		#   if (status == 0) {
	sltiu	$t0, $a0, 16		#     $t0 = (input < 16);
	beqz	$t0, invalid		#     if (input < 16) {
	la	$t0, dispBoard		#       $t0 = &dispBoard;
	add	$t0, $t0, $a0		#       $t0 = &cardDispValue;
	lbu	$t1, 0($t0)		#	$t1 = cardDispValue;
	li	$t2, 26			#	$t2 = 26;
	move	$t3, $a0		#	$t3 = input;
	
	beq	$t1, $t2, flip		#	if (cardDispValue != 26) {
	jal	invalidSound		#	  invalidSound();
	la	$a0, alreadyFlipped	#	  $a0 = &alreadyFlipped;
	li	$v0, 55			#	  $v0 = 55;
	syscall				#	  MessageDialog(&alreadyFlipped);
	lw	$ra, 0($sp)		#	  pop($ra);
	addi	$sp, $sp, 4		#	  Free space in stack
	j	cardSelect		#	  return cardSelect();
					#	}
flip:					#	else {
	la	$t1, board		#	  $t1 = &board;
	add	$t1, $t1, $a0		#	  $t1 = &cardValue;
	lbu	$t2, 0($t1)		#	  $t2 = cardValue;
	sb	$t2, 0($t0)		#	  cardDispValue = cardValue;
	li	$t3, 10			#	  $t3 = 10;
	div	$t2, $t3		#	  HI = cardValue % 10;
	mfhi	$a1			#	  $a1 = mod10;
	jr	$ra			#	  return input, mod10;
					#	}
					#     } 
invalid:				#   }
	jal	invalidSound		#   invalidSound();
	la	$a0, invalidInput	#   $a0 = &invalidInput;
	li	$v0, 55			#   $v0 = 55;
	syscall				#   MessageDialog(&invalidInput);
	lw	$ra, 0($sp)		#   pop($ra);
	addi	$sp, $sp, 4		#   Free space in stack
	j	cardSelect		#   return cardSelect();
					# }

.include "display.asm"
.include "generateBoard.asm"
.include "sound.asm"