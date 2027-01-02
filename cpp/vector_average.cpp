#include <iostream>
#include <numeric>
#include <vector>
int main() {
    std::vector<int> marks{78, 85, 91, 66};
    double total = std::accumulate(marks.begin(), marks.end(), 0);
    std::cout << "Average: " << total / marks.size() << '\n';
}
