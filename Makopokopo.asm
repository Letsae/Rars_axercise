.data
message:.asciz "Enter grain amount:\n"
result:.asciz "There are "
end:.asciz " Makopokopo and "
finish:.asciz " Litres\n"

.text
.globl main
main:
	la a0,message
	li a7,4
	ecall
	li a7,5
	ecall
	mv t0,a0
	li t1,20
	div t2,t0,t1
	mul a2,t2,t1
	sub a1,t0,a2
	la a0,result
	li a7,4
	ecall
	mv a0,t2
	li a7,1
	ecall
	la a0,end
	li a7,4
	ecall
	mv a0,a1
	li a7,1
	ecall
	la a0,finish
	li a7,4
	ecall
	li a7,10
	ecall
	
#	#include <iostream>
# #include <string>
# using namespace std;

# int main(){
#	int litres,lekopokopo,remainder;
#	cout<<"Enter amount of grains in Litres: ";
#	cin>>litres;
#	lekopokopo=litres / 20;
#	remainder=litres-20*lekopokopo;
#	cout<<"There are "<<lekopokopo<<" Makopokopo and "<<remainder<<" Litres";
#	return 0;
#
# }
	
	
