#include <iostream>
using  namespace std;

// 3. Basotho Hat Pattern (Mokorotlo)
void basothoHatPattern(int n) {
    for (int i = 1; i <= n; i++) {
        // Print spaces
        for (int j = 1; j <= n - i; j++) {
            cout << " ";
        }
        // Print stars
        for (int k = 1; k <= (2 * i - 1); k++) {
            cout << "*";
        }
        cout << endl;
    }
}

/* run this program using the console pauser or add your own getch, system("pause") or input loop */

int main() {
	 // Test Basotho Hat Pattern
    cout << "Enter height for Mokorotlo pattern: ";
    int height;
    cin >> height;
    basothoHatPattern(height);
    cout << endl;
	return 0;
}
