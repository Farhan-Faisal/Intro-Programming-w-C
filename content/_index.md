+++
title = "Getting Started with C"
description = "How a computer understands commands, the kinds of programming languages, compiling with gcc, and your first C program with printf."
sort_by = "weight"
template = "index.html"
page_template = "topic.html"
aliases = ["/getting-started/"]

[extra]
number = 1
course_code = "CSC 2113"
course_title = "Programming Language 1"
institution = "American International University-Bangladesh"
+++


## How Does a Computer Understand Commands?

### A circuit with one transistor

Think about a circuit with one transistor. A transistor has a **gate**. If we put **1** at the gate, current flows. If we put **0** at the gate, current does not flow.

Connect a light bulb to this circuit and you have a very simple "program" with exactly two possible commands:

- `1` means light **on**

- `0` means light **off**

<figure class="figure"><img src="/images/pl1-c/getting-started-transistor-light-switch.png" alt="One transistor, two commands. Gate = 1 lets current flow; gate = 0 stops it." loading="lazy"><figcaption>One transistor, two commands. Gate = 1 lets current flow; gate = 0 stops it.</figcaption></figure>

### More transistors, more commands

Now take a circuit with **two** transistors. Each transistor can be 0 or 1, so together they can be set in 2 x 2 = 2² = **4** different ways: `00`, `01`, `10`, `11`. That is 4 possible commands.

With **three** transistors we get 2³ = **8** commands. Every time we add a transistor, the number of commands doubles.

| **Transistors** | **Possible commands** | **The commands** |
|---|---|---|
| 1 | 2¹ = 2 | 0, 1 |
| 2 | 2² = 4 | 00, 01, 10, 11 |
| 3 | 2³ = 8 | 000, 001, 010, 011, 100, 101, 110, 111 |
| 10 | 2¹⁰ = 1,024 | 0000000000 to 1111111111 |
| n | **2ⁿ** | every combination of n zeros and ones |

<aside class="callout callout-key"><p class="callout-title">Remember</p><div class="callout-body">

With **n** transistors, the number of possible commands is **2ⁿ**.

The more transistors we have, the more commands we can have. More commands can be mapped onto more things that we can make the circuit do.

</div></aside>

### The CPU is just a very big circuit

A CPU is just a circuit with millions (today, billions) of transistors. That means the number of possible commands is huge. **This is why a computer can do so many things:** each command can be mapped to a unique thing the computer can do.

But there is a problem. To make the computer do something, we must give the command in binary, and that binary string can be very long. In a circuit with 10 transistors, each command is 10 bits long. Now imagine a circuit with a billion transistors.

## The Three Families of Programming Languages

Programming languages allow programmers to write software. There are three major families: **machine languages**, **assembly languages** and **high-level languages**.

### Machine language

In the early days, programmers coded directly in binary. This is known as **machine language**. It is the **lowest-level language there is**, and it is the "native" language of the computer.

<p class="code-title">Example of machine code</p>

```c
1110100010101     111010101110
10111010110100    10100011110111
```

Machine language is very difficult to program: **one misplaced 1 or 0 will cause the program to fail.**

### Assembly language

As circuits grew, writing everything in binary became impossible to manage, so programmers started making higher-level languages. **To say a language is higher level, it needs to have more and more English in it.**

A little higher than machine language is **assembly language**. It has a little bit of English. Assembly is made of a small set of basic commands that are tied to a specific processor, and it still has to be translated into machine language before the computer can run it.

<p class="code-title">Example of assembly code</p>

```c
MOV AX, 5      ; move (put) the number 5 into register AX
ADD AX, 3      ; add 3 to AX, so AX now holds 8
```

Notice the English: `MOV` is short for *move*, and `ADD` means *add*. Still, you are working very close to the hardware (`AX` is a storage location inside the CPU).

### High-level languages

Finally, we have modern languages, known as **high-level languages**: Python, C, C++, Java, Fortran and many others. They are a giant leap towards easier programming, because their syntax is similar to English.

<p class="code-title">Example of high-level code</p>

```c
printf("Hello");     // C
print("Hello")       # Python
```

