.data
  msg1: .asciiz"\nQual o tamanho da base maior do trapézio?"
  msg2: .asciiz"\nQual o tamanho da base menor do trapézio?"
  msg3: .asciiz"\nQual o tamanho da altura do trapézio?"
  msg4: .asciiz"\nO tamanho do trapézio é:"
  
.text
 main:
li $t6, 2
# Conseguir o tamanho da base maior
li $v0, 4
la $a0, msg1
syscall
li $v0, 5
syscall
add $t0, $v0, 0

# Conseguir o tamanho da base menor
li $v0, 4
la $a0, msg2
syscall
li $v0, 5
syscall
add $t1, $v0, 0

# Conseguir o tamanho da altura
li $v0, 4
la $a0, msg3
syscall
li $v0, 5
syscall
add $t2, $v0, 0

# Cálculo
# A = (base maior + base menor) * altura)/2
add $t3, $t0, $t1
mul $t4, $t3, $t2
div $t4, $t6
mflo $t5

li $v0, 4
la $a0, msg4
syscall
li $v0, 1
add $a0, $t5, 0
syscall