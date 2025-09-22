.data
message: .asciz "Enter the number of patterns: "
next:    .asciz "\n"
star:    .asciz "*"
space:   .asciz " "

.text
.globl main
main:
    la a0, message
    li a7, 4
    ecall
    
    li a7, 5
    ecall
    mv t0, a0       

    li t1, 1       

outer_loop:
    bgt t1, t0, exit 

    li t2, 1         

inner_loop:
    bgt t2, t1, end_inner 

    la a0, star
    li a7, 4
    ecall

    la a0, space
    li a7, 4
    ecall

    addi t2, t2, 1     
    j inner_loop

end_inner:
 
    la a0, next
    li a7, 4
    ecall

    addi t1, t1, 1     
    j outer_loop

exit:
    li a7, 10         
    ecall
# #include <iostream>
# #include <string>
# using namespace std;

# int main(){
#	char star='*';
#	int number;
#	cout<<"Enter the number of patterns: ";
#	cin>>number;
#	for(int i=0;i < number;i++){
#		cout<<'\n';
#		for(int j=0;j<i+1;j++){
#			cout<<star;
#		}
#	}
#	return 0;
#
# }