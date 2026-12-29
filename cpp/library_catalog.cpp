#include <iostream>
#include <string>
#include <vector>
using namespace std;

struct Book {
    string title;
    string author;
};

int main() {
    vector<Book> books;
    int choice;
    do {
        cout << "\n=== Library Catalog ===\n"
             << "1. Add a book\n2. Show all books\n3. Search by title\n0. Exit\nChoice: ";
        cin >> choice;
        cin.ignore();

        if (choice == 1) {
            Book book;
            cout << "Book title: ";
            getline(cin, book.title);
            cout << "Author: ";
            getline(cin, book.author);
            books.push_back(book);
            cout << "Book added.\n";
        } else if (choice == 2) {
            if (books.empty()) cout << "No books added yet.\n";
            for (const Book &book : books)
                cout << "- " << book.title << " by " << book.author << '\n';
        } else if (choice == 3) {
            string query;
            bool found = false;
            cout << "Title to search: ";
            getline(cin, query);
            for (const Book &book : books) {
                if (book.title.find(query) != string::npos) {
                    cout << "Found: " << book.title << " by " << book.author << '\n';
                    found = true;
                }
            }
            if (!found) cout << "No matching book found.\n";
        }
    } while (choice != 0);
    return 0;
}
