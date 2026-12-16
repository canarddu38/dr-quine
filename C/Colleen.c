#include <stdio.h>
int add(int a, int b)
{
	return a + b;
}
// i
int main(void)
{
	// n
	char *a="#include <stdio.h>%cint add(int a, int b)%c{%c%creturn a + b;%c}%c// i%cint main(void)%c{%c%c// n%c%cchar *a=%c%s%c;%c%cprintf(a,10,10,10,9,10,10,10,10,10,9,10,9,34,a,34,10,9,10,10);%c}%c";
	printf(a,10,10,10,9,10,10,10,10,10,9,10,9,34,a,34,10,9,10,10);
}
