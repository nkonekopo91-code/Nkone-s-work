#include <iostream>
using namespace std;

int main() {
    int litres;
    cout << "Enter quantity of grains in litres: ";
    cin >> litres;
    
    int makokopo = litres / 20;
    int remaining = litres % 20;
    
    cout << "Makokopo: " << makokopo << endl;
    cout << "Remaining litres: " << remaining << endl;
    
    return 0;
}
