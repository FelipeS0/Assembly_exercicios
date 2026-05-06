.data 
   msg1: .asciiz"\nQual o valor de A?"
   msg2: .asciiz"\nQual o valor de B?"
   msg3: .asciiz"\nO resultado é:"
   
.text
main: 
# Valor de A
   li $v0, 4
   la $a0,msg1
   syscall
   li $v0, 5
   syscall
   add $t0, $v0, 0
   
# Valor de B
   li $v0, 4
   la $a0, msg1
   syscall
   li $v0, 5
   syscall
   add $t1, $v0, 0
   
   beq $t0, $t1, se 
   bne $t0, $t1, senao
   
# Cálculos a parte
se: 
   add $t2, $t0, $t1
   j final
   
senao: 
  mul $t2, $t0, $t1
  
final:
li $v0, 4
la $a0, msg3
syscall
li $v0, 1
add $a0, $t2, 0
syscall