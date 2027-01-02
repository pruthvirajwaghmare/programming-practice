#include <iostream>
struct Shape {
    virtual double area() const = 0;
    virtual ~Shape() = default;
};
struct Circle : Shape {
    double r;
    Circle(double r) : r(r) {}
    double area() const override { return 3.14159265 * r * r; }
};
struct Rectangle : Shape {
    double w, h;
    Rectangle(double w, double h) : w(w), h(h) {}
    double area() const override { return w * h; }
};
int main() {
    Circle c(3);
    Rectangle r(4, 5);
    std::cout << "Circle: " << c.area() << "\nRectangle: " << r.area() << '\n';
}
