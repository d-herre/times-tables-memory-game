	.include "graphics.asm"
	.text

initDisplay:					# void initDisplay() {	
	addi	$sp, $sp, -12			#   Make room in stack
	sw	$ra, 8($sp)			#   push($ra);
	sw	$s0, 4($sp)			#   push($s0);
	sw	$s1, 0($sp)			#   push($s1);
	
	# Initialize display to white pixels
	li	$t0, 0xFFFFFF			#   $t0 = white;
	la	$t1, disp			#   pixelPtr = &(display[0]);
	addi	$t2, $t1, 0x10000		#   dispEnd = &(display[-1]) + 1;
base:						#   do {
	sw	$t0, 0($t1)			#     *(pixelPtr) = white;
	addi	$t1, $t1, 4			#     pixelPtr += 4;
	bne	$t1, $t2, base			#   } while(pixelPtr != dispEnd);

	# Draw counter box
	la	$t5, disp			#   pixelPtr = &(display[0]);
	addi	$t5, $t5, 0x28E0		#   pixelPtr = &(box[0][0]);
	li	$t0, 0x0088FF			#   $t0 = teal;
	la	$t1, counterBoxBounds		#   boundsPtr = &(counterBoxBounds[0]);
	addi	$t2, $t1, 0x88			#   boundsEnd = &(counterBoxBounds[-1]) + 1;
boxLoop:					#   do {
	lw	$t3, 0($t1)			#     leftBound = boundsPtr[0];
	lw	$t4, 4($t1)			#     rightBound = boundsPtr[1];
	add	$t3, $t3, $t5			#     leftBound = &(box[i][0]);
	add	$t4, $t4, $t5			#     rightBound = &(box[i][-1]) + 1;
boxRow:						#     do {
	sw	$t0, 0($t3)			# 	box[i][j] = teal;
	addi	$t3, $t3, 4			# 	leftBound = &(box[i][++j]);
	bne	$t3, $t4, boxRow		#     } while (leftBound != rightBound);
	addi	$t1, $t1, 8			#     boundsPtr += 2;
	bne	$t1, $t2, boxLoop		#   } while (boundsPtr != boundsEnd);

	# Draw table's row borders
	la	$t0, disp			#   pixelPtr = &(display[0]);
	addi	$t0, $t0, 0x6040		#   pixelPtr = &(rows[0][0]);
	addi	$t2, $t0, 0x9600		#   tableEnd = &(rows[-1][-1]) + 1;
rowBorder:					#   do {
	addi	$t1, $t0, 0x1B0			#     rowEnd = &(rows[i][-1]) + 1;		
rowLoop:					#     do {
	sw	$zero, 0($t0)			#	rows[i][j] = black;
	addi	$t0, $t0, 4			#   	pixelPtr = &(rows[i][++j]);
	bne	$t0, $t1, rowLoop		#     } while (pixelPtr != rowEnd);
	addi	$t0, $t0, 0x1C50		#     pixelPtr = &(rows[++i][0]);
	bne	$t0, $t2, rowBorder		#   } while (pixelPtr != tableEnd);
	
	# Draw table's column borders
	la	$t0, disp			#   pixelPtr = &(display[0]);
	addi	$t0, $t0, 0x6040		#   pixelPtr = &(columns[0][0]);
	addi	$t2, $t0, 0x21C			#   tableEnd = &(columns[-1][0]) + 1;
colBorder:					#   do {
	addi	$t1, $t0, 0x7A00		#     columnEnd = &(columns[i][-1]) + 1;
