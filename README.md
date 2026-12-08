# Scientific Calculator using Lex and Yacc

## Team Member
- **Rakib Mallick** (Solo Project)

## Project Overview
A fully functional scientific calculator built using Lex (Flex) and Yacc (Bison). It supports 30+ mathematical functions, variables, degree/radian modes, and robust error recovery.

## Features
- **Arithmetic:** +, -, *, /, %, ^ (power), ! (factorial)
- **Trigonometry:** sin, cos, tan, asin, acos, atan (with deg/rad mode)
- **Hyperbolic:** sinh, cosh, tanh, etc.
- **Logarithmic:** ln, log, log2, exp
- **Math Functions:** sqrt, cbrt, abs, floor, ceil, round, pow, mod, hypot
- **Variables:** User can define and use variables (e.g., x = 5, y = x*2)
- **Error Recovery:** Handles division by zero, syntax errors, and domain errors without crashing.

## How to Build and Run
### Using Makefile (Recommended):
make
./calc

### Manual Build:
bison -d calc.y
flex calc.l
gcc lex.yy.c calc.tab.c -o calc -lm
./calc

### Batch Mode:
./calc test.txt