<figure class="figure"><img src="/images/pl1-c/getting-started-language-families.png" alt="The three families of languages. The more English, the higher the level." loading="lazy"><figcaption>The three families of languages. The more English, the higher the level.</figcaption></figure>

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. Between these three, which is the **highest** level: machine language, assembly language or Fortran?

1. A circuit has **4** transistors. How many possible commands are there?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. **Fortran.** It is a high-level language, so it has more English than assembly, and assembly has more than machine language.

1. 2⁴ = **16** possible commands (0000 to 1111).

</div></details>

## Categorizing High-Level Languages

### Not all high-level languages are equally high

Within high-level languages, not all have the same amount of English. Some are higher level and some are lower level. For example, among the languages we listed, **Python has the most English** and **Fortran has the least**.

<figure class="figure"><img src="/images/pl1-c/getting-started-high-level-languages.png" alt="Even among high-level languages, some are higher than others." loading="lazy"><figcaption>Even among high-level languages, some are higher than others.</figcaption></figure>

### Procedural vs object-oriented languages

High-level languages can be categorized into **procedural** and **object-oriented** languages.

|  | **Procedural (POP)** | **Object-Oriented (OOP)** |
|---|---|---|
| How code is written | A sequence of commands that run one after another, step by step | Code is organized around data, using blueprints called **classes** |
| Focus | Structure (the order of steps) | Modelling data |
| Classes? | No | **Yes, OOP languages allow classes** |
| Examples | **C**, Fortran, COBOL | **Python, C++, Java** |

A **class** is a blueprint for a kind of data. For example, a `Student` class could describe that every student has a name and an ID. You will meet classes in later courses; for now you only need to know that OOP languages have them.

<aside class="callout callout-warn"><p class="callout-title">For the exam</p><div class="callout-body">

Just remember the **examples** of each category (C is procedural; Python, C++ and Java are object-oriented) and that **object-oriented languages allow classes**.

</div></aside>

### Compiled vs interpreted languages

High-level languages can also be categorized into **compiled** and **interpreted** languages. For example, C and Fortran are compiled; Python is interpreted. To understand what this means, remember one thing:

<aside class="callout callout-key"><p class="callout-title">Remember</p><div class="callout-body">

A computer is just a circuit that understands binary.

</div></aside>

If we code in a high-level language like C, the computer **cannot understand it**. We need to convert our high-level C code into low-level machine code. This conversion is done by either a **compiler** or an **interpreter**.

- Languages like **C and C++** that use a **compiler** for this conversion are **compiled languages**.

- Languages like **Python** that use an **interpreter** for this conversion are **interpreted languages**.

<figure class="figure"><img src="/images/pl1-c/getting-started-compiler-vs-interpreter.png" alt="A compiler translates the whole program at once; an interpreter translates line by line." loading="lazy"><figcaption>A compiler translates the whole program at once; an interpreter translates line by line.</figcaption></figure>

|  | **Compiler** | **Interpreter** |
|---|---|---|
| How it translates | The whole program, all at once | One line at a time |
| Translation speed | Slower | Faster |
| Execution (running) speed | Faster | Slower |
| Examples | C, C++, Fortran | Python |

<aside class="callout callout-key"><p class="callout-title">In this course</p><div class="callout-body">

We will use **C**, which is a **procedural, compiled** language.

</div></aside>

## From Source File to Running Program

### File extensions

On your computer, the end of a file's name (its **extension**) tells you what kind of file it is.

| **File type** | **Extension** | **Example** |
|---|---|---|
| Word document | .doc / .docx | report.docx |
| Text file | .txt | notes.txt |
| PowerPoint | .ppt / .pptx | lecture1.pptx |
| **C code (source file)** | **.c** | **hello.c** |

The file where you write C code must have a name that ends with `.c`. **Every C file you write must have the extension** `.c`. So a file whose name ends in `.c` contains C code.

### Compiling with gcc

After you finish writing your code, the computer still **cannot run it**, because it is high-level C code and needs to be converted to binary first. For C, our compiler is **gcc**.

If we run gcc on your `.c` file (the **source file**), we get an **executable file**. On Windows, the executable ends with `.exe`. It contains machine code, which the computer can run.

<figure class="figure"><img src="/images/pl1-c/getting-started-source-to-output.png" alt="The path from source file to output." loading="lazy"><figcaption>The path from source file to output.</figcaption></figure>

