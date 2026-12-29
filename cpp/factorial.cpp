#include <iostream>
using namespace std;

int main() {
    int n;
    unsigned long long result = 1;

    cout << "Enter a number from 0 to 20: ";
    if (!(cin >> n) || n < 0 || n > 20) {
        cout << "Please enter an integer between 0 and 20.\n";
        return 1;
    }

    for (int i = 2; i <= n; ++i) result *= i;
    cout << n << "! = " << result << '\n';
    return 0;
}