colLoop:					#     do {
	sw	$zero, 0($t0)			#	columns[i][j] = black;
	addi	$t0, $t0, 0x200			#	pixelPtr = &(columns[i][++j]);
	bne	$t0, $t1, colLoop		#     } while (pixelPtr != columnEnd);
	addi	$t0, $t0, -0x7994		#     pixelPtr = &(columns[++i][0]);
	bne	$t0, $t2, colBorder		#   } while (pixelPtr != tableEnd);
	
	# Draw column lables
	# Print +0
	la	$t0, disp			#   pixelPtr = &(display[0]);
	addi	$a0, $t0, 0x5464		#   $a0 = &(colLables[0]);
	printChar ($a0, plus, 20, 0xFF4444)	#   print(colLables[0], +, red);
	addi	$a0, $a0, 24			#   $a0 = $(colLables[1]);
	printChar ($a0, zero, 40, 0xFF4444)	#   print(colLables[1], 0, red);
	# Print +1
	addi	$a0, $a0, 0x54			#   $a0 = &(colLables[2]);
	printChar ($a0, plus, 20, 0xFF4444)	#   print(colLables[2], +, red);
	addi	$a0, $a0, 24			#   $a0 = $(colLables[3]);
	printChar ($a0, one, 32, 0xFF4444)	#   print(colLables[3], 1, red);
	# Print +2
	addi	$a0, $a0, 0x54			#   $a0 = &(colLables[4]);
	printChar ($a0, plus, 20, 0xFF4444)	#   print(colLables[4], +, red);
	addi	$a0, $a0, 24			#   $a0 = $(colLables[5]);
	printChar ($a0, two, 40, 0xFF4444)	#   print(colLables[5], 2, red);
	# Print +3
	addi	$a0, $a0, 0x54			#   $a0 = &(colLables[6]);
	printChar ($a0, plus, 20, 0xFF4444)	#   print(colLables[6], +, red);
	addi	$a0, $a0, 24			#   $a0 = $(colLables[7]);
	printChar ($a0, three, 44, 0xFF4444)	#   print(colLables[7], 3, red);
	
	# Draw row lables
	# Print 00
	la	$t0, disp			#   pixelPtr = &(display[0]);
	addi	$a0, $t0, 0x6A08		#   $a0 = &(rowLables[0]);
	printChar ($a0, zero, 40, 0xFF4444)	#   print(rowLables[0], 0, red);
	addi	$a0, $a0, 24			#   $a0 = &(rowLables[1]);
	printChar ($a0, zero, 40, 0xFF4444)	#   print(rowLables[1], 0, red);
	# Print 04
	addi	$a0, $a0, 0x1DE8		#   $a0 = &(rowLables[2]);
	printChar ($a0, zero, 40, 0xFF4444)	#   print(rowLables[2], 0, red);
	addi	$a0, $a0, 24			#   $a0 = &(rowLables[3]);
	printChar ($a0, four, 40, 0xFF4444)	#   print(rowLables[3], 4, red);
	# Print 08
	addi	$a0, $a0, 0x1DE8		#   $a0 = &(rowLables[4]);
	printChar ($a0, zero, 40, 0xFF4444)	#   print(rowLables[4], 0, red);
	addi	$a0, $a0, 24			#   $a0 = &(rowLables[5]);
	printChar ($a0, eight, 40, 0xFF4444)	#   print(rowLables[5], 8, red);
	# Print 12
	addi	$a0, $a0, 0x1DE8		#   $a0 = &(rowLables[6]);
	printChar ($a0, one, 32, 0xFF4444)	#   print(rowLables[6], 1, red);
	addi	$a0, $a0, 24			#   $a0 = &(rowLables[7]);
	printChar ($a0, two, 40, 0xFF4444)	#   print(rowLables[7], 2, red);
	
	# Update every card
	move	$s0, $zero			#   i = 0;
	li	$s1, 16				#   end = 16;
cardLoop:					#   do {
	move	$a0, $s0			#     cardIndex = i;
	jal	updateCard			#     updateCard(i);
	addi	$s0, $s0, 1			#     i++;
	bne	$s0, $s1, cardLoop		#   } while (i != end);
	
	lw	$s1, 0($sp)			#   pop($s1);
	lw	$s0, 4($sp)			#   pop($s0);
	lw	$ra, 8($sp)			#   pop($ra);
	addi	$sp, $sp, 12			#   Free space in stack
	jr	$ra				#   return;
						# }
	
	
updateCard:					# void updateCard(index) {
	addi	$sp, $sp, -12			# Make space in stack
	sw	$ra, 8($sp)			# push($ra);
	sw	$s0, 4($sp)			# push($s0);
	sw	$s1, 0($sp)			# push($s1);
	move	$s0, $a0			# $s0 = index;
	
	# calculate address of field
	la	$s1, disp			# $s1 = &(display[0]);
	addi	$s1, $s1, 0x6A58		# $s1 = &(textFields[0][0]);
	andi	$t1, $s0, 3			# $t1 = index % 4;
	srl	$t2, $s0, 2			# $t2 = index / 4;
	mul	$t1, $t1, 0x6C			# $t1 = horizOffset;
	mul	$t2, $t2, 0x1E00		# $t2 = vertOffset;
	add	$s1, $s1, $t1			# $s1 = &(textFields[0][index%4]);
	add	$s1, $s1, $t2			# $s1 = &(textFields[index/4][index%4]);
	
	# Clear field
	move	$a0, $s1			# $a0 = &field;
	li	$a1, 0xFFFFFF			# $a1 = white;
	jal	clearTextField			# clearField(&field, white);

	# get current card value
	la	$t2, dispBoard			# $t2 = &(dispBoard[0]);
	add	$t2, $t2, $s0			# $t2 = &(dispBoard[index]);
	lbu	$t2, 0($t2)			# $t2 = cardValue;
	
	# write to text field	
	move	$a0, $s1			# field = &(textFields[index/4][index%4]);
	sll	$t0, $t2, 2			# offset = cardValue;
	la	$t1, jumpTable			# $t1 = &(jumpTable[0]);
	add	$t0, $t0, $t1			# $t0 = &(jumpTable[offset]);
	
	lw	$s1, 0($sp)			# pop($s1);
	lw	$s0, 4($sp)			# pop($s0);
	lw	$ra, 8($sp)			# pop($ra);
	addi	$sp, $sp, 12			# Free space in stack;
	jr	$t0				# jumpTable[offset](field);
