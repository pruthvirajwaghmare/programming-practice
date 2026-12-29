#include <iostream>
#include <random>
using namespace std;

int main() {
    random_device rd;
    mt19937 generator(rd());
    uniform_int_distribution<int> distribution(1, 100);
    const int secret = distribution(generator);
    int guess, attempts = 0;

    cout << "Guess the number between 1 and 100.\n";
    do {
        cout << "Your guess: ";
        if (!(cin >> guess)) {
            cout << "Please enter a number.\n";
            return 1;
        }
        ++attempts;
        if (guess < secret) cout << "Too low. Try again.\n";
        else if (guess > secret) cout << "Too high. Try again.\n";
        else cout << "Correct! You guessed it in " << attempts << " attempts.\n";
    } while (guess != secret);

    return 0;
}
