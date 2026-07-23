#include <iostream>
#include <stack>
#include <string>
using namespace std;
int main(){
    int ar[5] = {1,2,3,4,5};
    for ( int i=0; i<5; i++){
        cout << ar[i] <<" ";
    }
    int *p;
    p = &ar[0];
    for ( int i = 0; i<5; i++){
        printf(" %d", (ar+i));
        }
        for ( int i = 0; i<5; i++){
        printf(" %d", *(ar+i));
}
}