jumpTable:
	j	print2x3var0			# print 2x3 when offset = 0
	j	print2x4var0			# print 2x4 when offset = 1
	j	print2x5var0			# print 2x5 when offset = 2
	j	print3x4var0			# print 3x4 when offset = 3
	j	print3x5var0			# print 3x5 when offset = 4
	j	print4x5var0			# print 4x5 when offset = 5
	j	print2x2var0			# print 2x2 when offset = 6
	j	print3x3var0			# print 3x3 when offset = 7
	j	print4x4var0			# print 4x4 when offset = 8
	j	print5x5var0			# print 5x5 when offset = 9
	
	j	print2x3var1			# print 6 when offset = 10
	j	print2x4var1			# print 8 when offset = 11
	j	print2x5var1			# print 10 when offset = 12
	j	print3x4var1			# print 12 when offset = 13
	j	print3x5var1			# print 15 when offset = 14
	j	print4x5var1			# print 20 when offset = 15
	j	print2x2var1			# print 4 when offset = 16
	j	print3x3var1			# print 9 when offset = 17
	j	print4x4var1			# print 16 when offset = 18
	j	print5x5var1			# print 25 when offset = 19
	
	j	print2x3var2			# print 3x2 when offset = 20
	j	print2x4var2			# print 2x4 when offset = 21
	j	print2x5var2			# print 5x2 when offset = 22
	j	print3x4var2			# print 4x3 when offset = 23
	j	print3x5var2			# print 5x3 when offset = 24
	j	print4x5var2			# print 5x4 when offset = 25
	j	printunknown			# print ? when offset = 26

unflip:						# void unflip(index1, index2) {
	la	$t0, dispBoard			# $t0 = &dispBoard;
	add	$t1, $t0, $a0			# cardPtr = &dispBoard + index1;
	li	$t2, 26				# $t2 = 26;
	sb	$t2, 0($t1)			# *cardPtr = 26;
	add	$t1, $t0, $a1			# cardPtr = &dispBoard + index2;
	sb	$t2, 0($t1)			# *cardPtr = 26;
	j	invalidSound			# return invalidSound();
						# }
	
	
updateCounter:					# updateCounter(counter) {
	addi	$sp, $sp, -12			# Make room on stack
	sw	$ra, 8($sp)			# push($ra);
	sw	$s0, 4($sp)			# push($s0);
	sw	$s1, 0($sp)			# push($s1);
	
	move	$s0, $a0			# $s0 = counter;
	#move	$s1, $a1			# $s1 = $a1;
	
	la	$s1, disp			# $s1 = &(display[0]);
	addi	$s1, $s1, 0x3504		# $s1 = &(textField[0]);
	
	move	$a0, $s1			# $a0 = &textField;
	li	$a1, 0x0088FF			# $a1 = teal;
	jal	clearTextField			# clearTextField(&textField, teal);
	
	slti	$t0, $s0, 10			# $t0 = ($a0 < 10);
	bnez	$t0, printOnesDigit		# if ($a0 >= 10) {
	printChar ($s1, one, 32, 0xFFFFFF)	# print("1", white);
	addi	$s0, $s0, -10			# $a0 -= 10;
	addi	$s1, $s1, 16			# $a1 = &(textField[1]);
printOnesDigit:					# }
	addi	$a1, $s1, 12			# $a1 = &(textField[1]);
	sll	$a0, $s0, 1			# $a0 = offset;
	la	$t0, digitTable			# $t0 = &(digitTable[0]);
	add	$a0, $a0, $t0			# $a0 = &(digitTable[offset]);
	
	lw	$s1, 0($sp)			# pop($s1);
	lw	$s0, 4($sp)			# pop($s0);
	lw	$ra, 8($sp)			# pop($ra);
	addi	$sp, $sp, 12			# Free space on stack
	jr	$a0				# return digitTable[offset]();
						# }
digitTable:
	j	P0
	j	P2
	j	P4
	j	P6
	j	P8
	
P0:	printChar ($a1, zero, 40, 0xFFFFFF)
	jr	$ra

P2:	printChar ($a1, two, 40, 0xFFFFFF)
	jr	$ra

P4:	printChar ($a1, four, 40, 0xFFFFFF)
	jr	$ra

P6:	printChar ($a1, six, 40, 0xFFFFFF)
	jr	$ra

P8:	printChar ($a1, eight, 40, 0xFFFFFF)
	jr	$ra


clearTextField:					# clearTextField(&field) {
	move	$t1, $a0			# $t1 = &(textField[0][0]);
	addi	$t3, $t1, 0xC00			# $t3 = &(textField[-1][0]) + 1;
clearRow:					# do {
	addi	$t2, $t1, 0x40			# $t2 = &(textField[0][-1]) + 1;
clearLoop:					# do {
	sw	$a1, 0($t1)			# textField[i][j] = color;
	addi	$t1, $t1, 4			# $t1 = &(textField[i][++j]);
	bne	$t1, $t2, clearLoop		# } while ($t1 != $t2);
	addi	$t1, $t1, 0x1C0			# $t1 = &(textField[++i][0]);
	bne	$t1, $t3, clearRow		# } while ($t1 != $t3);
	jr	$ra				# return;
						# }
