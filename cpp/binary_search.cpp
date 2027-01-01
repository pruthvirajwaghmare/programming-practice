#include <algorithm>
#include <iostream>
#include <vector>

int main() {
    std::vector<int> values{42, 7, 19, 3, 88, 56, 23};
    std::sort(values.begin(), values.end());

    std::cout << "Numbers:";
    for (int value : values) std::cout << ' ' << value;
    std::cout << "\nSearch for: ";

    int target;
    if (!(std::cin >> target)) {
        std::cout << "Invalid number.\n";
        return 1;
    }

    int low = 0, high = static_cast<int>(values.size()) - 1;
    while (low <= high) {
        int mid = low + (high - low) / 2;
        if (values[mid] == target) {
            std::cout << "Found at position " << mid + 1 << ".\n";
            return 0;
        }
        if (values[mid] < target) low = mid + 1;
        else high = mid - 1;
    }
    std::cout << "Not found.\n";
}
