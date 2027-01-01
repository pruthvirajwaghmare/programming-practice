#include <iostream>
#include <stack>
#include <string>

// Checks whether the brackets in a line are balanced.
bool isBalanced(const std::string &text) {
    std::stack<char> open;
    for (char c : text) {
        if (c == '(' || c == '[' || c == '{') {
            open.push(c);
        } else if (c == ')' || c == ']' || c == '}') {
            char expected = c == ')' ? '(' : c == ']' ? '[' : '{';
            if (open.empty() || open.top() != expected) return false;
            open.pop();
        }
    }
    return open.empty();
}

int main() {
    std::string line;
    std::cout << "Enter an expression: ";
    std::getline(std::cin, line);
    std::cout << (isBalanced(line) ? "Balanced" : "Not balanced") << '\n';
}
