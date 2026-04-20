#include <stdio.h>

int main(void){
	signed int userInput = 1;
	unsigned int tempInput;
	int counter;
	char cont = 'y';

	printf("\nWelcome to the CountOnes program.\n");
	while (cont != 'n'){
		counter = 0;
		printf("\nPlease enter a number: ");
		scanf(" %d", &userInput);
		tempInput = (unsigned int)userInput;
		while (tempInput != 0){

			if ((tempInput & 1) == 1) { /* test mask (before shift incase odd) */
				counter ++; }
			tempInput = tempInput >> 1; /* right shift */
		}
		printf("The number of bits set is: %d\n", counter);
		printf("Continue (y/n)?: ");
		scanf(" %c", &cont);
	}
	printf("Exiting\n");
	return 0;
}


