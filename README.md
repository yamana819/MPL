# MPL - My Programming Language

A custom compiler project developed using **Flex (Lex)** and **Bison (Yacc)** in C. This language features a unique Turkish-based syntax, strict block management, and semicolon enforcement.

## 🚀 Features

* **Custom Syntax:** Turkish keywords (`tsayi`, `ksayi`, `dondur`).
* **Block Structure:** Code blocks are strictly defined by `-b-` (begin) and `-s-` (stop) tags.
* **Control Flow:** Custom symbols for logic (`??`, `!?`, `!!`).
* **Safety:** Enforces semicolon usage at the end of statements.

## 🛠️ Build & Run

**Requirements:** `gcc`, `flex`, `bison`

```bash
# 1. Compile Lexer
lex mpl.l

# 2. Compile Parser
yacc -d mpl.y

# 3. Build Executable
gcc -o mpl y.tab.c lex.yy.c -lfl

# 4. Run with input file
./mpl < myprog.mpl
