#include <stdio.h>
/*
	add function
*/
int add(int a, int b)
{
	return a + b;
}

int main(void)
{
	/*
		newline char
	*/
	int n = add(7, 3);
	char *a="#include <stdio.h>%c/*%c%cadd function%c*/%cint add(int a, int b)%c{%c%creturn a + b;%c}%c%cint main(void)%c{%c%c/*%c%c%cnewline char%c%c*/%c%cint n = add(7, 3);%c%cchar *a=%c%s%c;%c%cprintf(a,n,n,9,n,n,n,n,9,n,n,n,n,n,9,n,9,9,n,9,n,9,n,9,34,a,34,n,9,n,n);%c}%c";
	printf(a,n,n,9,n,n,n,n,9,n,n,n,n,n,9,n,9,9,n,9,n,9,n,9,34,a,34,n,9,n,n);
}