| **File** | **Contains** | **Who can understand it** |
|---|---|---|
| hello.c (source file) | High-level C code | You (the programmer) |
| hello.exe (executable) | Machine code (binary) | The computer |

If you are using a terminal, these are the commands:

<p class="code-title">Compiling and running</p>

```c
gcc hello.c -o hello      # compile hello.c into an executable named hello
hello.exe                 # run it on Windows (or .\hello.exe in PowerShell)
./hello                   # run it on Linux or macOS
```

On Linux and macOS the executable usually has no extension. If you leave out `-o hello`, gcc names it `a.exe` on Windows or `a.out` on Linux/macOS.

### The four steps

1. **Create** the source file (for example `hello.c`) and write your code.

1. **Compile** it with gcc.

1. **Execute** (run) the executable.

1. **Get the output** on the terminal.

### Where to write and run C

You can use any editor or IDE you like. IDEs such as Code::Blocks run gcc for you when you press Build and Run.

| **Type** | **Tool** | **Link** |
|---|---|---|
| Online | OnlineGDB | https://www.onlinegdb.com/online_c_compiler |
| Online | CodeChef IDE | https://www.codechef.com/ide |
| Desktop | Code::Blocks (with MinGW, includes gcc) | https://sourceforge.net/projects/codeblocks/ |
| Desktop | Dev-C++ | http://fresh2refresh.com/c-programming/c-environment-setup/ |

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. You see a file named `lab1.c`. What does it contain?

1. Can the computer run `lab1.c` directly? If not, what must you do first?

1. Is C procedural or object-oriented? Compiled or interpreted?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. C code (it is a C source file).

1. No. The computer only understands machine code. You must first compile it with gcc to get an executable, then run the executable.

1. C is **procedural** and **compiled**.

</div></details>

## Your First C Program

### The skeleton every C program must have

To start writing a C program, we write:

<p class="code-title">skeleton.c</p>

```c
int main(){

    return 0;
}
```

<aside class="callout callout-warn"><p class="callout-title">Rule</p><div class="callout-body">

**Whatever the program does, your source file must have this.** Even if you cannot solve a question, start by writing the skeleton.

</div></aside>

When we run C code, the computer looks for the line `int main(){`. **This is where code execution starts.** At the line `return 0;`, **code execution ends**.

If you write code before `int main()` or after `return 0;`, that code will not run. So **write your code between** `int main(){` **and** `return 0;`. (The only thing that goes above `main` is the `#include` line, explained below.)

### Displaying something on the terminal: printf

The first thing we will do with C is **display something on the terminal**. To do that, write:

```c
printf("AIUB");
```

Notice three things:

- It is `printf`, **not** `print`.

- There are round brackets `( )`.

- There are double quotes `" "`. **Whatever you want to display goes between the quotes.**

Here the text is `AIUB`, so `AIUB` is printed on the terminal:

<p class="code-title">aiub.c</p>

```c
#include <stdio.h>

int main(){
    printf("AIUB");
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>AIUB</pre></figure>

### Several printf statements

Now three printf statements, one after another:

<p class="code-title">three.c</p>

```c
#include <stdio.h>

int main(){
    printf("AIUB");
    printf("EEE");
    printf("Hello World");
    return 0;
}
```

Compiled with gcc and run, it prints:

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>AIUBEEEHello World</pre></figure>

All three are printed, and they are all on **the same line**. printf only prints exactly what is inside the quotes, nothing more.

### Moving to the next line: \n

When you type by hand, you press **Enter** to go to the next line. printf works the same way: we add `\n` at the end of the text to tell the computer to **move the cursor to the next line**.

<p class="code-title">three_lines.c</p>

```c
#include <stdio.h>

