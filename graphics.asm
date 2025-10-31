	.data
	.space 66536
	
	.word
plus:	0x008, 0x204, 0x208, 0x20C, 0x408
x:	0x200, 0x20C, 0x404, 0x408, 0x604, 0x608, 0x800, 0x80C
mark:	0x004, 0x008, 0x200, 0x20C, 0x408, 0x608, 0xA08
zero:	0x004, 0x008, 0x200, 0x20C, 0x400, 0x40C, 0x600, 0x60C, 0x804, 0x808
one:	0x008, 0x204, 0x208, 0x408, 0x608, 0x804, 0x808, 0x80C
two:	0x004, 0x008, 0x200, 0x20C, 0x408, 0x604, 0x800, 0x804, 0x808, 0x80C
three:	0x000, 0x004, 0x008, 0x20C, 0x404, 0x408, 0x40C, 0x60C, 0x800, 0x804, 0x808
four:	0x000, 0x008, 0x200, 0x208, 0x400, 0x404, 0x408, 0x40C, 0x608, 0x808
five:	0x000, 0x004, 0x008, 0x00C, 0x200, 0x400, 0x404, 0x408, 0x60C, 0x800, 0x804, 0x808
six:	0x004, 0x008, 0x200, 0x400, 0x404, 0x408, 0x600, 0x60C, 0x804, 0x808
eight:	0x004, 0x008, 0x200, 0x20C, 0x404, 0x408, 0x600, 0x60C, 0x804, 0x808
nine:	0x004, 0x008, 0x200, 0x20C, 0x404, 0x408, 0x40C, 0x60C, 0x80C
counterBoxBounds:
	0x0018, 0x005C, 0x0210, 0x0264, 0x040C, 0x0468, 0x0608, 0x066C, 0x0804, 0x0870, 0x0A04, 0x0A70, 
	0x0C00, 0x0C74, 0x0E00, 0x0E74, 0x1000, 0x1074, 0x1200, 0x1274, 0x1400, 0x1474,
	0x1604, 0x1670, 0x1804, 0x1870, 0x1A08, 0x1A6C, 0x1C0C, 0x1C68, 0x1E10, 0x1E64, 0x2018, 0x205C

	.text
	
	.macro	printChar %position, %label, %length, %color
	li	$t0, %color		# $t0 = color
	la	$t1, %label		# $t1 = &(sprite[0]);
	addi	$t2, $t1, %length	# $t2 = &(sprite[-1]) + 1;
printLoop:				# do {
	lw	$t3, 0($t1)		# $t3 = *($t1);
	add	$t3, $t3, %position	# $t3 = &(textField[j]);
	sw	$t0, 0($t3)		# textField[j] = color;
	addi	$t1, $t1, 4		# $t1 = &(sprite[++i]);
	bne	$t1, $t2, printLoop	# } while ($t1 != $t2);
	.end_macro


print2x3var0:
	printChar ($a0, two, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, three, 44, 0)
	jr	$ra

print2x4var0:
	printChar ($a0, two, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, four, 40, 0)
	jr	$ra

print2x5var0:
	printChar ($a0, two, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, five, 48, 0)
	jr	$ra

print3x4var0:
	printChar ($a0, three, 44, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, four, 40, 0)
	jr	$ra

print3x5var0:
	printChar ($a0, three, 44, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, five, 48, 0)
	jr	$ra
	
print4x5var0:
	printChar ($a0, four, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, five, 48, 0)
	jr	$ra

print2x2var0:
	printChar ($a0, two, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, two, 40, 0)
	jr	$ra

print3x3var0:
	printChar ($a0, three, 44, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, three, 44, 0)
	jr	$ra
	
print4x4var0:
	printChar ($a0, four, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, four, 40, 0)
	jr	$ra

print5x5var0:
	printChar ($a0, five, 48, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, five, 48, 0)
	jr	$ra

print2x3var1:
	addi	$a0, $a0, 24
	printChar ($a0, six, 40, 0)
	jr	$ra

print2x4var1:
	addi	$a0, $a0, 24
	printChar ($a0, eight, 40, 0)
	jr	$ra

print2x5var1:
	addi	$a0, $a0, 12
	printChar ($a0, one, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, zero, 40, 0)
	jr	$ra
	
print3x4var1:
	addi	$a0, $a0, 12
	printChar ($a0, one, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, two, 40, 0)
	jr	$ra
	
print3x5var1:
	addi	$a0, $a0, 12
	printChar ($a0, one, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, five, 48, 0)
	jr	$ra
	
print4x5var1:
	addi	$a0, $a0, 12
	printChar ($a0, two, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, zero, 40, 0)
	jr	$ra

print2x2var1:
	addi	$a0, $a0, 24
	printChar ($a0, four, 40, 0)
	jr	$ra
	
print3x3var1:
	addi	$a0, $a0, 24
	printChar ($a0, nine, 36, 0)
	jr	$ra
	
print4x4var1:
	addi	$a0, $a0, 12
	printChar ($a0, one, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, six, 40, 0)
	jr	$ra
	
print5x5var1:
	addi	$a0, $a0, 12
	printChar ($a0, two, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, five, 48, 0)
	jr	$ra
	
print2x3var2:
	printChar ($a0, three, 44, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, two, 40, 0)
	jr	$ra
	
print2x4var2:
	printChar ($a0, four, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, two, 40, 0)
	jr	$ra
	
print2x5var2:
	printChar ($a0, five, 48, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, two, 40, 0)
	jr	$ra
	
print3x4var2:
	printChar ($a0, four, 40, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, three, 44, 0)
	jr	$ra
	
print3x5var2:
	printChar ($a0, five, 48, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, three, 44, 0)
	jr	$ra
	
print4x5var2:
	printChar ($a0, five, 48, 0)
	addi	$a0, $a0, 24
	printChar ($a0, x, 32, 0)
	addi	$a0, $a0, 24
	printChar ($a0, four, 40, 0)
	jr	$ra
	
printunknown:
	addi	$a0, $a0, 24
	printChar ($a0, mark, 28, 0)
	jr	$ra
