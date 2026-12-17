#include<stdio.h>
#include<stdlib.h>
#include<time.h>

int get_temp(){
    int max=30;
    int min=20;
    return rand()%(max-min+1) + min;
}

int main() {
    srand(time(0));
    printf("Temperature readings: \n");
    for(int i=1;i<=5;i++){
        printf("%d: %d \xf8 C\n", i, get_temp());
    }
    return 0;
}