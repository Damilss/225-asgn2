# CPE 225 
# Assignment 2, Countones in Assembly
#Name: Emilio Scott

.globl main 
.data
welcome: 
	.string "Welcome to the CountOnes program"
 
enterNum: 
	.string "\nPlease enter a number: " 
	
bits: 
	.string "The number of bits set is: "
	
continue:
	.string "\nContinue (y/n)?: "
	
exiting:
	.string "\nExiting"

##============================== MAIN ==============================##
.text
main:	
	la a0, welcome		#welcome string
	li a7, 4		#set print for string
	ecall
	li t1, 'n'		#t1 is 'n'
	
while: 	
	li a7, 4
	li a1, 0		#setting counter for bits
	la a0, enterNum		#.string "Please enter a number: "
	ecall
	li a7, 5
	ecall			#At this point a0 = inputted number

for:	
	li t3, 32		#32 is limit
	li t4, 0		#int i = 0: 	

forbody:
	bge t4, t3, forend
	andi t5, a0, 1		#storing result of first bit in t5
	
if:	beq t5, zero, endif
	addi a1, a1, 1
	
endif:
	srli t5, a0, 1 		#shift over one bit
	mv a0, t5		#set new shifted value to a0
	addi t4, t4, 1		#i++;
	b forbody 
	
	
	 
forend:
whileend:
	la a0, bits		#"Your number of bits is: "
	li a7, 4
	ecall
	mv a0, a1		#number of 1 bits, and print it
	li a7, 1	
	ecall
	la a0, continue
	li a7, 4
	ecall
	
read_continue:
	li a7, 12
	ecall
	
	li t2, '\n'
	beq a0, t2, read_continue	#accounts for any newline and loops over to grab char
	bne t1, a0, while 	#while a0 (Input of user) is not equal to t1 (n)
	
done:	la a0, exiting 		# exiting 
	li a7, 4 
	ecall
	li a7, 10 		#close system
	ecall 