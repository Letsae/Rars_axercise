.data
message: .asciz "Enter the number of cows\n"
enough: .asciz "Ha lea tlala le mariba\n"
small: .asciz "Small Herd\n"
wealth: .asciz "Wealthy cattle owner\n"
.text
.globl main
main:
	la a0,message
	li a7,4
	ecall
	
	li a7,5
	ecall
	mv t0,a0
	li t1,7
	beq t1,t0,n_enough
	bge t1,t0,less
	la a0,wealth
	li a7,4
	ecall
	j end
	n_enough:
		la a0,small
		li a7,4
		ecall
		j end
	less:
		la a0,enough
		li a7,4
		ecall
		j end
	end:
		li a7,10
# #include <iostream>
# #include <string>
# using namespace std;

# int main(){
#	int cattle_number=7;
#	int number;
#	cout<<"Enter number of cattle: ";
#	cin>>number;
#	if(number < 7)
#		cout<<"Small herd ";
#	else if(number == 7)
#		cout<<"Ha lea tlala le mariba";
#	else if(number > 7){
#		cout<<"Wealthy catte owner";
#	}
#	return 0;
#
# }	
	
	
	