int main(){
    printf("AIUB\n");
    printf("EEE\n");
    printf("Hello World\n");
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>AIUB&#10;EEE&#10;Hello World</pre></figure>

Now all three are on different lines. Two details:

- It is a **backslash** `\n`, not a forward slash `/n`. `/n` will just print the characters /n.

- `\n` goes **inside** the quotes, and it can go anywhere in the text. `printf("AIUB\nEEE\n");` prints AIUB and EEE on two lines using one printf.

### #include <stdio.h>

At the top of the program you see the line `#include <stdio.h>`. **stdio.h is a library** (the name stands for *standard input output*).

In our code we used the command (function) `printf` to print on the terminal. But **we did not create this command, we only used it**. A programmer before us created printf and put its code into the library `stdio.h`. When we write `#include <stdio.h>`, all of those specifications are pulled into our code file, which is why we are able to use printf.

So: if you use printf, you must have `#include <stdio.h>` at the very top of your file.

### Semicolons

Look at the lines inside `main()`. **Any line inside main that does not have a** `{` **or** `}` **ends with a semicolon** `;`**.** The semicolon tells C that the statement is finished, like a full stop at the end of a sentence.

| **Line** | **Semicolon?** |
|---|---|
| `int main(){` | No (has `{`) |
| `printf("AIUB\n");` | **Yes** |
| `return 0;` | **Yes** |
| `}` | No |
| `#include <stdio.h>` | No (it is outside main) |

### C is case sensitive

Capital and small letters are different in C. `printf` works, but `Printf` or `PRINTF` will not. `main` works, but `Main` will not.

### Putting it all together

<figure class="figure"><img src="/images/pl1-c/getting-started-parts-of-a-c-program.png" alt="The parts of a C program." loading="lazy"><figcaption>The parts of a C program.</figcaption></figure>

### Common mistakes

| **Mistake** | **Wrong** | **Correct** |
|---|---|---|
| Using print instead of printf | `print("AIUB");` | `printf("AIUB");` |
| Missing semicolon | `printf("AIUB")` | `printf("AIUB");` |
| Missing quotes | `printf(AIUB);` | `printf("AIUB");` |
| Forward slash instead of backslash | `printf("AIUB/n");` | `printf("AIUB\n");` |
| Wrong capital letter | `Printf("AIUB");` | `printf("AIUB");` |
| Forgetting the library | no `#include <stdio.h>` | add `#include <stdio.h>` at the top |
| Code outside main | printf after `return 0;` or before `int main()` | put it between `int main(){` and `return 0;` |
| Wrong file extension | `hello.txt`, `hello.docx` | `hello.c` |

## Sample Program

This sample brings together everything in this topic and introduces **comments**. Its comments also give a first look at data types, which are covered in the next topic.

<p class="code-title">sample1.c</p>

```c
#include <stdio.h>

/*
    Course: Programming Language 1
    Topic: Printing Output and Introduction to Data Types

    In C, we use different data types to store different
    kinds of values.

    Examples:

    9           -> whole number          -> integer
    9.5         -> decimal number        -> float
    9.555555555 -> precise decimal       -> double
    '9'         -> character             -> char
    '%'         -> character             -> char
    'a'         -> character             -> char
    8           -> whole number          -> integer
    8.77        -> decimal number        -> float
    1 / 0       -> true / false value    -> boolean

    Common Data Types in C:

    1. int      -> stores whole numbers
    2. float    -> stores decimal numbers
    3. double   -> stores more precise decimal numbers
    4. char     -> stores a single character
    5. bool     -> stores true or false values

    Note:
    To use bool in C, we need to include another header file:
        #include <stdbool.h>

    Since this program only prints text, we are only using:

        #include <stdio.h>
*/

/*
    main() is the starting point of every C program.
    The program starts running from here.
*/

int main() {

    // This is a single-line comment.
    // Comments are ignored by the computer.
    // They are used to explain the code.

    /*
        This is a multi-line comment.
        It can be used to write longer explanations.
    */

    // printf() is used to print output on the screen.

    printf("Hello World\n");
    printf("PL1\n");
    printf("EEE\n");

    /*
        \n means newline.
        It moves the cursor to the next line after printing.
    */

    // return 0 means the program ended successfully.

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Hello World&#10;PL1&#10;EEE</pre></figure>

### Comments

A **comment** is a note for humans. The computer ignores it completely, so comments do not change the output. Comments do not need a semicolon.

| **Type** | **How to write it** | **Use** |
|---|---|---|
| Single-line | `// your note` | A short note; everything after // on that line is ignored |
| Multi-line | `/* your note */` | Longer explanations; everything between /* and */ is ignored, even across lines |

## Summary
| **Concept** | **One-line summary** |
|---|---|
| Transistors and commands | n transistors give 2ⁿ possible commands |
| Machine language | Pure binary; lowest level |
| Assembly language | A little English (MOV, ADD); tied to a processor |
| High-level language | Mostly English: Python, C, C++, Java, Fortran |
| Procedural vs OOP | C is procedural; Python, C++, Java are OOP; OOP allows classes |
| Compiled vs interpreted | C, C++, Fortran are compiled; Python is interpreted |
| Source file / executable | .c holds C code; gcc turns it into .exe (machine code) |
| main | Execution starts at int main(){ and ends at return 0; |
| printf and \n | printf displays text between quotes; \n moves to the next line |
| stdio.h | The library that contains printf |

## Exercises

Save each program in its own `.c` file, compile it with gcc and run it.

### Exercise 1
Write a C program to print **your name and ID** on the screen. The two should be printed on **different lines**.

<p class="code-title">ex1.c (starter file)</p>

```c
/*
    Question 1
    - Write a C program to print your name and ID on the screen
    - The two should be printed on different lines
*/
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

Replace the name and ID with your own.

<p class="code-title">ex1.c (solution)</p>

```c
#include <stdio.h>

/*
    Question 1
    - Write a C program to print your name and ID on the screen
    - The two should be printed on different lines
*/

int main() {
    printf("Name: Abdul Karim\n");
    printf("ID: 26-12345-1\n");
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Name: Abdul Karim&#10;ID: 26-12345-1</pre></figure>

The `\n` at the end of the first printf is what puts the ID on a different line. The same result with one printf: `printf("Name: Abdul Karim\nID: 26-12345-1\n");`

</div></details>

### Exercise 2: Predict the output
Without running it, write down exactly what this program prints. Then run it to check.

<p class="code-title">ex2.c</p>

```c
#include <stdio.h>
int main(){
    printf("C is ");
    printf("fun\n");
    printf("PL1\nAIUB\n");
    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>C is fun&#10;PL1&#10;AIUB</pre></figure>

The first printf has no `\n`, so `fun` continues on the same line. The last printf contains two `\n`, so it prints two lines.

</div></details>

### Exercise 3: Find and fix the errors
This program is supposed to print `Hello World`, `AIUB` and `EEE` on three different lines. Find **all** the mistakes and fix them.

<p class="code-title">ex3.c</p>

```c
#include <stdio.h>
int main(){
    print("Hello World\n")
    printf("AIUB/n");
    Printf("EEE\n");
    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

Four mistakes: `print` should be `printf`; the first statement is missing its semicolon; `/n` should be `\n`; `Printf` should be `printf` (C is case sensitive).

<p class="code-title">ex3.c (fixed)</p>

```c
#include <stdio.h>
int main(){
    printf("Hello World\n");
    printf("AIUB\n");
    printf("EEE\n");
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Hello World&#10;AIUB&#10;EEE</pre></figure>

</div></details>

### Exercise 4: Categorize the languages
Fill in the table.

| **Language** | **Procedural or OOP?** | **Compiled or interpreted?** |
|---|---|---|
| C |  |  |
| C++ |  |  |
| Python |  |  |
| Fortran |  |  |

Also: which is the higher-level language, Python or Fortran? And is `MOV AX, 5` machine, assembly or high-level code?

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Language** | **Procedural or OOP?** | **Compiled or interpreted?** |
|---|---|---|
| C | Procedural | Compiled |
| C++ | OOP | Compiled |
| Python | OOP | Interpreted |
| Fortran | Procedural | Compiled |

Python is higher level than Fortran (more English). `MOV AX, 5` is **assembly** code.

</div></details>

### Exercise 5: Transistors
How many possible commands does a circuit with **6** transistors have? How long (in bits) is each command?

<details class="solution"><summary>Solution</summary><div class="solution-body">

2⁶ = **64** possible commands. Each command is **6 bits** long (one bit per transistor).

</div></details>

### Exercise 6: Print a box
Write a program that prints this exact pattern:

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Expected output</span></figcaption><pre>*****&#10;*   *&#10;*****</pre></figure>

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex6.c</p>

```c
#include <stdio.h>
int main(){
    printf("*****\n");
    printf("*   *\n");
    printf("*****\n");
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>*****&#10;*   *&#10;*****</pre></figure>

</div></details>
