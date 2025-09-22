.data
day1:.asciz"Mantaha\n"
day2:.asciz"Labobeli\n"
day3:.asciz"Laboraro\n"
day4:.asciz"Labone\n"
day5:.asciz"Labohlano\n"
day6:.asciz"Moqebelo\n"
day7:.asciz"Sontaha\n"
message:.asciz"Enter number of day(1-7): \n"
error:.asciz"The entered number does not correspond with a Sesotho day!\n"
.text
.globl main
main:
	la a0,message
	li a7,4
	ecall
	
	li a7,5
	ecall
	mv t0,a0
	
	li t1,1
	blt t0,t1,Error
	li t1,7
	bgt t0,t1,Error
	
	li t1,1
	beq t1,t0,print1
	
	li t1,2
	beq t1,t0,print2
	
	li t1,3
	beq t1,t0,print3
	
	li t1,4
	beq t1,t0,print4
	
	li t1,5
	beq t1,t0,print5
	
	li t1,6
	beq t1,t0,print6
	
	li t1,7
	beq t1,t0,print7
	
	print1:
		la a0,day1
		li a7,4
		ecall
		j end
	print2:
		la a0,day2
		li a7,4
		ecall
		j end
	print3:
		la a0,day3
		li a7,4
		ecall
		j end
	print4:
		la a0,day4
		li a7,4
		ecall
		j end
	print5:
		la a0,day5
		li a7,4
		ecall
		j end
	print6:
		la a0,day6
		li a7,4
		ecall
		j end
	print7:
		la a0,day7
		li a7,4
		ecall
		j end
	Error:
		la a0,error
		li a7,4
		ecall
		j end
	end:
		li a7,10
		
#  #include <iostream>
#  #include <string>
# #using namespace std;

# int main(){
#	string day1,day2,day3,day4,day5,day6,day7;
#	int day;
#	day1="Mantaha";
#	day2="Labobeli";
#	day3="Laboraro";
#	day4="Labone";
#	day5="Labohlano";
#	day6="Moqebelo";
#	day7="Sontaha";
#	cout<<"Enter the day numer: ";
#	cin>>day;
#	if(day==1)
#		cout<<day1<<endl;
#	else if(day == 2)
#		cout<<day2<<endl;
#	else if(day == 3)
#		cout<<day3<<endl;
#	else if(day == 4)
#		cout<<day4<<endl;
#	else if(day == 5)
#		cout<<day5<<endl;
#	else if(day == 6)
#		cout<<day6<<endl;
#	else if(day == 7)
#		cout<<day7<<endl;
#	else
#		cerr<<"The number entered does not correspond with a Sesotho day!"<<endl;
#	return 0;
# }		
	
	
	
	
	
	
	
	