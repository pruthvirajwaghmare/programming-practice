#include <iostream>
#include <map>
#include <string>
int main() {
    std::map<char, int> frequency;
    for (char c : std::string("banana")) frequency[c]++;
    for (const auto& item : frequency)
        std::cout << item.first << ": " << item.second << '\n';
}
