.data 
  msg1: .asciiz"\nQual o valor do cateto oposto?"
  msg2: .asciiz"\nQual o valor do cateto adjacente?"
  msg3: .asciiz"\nO valor da hipotenusa é: "

  
.text
main:
#leitura do cateto oposto
   li $v0, 4
   la $a0, msg1
   syscall
   li $v0, 6
   syscall
  add.s $f10, $f0, $f1
  
#leitura do cateto adjacente
   li $v0, 4
   la $a0, msg2
   syscall
   li $v0, 6
   syscall
   add.s $f11, $f0, $f1 
   
  
   
 #cálculo da hipotenusa
   mul.s $f10, $f10, $f10
   mul.s $f11, $f11, $f11
   add.s $f13, $f10, $f11
   sqrt.s  $f12, $f13

 final:
 li $v0, 4
 la $a0, msg3
 syscall
 li $v0, 2
 syscall
 
 
   
   
