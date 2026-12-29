#include <iostream>
#include <iomanip>
using namespace std;

int main() {
    double marks[5], total = 0;

    for (int i = 0; i < 5; ++i) {
        cout << "Enter marks for subject " << i + 1 << " (0-100): ";
        cin >> marks[i];
        if (!cin || marks[i] < 0 || marks[i] > 100) {
            cout << "Invalid marks.\n";
            return 1;
        }
        total += marks[i];
    }

    double average = total / 5;
    cout << fixed << setprecision(2);
    cout << "Total: " << total << "/500\n";
    cout << "Average: " << average << "%\n";
    cout << "Grade: " << (average >= 90 ? "A" :
                         average >= 75 ? "B" :
                         average >= 60 ? "C" :
                         average >= 40 ? "D" : "F") << '\n';
    return 0;
}
