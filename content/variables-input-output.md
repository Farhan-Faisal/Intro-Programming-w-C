+++
title = "Variables, Input and Output"
description = "Data types, variables and placeholders; taking input with scanf; planning programs with pseudocode and flowcharts."
weight = 2

[extra]
number = 2
+++

## Data Types

Data comes in different kinds. The number 9, the number 9.5 and the letter a are different kinds of data, and C needs to know which kind it is dealing with. In this course, we will use **5 types of data**: `int`, `float`, `double`, `char` and `bool`.

| **Data type** | **What it stores** | **Examples** |
|---|---|---|
| **int** | Integer: a whole number (no decimal point) | `9`, `8`, `-3`, `0`, `2026` |
| **float** | A decimal number | `9.5`, `8.77`, `20.5` |
| **double** | A decimal number, with more precision | `9.555555555` |
| **char** | Any **single** symbol enclosed in **single** inverted commas | `'a'`, `'9'`, `'%'`, `'A'` |
| **bool** | Binary: 1 (true) or 0 (false) | `1`, `0` |

Some things to notice:

- `9` is an int, but `'9'` (in single quotes) is a **char**. The quotes change the type. Once a digit is inside single quotes, C treats it as a symbol, not a number you can do math with.

- A char holds **one** symbol only. `'a'` is a char; `'ab'` is not.

- float and double both store decimals. double is more precise (it keeps more digits after the decimal point).

<aside class="callout callout-warn"><p class="callout-title">Rules for this course</p><div class="callout-body">

**For decimal numbers, use** `float`**.** In this course we use float, not double.

**For true/false (bool) values, use** `int` and store 1 or 0. (Using `bool` in C needs an extra header file, `#include <stdbool.h>`, so we will just use integers.)

</div></aside>

This is the same list from the comments of the sample program in Getting Started:

<p class="code-title">From sample1.c (Getting Started)</p>

```c
9           -> whole number          -> integer
9.5         -> decimal number        -> float
9.555555555 -> precise decimal       -> double
'9'         -> character             -> char
'%'         -> character             -> char
'a'         -> character             -> char
8           -> whole number          -> integer
8.77        -> decimal number        -> float
1 / 0       -> true / false value    -> boolean
```

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. What type of data is `9`?

1. What type of data is `9.5`?

1. What type of data is `'6'`?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. `9` is an **int** (whole number).

1. `9.5` is a **float** (decimal number).

1. `'6'` is a **char**. It is in single quotes, so it is a symbol, not a number.

</div></details>

## Storing Data: Variables

To store data in our programs, we need to make **variables** that match the data type. For example, to store integer data, we first need to make an integer variable. To store a decimal, we make a float variable. To store a symbol, we make a char variable.

Think of a variable as a box with a name on it. The box can only hold the kind of data it was made for.

### Making a variable

To make an integer variable, we first write its **type** (`int`), followed by a **name**, and end with a semicolon:

```c
int x;
```

Here the variable type is `int` and the variable name is `x`.

### Naming rules

Your variable name can be anything you want: `abc`, `a`, `b`, `ghsngk`, `total`, `price`. But:

- It **cannot contain symbols** such as `%`, `$`, `-` or a space. (The underscore `_` is the one exception: `first_number` is allowed.)

- It **cannot start with a number**. `num2` is fine; `2num` is not.

- Names are case sensitive: `x` and `X` are two different variables.

- You cannot use a word that already means something in C, such as `int`, `float` or `return`.

| **Name** | **Allowed?** | **Why** |
|---|---|---|
| `x`, `abc`, `ghsngk` | Yes | Letters only |
| `num2`, `R1` | Yes | Numbers are fine after the first letter |
| `first_number` | Yes | Underscore is allowed |
| `2num` | **No** | Starts with a number |
| `my-num`, `total$` | **No** | Contains a symbol |
| `my num` | **No** | Contains a space |
| `int` | **No** | Already a C word |

### Declaration, assignment and initialization

After creating `x`, we can give it a value with `=`:

```c
int x;      // declaration: create the variable
x = 10;     // assignment: give it a value
```

The line where you create a variable is called **declaration**. The line where you give it a value is called **assignment**.

You can also do both on the same line. This is called **initialization**:

```c
float m = 99.5;     // initialization: create and give a value in one line
```

| **Term** | **What it does** | **Example** |
|---|---|---|
| Declaration | Creates the variable (type + name) | `int x;` |
| Assignment | Gives an existing variable a value | `x = 10;` |
| Initialization | Declaration and assignment on the same line | `float m = 99.5;` |

<figure class="figure"><img src="/images/pl1-c/lab1_notes-f0ae614efc5934a4d3ef44732defd030e12ad7ce.png" alt="Variables as named boxes. Each one has a name, a type and a value." loading="lazy"><figcaption>Variables as named boxes. Each one has a name, a type and a value.</figcaption></figure>

## Doing Math with Variables

You can use two variables, do math with them, and store the result in another variable:

```c
int x = 10;
float m = 99.5;
float y = m + x;     // y = 109.5
```

C takes the value inside `m` (99.5), adds the value inside `x` (10), and stores the result (109.5) in `y`. Since the result has a decimal, `y` must be a **float**. If any of the values in a calculation is a decimal, store the result in a float.

| **Operation** | **Symbol** | **Example** | **Result (x = 10, m = 99.5)** |
|---|---|---|---|
| Addition | `+` | `m + x` | 109.5 |
| Subtraction | `-` | `m - x` | 89.5 |
| Multiplication | `*` | `m * x` | 995 |
| Division | `/` | `m / x` | 9.95 |

Use round brackets `( )` to control the order, just like in math: `(a + b) / 2` adds first, then divides.

## Printing the Value of a Variable

Now say you want to print the value of `y`. If you write:

```c
printf("y");
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>y</pre></figure>

it prints the letter **y** literally, not its value. printf prints whatever is between the quotes exactly as it is written.

### Placeholders

To print the value of a variable, we need to use a **placeholder**. A placeholder is formed using `%` and the **first letter of the variable's type**:

| **Variable type** | **Placeholder** | **Example** |
|---|---|---|
| **i**nt | `%i` | `printf("%i\n", x);` |
| **f**loat | `%f` | `printf("%f\n", y);` |
| **c**har | `%c` | `printf("%c\n", grade);` |

<aside class="callout callout-key"><p class="callout-title">Note</p><div class="callout-body">

The first-letter rule works for the types we use in this course: int, float and char. Since we use int for true/false values, those also print with `%i`. You may also see `%d` used for int in other code; it does the same thing as `%i`. If you ever use double, its placeholder is `%lf`, not `%d`; `%d` with a double prints garbage.

</div></aside>

### How to use a placeholder

So to print `y`, we write:

```c
printf("%f \n", y);
```

Put a placeholder matching the variable's type **inside the double quotes**, and after the closing quote put a **comma and the variable name**.

<p class="code-title">print_y.c</p>

```c
#include <stdio.h>

int main(){
    int x;
    x = 10;
    float m = 99.5;
    float y = m + x;
    printf("%f \n", y);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>109.500000</pre></figure>

Notice that `%f` prints **six digits after the decimal point** by default, so 109.5 is printed as 109.500000.

### Descriptive printing

A bare number is not very helpful to someone reading the output. To make printing more descriptive, write text around the placeholder:

```c
printf("The value of y is %f \n", y);
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>The value of y is 109.500000</pre></figure>

**Remember: the variable's value goes in the placeholder.** Everything else between the quotes is printed exactly as written.

<figure class="figure"><img src="/images/pl1-c/lab1_notes-796df33ee8043eb3890e5f37940d629c330f679d.png" alt="The value of y replaces %f when the line is printed." loading="lazy"><figcaption>The value of y replaces %f when the line is printed.</figcaption></figure>

### More than one placeholder

You can use several placeholders in one printf. List the variables after the quotes, separated by commas, **in the same order** as their placeholders:

```c
printf("x is %i and y is %f\n", x, y);
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>x is 10 and y is 109.500000</pre></figure>

The first variable (`x`) goes into the first placeholder (`%i`), and the second (`y`) goes into the second (`%f`).

### Common mistakes

| **Mistake** | **Wrong** | **Correct** |
|---|---|---|
| Variable name in quotes | `printf("y");` | `printf("%f\n", y);` |
| Forgetting the variable | `printf("%f\n");` | `printf("%f\n", y);` |
| Placeholder does not match the type | `printf("%i\n", y);` (y is float) | `printf("%f\n", y);` |
| Using an int for a decimal | `int price = 45.5;` (stores 45) | `float price = 45.5;` |
| char without single quotes | `char grade = A;` | `char grade = 'A';` |
| Name starts with a number | `int 2num = 5;` | `int num2 = 5;` |
| Missing semicolon | `float m = 99.5` | `float m = 99.5;` |

## The Problem with Fixed Values

Here is a small program that calculates the total resistance of a circuit with two resistors in series:

<p class="code-title">series_fixed.c</p>

```c
#include<stdio.h>

int main(){
    int R1 = 10;
    int R2 = 20;

    int total = R1 + R2;

    printf("Total resistance is %i \n", total);   // I/O
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Total resistance is 30</pre></figure>

It prints **30**. Now say your circuit has a **10 ohm** and a **40 ohm** resistor. You would need to go into the code and change the value of `R2` to 40, then compile and run again.

So whenever the circuit changes, we cannot just use the program; we have to update the values in the code.

The apps you use every day never make you edit their code to change values. They give you an interface where **you give the values**, and the app works with whatever you gave it.

Right now, if we ship our program, it can only calculate the total resistance of one circuit: 10 ohm and 20 ohm. To make it **dynamic**, we will change the program so the **user types the values in the terminal**, and `R1` and `R2` get their values from what the user typed.

<aside class="callout callout-key"><p class="callout-title">Key idea</p><div class="callout-body">

A useful program should not need to be edited to work on new values. The values should come from the **user**, at the time the program runs.

</div></aside>

## Taking Input: scanf

To do that, we use **scanf**. scanf pulls values from the terminal into variables, so we no longer need to put the values in the code.

```c
int R1;
scanf("%i", &R1);
```

When the program reaches this line, the **cursor gets stuck in the terminal**, waiting. When the user types a number and presses Enter, that number becomes the value of `R1`.

<figure class="figure"><img src="/images/pl1-c/lecture2_notes-5786707f25a554f7a35412db054e20d2ef9cc4a5.png" alt="scanf takes what the user types and stores it in the variable." loading="lazy"><figcaption>scanf takes what the user types and stores it in the variable.</figcaption></figure>

### The two scanf rules

<aside class="callout callout-warn"><p class="callout-title">Remember</p><div class="callout-body">

1. **No** `\n` **inside scanf.** `\n` is for printing; scanf only reads.

1. **Put an** `&` **sign before the variable name** in scanf: `&R1`, not `R1`. The `&` tells scanf **where** to store the value.

</div></aside>

Also, just like printf, the placeholder must match the variable's type: `%d` (or `%i`) for int, `%f` for float, `%c` for char.

### Making the program dynamic

<p class="code-title">series_dynamic.c</p>

```c
#include<stdio.h>

int main(){

    int R1;
    printf("Please input an integer for R1:"); // I/O
    scanf("%i", &R1); // I/O
    // we dont put \n inside scanf
    // We need to put an & sign before the destination variable name in scanf

    int R2;
    printf("Please input an integer for R2:"); // I/O
    scanf("%i", &R2); // I/O

    int total = R1 + R2;

    printf("Total resistance is %i \n", total); // I/O

    return 0;
}
```

Now when we run the code:

1. First, the instruction for R1 is printed.

1. Then the cursor gets stuck. We type a value and press Enter; that becomes the value of `R1` (via scanf).

1. Then the instruction for R2 is printed, and the cursor gets stuck again. We type the second value; that becomes the value of `R2`.

1. Finally, `total` is calculated and printed.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input an integer for R1:<kbd>10</kbd>&#10;Please input an integer for R2:<kbd>40</kbd>&#10;Total resistance is 50</pre></figure>

Run it again with different values and you get a different answer, **without touching the code**.

<aside class="callout callout-key"><p class="callout-title">Always print a message before scanf</p><div class="callout-body">

Without the printf line, the user just sees a blinking cursor and has no idea the program is waiting for them, or what to type. A printf before every scanf tells the user what to enter.

</div></aside>

### Placeholders in scanf

| **Type** | **printf** | **scanf** |
|---|---|---|
| int | `%d` or `%i` | `%d` (see the note below) |
| float | `%f` | `%f` |
| double | `%lf` (or `%f`) | `%lf` (**must** be %lf) |
| char | `%c` | `%c` |

<aside class="callout callout-key"><p class="callout-title">Note: use %d in scanf</p><div class="callout-body">

In printf, `%d` and `%i` are identical. In scanf they are **almost** the same, and `%i` works fine in the program above. The difference: `%i` treats numbers starting with 0 in a special way. If the user types `010`, `%i` stores **8** and `%d` stores **10**. Use `%d` in scanf and you will never be caught by this.

For a double, printf accepts `%f` or `%lf`, but scanf **must** use `%lf`. Using `%f` in scanf with a double stores the wrong value.

</div></aside>

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. Find the two mistakes: `scanf("%d\n", R1);`

1. Why do we print a message before each scanf?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. There should be no `\n` inside scanf, and `R1` needs an `&`: `scanf("%d", &R1);`

1. So the user knows the program is waiting for them and what value to type.

</div></details>

## Worked Example: Perimeter of a Rectangle

Try this yourself before reading the solution.

<p class="code-title">Question</p>

```c
Write a program to calculate the perimeter of a rectangle

Formula:
    Perimeter = 2 * (height + width)

Steps:
1. take height as input (I/O)
2. take width as input (I/O)
3. calculate perimeter (perimeter = 2 * (height + width))
4. print perimeter (I/O)
```

### Solution

<p class="code-title">perimeter.c</p>

```c
#include <stdio.h>

int main()
{
    // Declare variables to store height and width
    float height;
    float width;

    // Declare variable to store perimeter
    float perimeter;

    // Take height input from the user
    printf("Please input height: ");
    scanf("%f", &height);

    // Take width input from the user
    printf("Please input width: ");
    scanf("%f", &width);

    // Calculate the perimeter of the rectangle
    perimeter = 2 * (height + width);

    // Print the perimeter
    printf("The value of perimeter is %.2f\n", perimeter);

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input height: <kbd>4</kbd>&#10;Please input width: <kbd>3</kbd>&#10;The value of perimeter is 14.00</pre></figure>

Each step in the question became one or two lines of code: the two input steps became printf + scanf pairs, the calculation step became one line, and the print step became one printf. `%.2f` prints the float with **2 digits after the decimal point** (more on this in More on printf and scanf, below).

Variable names are your choice. This version calls length and width `c` and `d` and works exactly the same, but `height` and `width` make the code much easier to read:

<p class="code-title">Same program, different names (from ex1.c)</p>

```c
float c;
float d;
printf("Please input length: ");
scanf("%f", &c);
printf("Please input width: ");
scanf("%f", &d);
float perimeter = 2 * (c + d);
printf("The value of perimeter is %f\n", perimeter);
```

## How to Solve a Problem: Pseudocode and Flowcharts

The question above gave you the **steps** for solving the problem. Usually the steps are not given, and you have to work them out yourself. Here is how.

<figure class="figure"><img src="/images/pl1-c/lecture2_notes-3d528a17a74badd01bac35c77f74c7710dff3f93.png" alt="From question to code." loading="lazy"><figcaption>From question to code.</figcaption></figure>

### Work out what you need

When you look at a question, think about **the values you need to solve it**. For the perimeter, you need **height** and **width**.

The question does not give you the values of height and width, **so you need to take them as input from the user.**

### Pseudocode

Once you understand that, **write down the steps in English, in order** (sequentially). Any step where you need to **take input** or **print something** is called an **input/output** or **I/O** step. Write next to each one that it is I/O.

This sequence of steps is known as **pseudocode**. For our problem, the pseudocode is:

<p class="code-title">Pseudocode</p>

```txt
1. take height as input (I/O)
2. take width as input (I/O)
3. calculate perimeter (perimeter = 2 * (height + width))
4. print perimeter (I/O)
```

Pseudocode is not C. It is plain English, so you can write it before you know how to code each step. The order matters: you cannot calculate the perimeter before you have height and width.

### Flowchart

After we write the pseudocode, we make a **diagram to visualize the steps**. This is called a **flowchart**.

- A flowchart **always** has a **Start** block and an **End** block. These are **oval** shaped.

- In between, there is one block for each step.

- An **I/O step** goes in a **slanted rectangle** (parallelogram).

- A **calculation step** goes in a simple **rectangle**.

- **Arrows** connect the blocks in the order the steps happen.

<figure class="figure"><img src="/images/pl1-c/lecture2_notes-7655df27ff81f8637ce8c2b820185546fed44880.png" alt="The flowchart shapes we use so far." loading="lazy"><figcaption>The flowchart shapes we use so far.</figcaption></figure>

Here is the flowchart for the perimeter problem. Each line of the pseudocode became one block:

<figure class="figure"><img src="/images/pl1-c/lecture2_notes-9ac00f75a760729d3340ccbe21739d022aeaa951.png" alt="Flowchart: perimeter of a rectangle." loading="lazy"><figcaption>Flowchart: perimeter of a rectangle.</figcaption></figure>

### Then the code

Finally, once you are done with the pseudocode and flowchart, you write the code, as in the worked example above. Every I/O input step becomes a printf + scanf pair, every calculation becomes an assignment line, and every I/O print step becomes a printf.

| **Pseudocode step** | **Flowchart shape** | **C code** |
|---|---|---|
| take height as input (I/O) | Slanted rectangle | `printf("Please input height: ");` + `scanf("%f", &height);` |
| calculate perimeter | Rectangle | `perimeter = 2 * (height + width);` |
| print perimeter (I/O) | Slanted rectangle | `printf("The value of perimeter is %.2f\n", perimeter);` |

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. Which shape is used for `scanf("%f", &r);` in a flowchart?

1. Which shape is used for `area = 3.14 * r * r;`?

1. Write the pseudocode for the dynamic series resistance program in Making the program dynamic.

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. A **slanted rectangle**, because it is an input (I/O) step.

1. A **rectangle**, because it is a calculation step.

1. Pseudocode:

<p class="code-title">Pseudocode</p>

```txt
1. take R1 as input (I/O)
2. take R2 as input (I/O)
3. calculate total (total = R1 + R2)
4. print total (I/O)
```

</div></details>

## More on printf and scanf

### printf and scanf at a glance

- `printf()` **displays output**, for example on the screen.

- `scanf()` **reads input**, for example from the keyboard.

- Both are declared in the **stdio.h** header file, which is why every program needs `#include <stdio.h>`.

- Both are **case sensitive**: `printf` and `Printf` are not the same.

### Controlling decimal places: %.2f

By default `%f` prints six digits after the decimal point. Put `.` and a number between `%` and `f` to choose how many digits you want.

<p class="code-title">gpa.c</p>

```c
#include <stdio.h>
int main(){
    float gpa = 3.0;
    printf("My Gpa is 3.99\n");
    printf("My Gpa is %f \n", gpa);
    printf("My Gpa is %.2f \n", gpa);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>My Gpa is 3.99&#10;My Gpa is 3.000000&#10;My Gpa is 3.00</pre></figure>

Notice the first line prints **3.99** even though `gpa` is 3.0. It has no placeholder, so it just prints the text between the quotes, exactly as written. `%.1lf` works the same way for a double (one decimal place).

### Format specifiers

printf can print constant values such as characters (a, b, c, z), floats (3.994, 12.45) and integers (1, 10, 1000, 5647).

| **Specifier** | **printf: displays** | **scanf: takes input into** |
|---|---|---|
| `%d` | an integer variable | an integer variable |
| `%c` | a character variable | a character variable |
| `%f` | a float variable | a float variable |
| `%lf` | a double variable | a double variable |

<p class="code-title">all_types.c</p>

```c
#include <stdio.h>
int main(){
    int no = 150;
    float flt = 10.234;
    double dbl = 20.123456;
    char ch = 'A';
    no = 5 * no;
    printf("Integer value: %d\n" , no);
    printf("Float value: %f \n", flt);
    printf("Double value: %lf \n", dbl);
    printf("Character: %c \n", ch);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Integer value: 750&#10;Float value: 10.234000&#10;Double value: 20.123456&#10;Character: A</pre></figure>

The line `no = 5 * no;` changes `no` from 150 to **750** before it is printed. The value printed is whatever the variable holds **at the moment printf runs**.

### Escape sequences

`\n` is one of a family of special characters called **escape sequences**. Each starts with a backslash.

| **Escape sequence** | **Meaning** |
|---|---|
| `\n` | New line |
| `\t` | Horizontal tab (a wide gap, like pressing Tab) |
| `\'` | Single quote |
| `\b` | Backspace |
| `\f` | Form feed |
| `\r` | Carriage return |
| `\0` | Null |

<p class="code-title">escape.c</p>

```c
#include <stdio.h>
int main(){
    printf("My name is \t Rahim. \nI am teaching \'C programming\'\n");
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>My name is          Rahim.&#10;I am teaching 'C programming'</pre></figure>

### More scanf examples

Reading a float, with a tab after the prompt:

<p class="code-title">read_gpa.c</p>

```c
#include <stdio.h>

int main(){
    // a floating point variable
    float gpa;

    printf("Enter your gpa:\t");
    scanf("%f", &gpa);

    printf("Your gpa is: %f \n", gpa);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter your gpa:        <kbd>3.887</kbd>&#10;Your gpa is: 3.887000</pre></figure>

## Library of Header Files

`stdio.h` is one of many libraries that come with C. Each header file gives you ready-made functions for one area. You include the one you need with `#include`.

| **Header file** | **What it is for** |
|---|---|
| **stdio.h** | Input/Output operations (printf, scanf) |
| string.h | Strings |
| time.h | Time |
| math.h | Numerics (math functions) |
| ctype.h | Character handling functions |
| assert.h | Diagnostics |
| errno.h | Errors |
| float.h | Characteristics of floating-point types |
| iso646.h | ISO 646 alternative operator spellings |
| limits.h | Sizes of integral types |
| locale.h | Localization |
| setjmp.h | Non-local jumps |
| signal.h | Handling signals |
| stdarg.h | Variable arguments handling |
| stddef.h | Standard definitions |
| stdlib.h | Standard general utilities |

For now, you only need `stdio.h`. You may see the math and character libraries written as cmath.h and type.h; their correct C names are **math.h** and **ctype.h**.

## Common Mistakes
| **Mistake** | **Wrong** | **Correct** |
|---|---|---|
| Missing & in scanf | `scanf("%d", R1);` | `scanf("%d", &R1);` |
| \n inside scanf | `scanf("%d\n", &R1);` | `scanf("%d", &R1);` |
| %f in scanf for a double | `scanf("%f", &y);` (y is double) | `scanf("%lf", &y);` |
| Placeholder does not match | `scanf("%d", &height);` (height is float) | `scanf("%f", &height);` |
| No message before scanf | only `scanf("%f", &r);` | `printf("Please input radius: ");` first |
| Calculating before input | `perimeter = 2 * (height + width);` above the scanf lines | calculate **after** both inputs are taken |
| Forgetting the oval | flowchart without Start/End | always begin with Start and end with End |

## Summary
| **Concept** | **One-line summary** |
|---|---|
| Data types (this course) | int (whole), float (decimal), double (precise decimal), char (one symbol in single quotes), bool (1/0) |
| Rules in this course | Use float for decimals; use int (1 or 0) for true/false |
| Variable | A named box that stores one value of one type |
| Naming | No symbols (except _), no spaces, cannot start with a number |
| Declaration | `int x;` |
| Assignment | `x = 10;` |
| Initialization | `float m = 99.5;` |
| Math | `float y = m + x;` stores the result in y |
| Placeholder | % + first letter of the type: %i, %f, %c |
| Printing a value | `printf("The value of y is %f\n", y);` |
| Fixed values | A program with values written in the code only works for those values |
| scanf | Takes a value typed in the terminal and stores it in a variable |
| scanf rules | No \n inside scanf; & before the variable name |
| scanf placeholders | %d int, %f float, %lf double, %c char |
| I/O step | Any step that takes input or prints something |
| Pseudocode | The steps in English, in order, with I/O steps marked |
| Flowchart | Oval = Start/End; slanted rectangle = I/O; rectangle = calculation |
| Order of work | Question, values needed, pseudocode, flowchart, code |
| %.2f | Prints a float with 2 digits after the decimal point |
| Escape sequences | \n new line, \t tab, \' single quote |
| stdio.h | The header file that declares printf and scanf |

## Sample Programs
### Sample 1: Every data type

This program uses every data type in this course and prints each value with the matching placeholder.

<p class="code-title">sample_lab1.c</p>

```c
#include <stdio.h>

int main(){
    int age = 20;          // whole number
    float cgpa = 3.75;     // decimal number
    char grade = 'A';      // single symbol
    int passed = 1;        // true/false stored as int (1 = true)

    printf("Age: %i\n", age);
    printf("CGPA: %f\n", cgpa);
    printf("Grade: %c\n", grade);
    printf("Passed: %i\n", passed);
    printf("Age is %i and grade is %c\n", age, grade);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Age: 20&#10;CGPA: 3.750000&#10;Grade: A&#10;Passed: 1&#10;Age is 20 and grade is A</pre></figure>

### Sample 2: Data types, scanf and printf

Takes an int, a float and a double from the user, then prints them, and shows printing several values in one line.

<p class="code-title">sample1_variables_scanf_printf.c</p>

```c
#include <stdio.h>

/*
    Topic:
    Data Types, Variables, scanf(), and printf()

    Data Types:

    1. Integer
        - Whole numbers
        - Examples: 5, 6, 9
        - C keyword: int

    2. Float
        - Decimal numbers
        - Examples: 5.5, 8.8, 2.25
        - C keyword: float

    3. Character
        - Single character
        - Examples: 'A', '9', '0', 'b'
        - C keyword: char

    4. Boolean
        - True or false value
        - Usually represented as 1 or 0
        - C keyword: bool

        Note:
        To use bool in C, we need:
            #include <stdbool.h>

    5. Double
        - More precise decimal number
        - Example: 5.555555555555
        - C keyword: double

    Variable:

        A variable is a named location in memory
        where we can store data.

    Examples of variable types:
        int variable;
        float variable;
        char variable;
        double variable;
*/

int main()
{
    /*
        Create a variable to store the number 5.

        Type  : int
        Name  : farhan
        Value : 5
    */
    int farhan = 5;

    /*
        Create a variable of type float.

        A float variable can store decimal numbers.
    */
    float x;

    /*
        Create a variable of type double.

        A double variable can store more precise decimal numbers.
    */
    double y;

    /*
        Take input from the user and store the values
        in the variables farhan, x, and y.

        Placeholder for int    : %d or %i
        Placeholder for float  : %f
        Placeholder for double : %lf
    */

    printf("Enter an integer value for farhan: ");
    scanf("%i", &farhan);

    printf("Enter a float value for x: ");
    scanf("%f", &x);

    printf("Enter a double value for y: ");
    scanf("%lf", &y);

    /*
        Using placeholders for printing variables.

        In printf:

        int    -> %d or %i
        float  -> %f
        double -> %lf or %f
    */

    printf("The value of farhan is %i\n", farhan);
    printf("The value of x is %f\n", x);
    printf("The value of y is %lf\n", y);

    /*
        We can also create another variable
        and print it using printf.
    */

    float abc = 9.9999;
    int number = 20;

    printf("The value of abc is %f\n", abc);
    printf("The value of number is %i\n", number);

    /*
        We can print text and variables together.
    */

    printf("Hello %f World %i\n", abc, number);

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter an integer value for farhan: <kbd>5</kbd>&#10;Enter a float value for x: <kbd>2.5</kbd>&#10;Enter a double value for y: <kbd>3.123456789</kbd>&#10;The value of farhan is 5&#10;The value of x is 2.500000&#10;The value of y is 3.123457&#10;The value of abc is 9.999900&#10;The value of number is 20&#10;Hello 9.999900 World 20</pre></figure>

Two things to notice: the int is called `farhan` (any valid name works), and the double was typed with 9 decimals but `%lf` prints 6 by default, so it is rounded to 3.123457.

### Sample 3: Area of a circle

A complete solution showing the question, the steps, the flowchart and the code.

<figure class="figure"><img src="/images/pl1-c/lecture2_notes-0c2009bc75038399321c4786795817d9e69c30c3.png" alt="Flowchart for Sample 2." loading="lazy"><figcaption>Flowchart for Sample 2.</figcaption></figure>

<p class="code-title">sample2_scanf_printf.c</p>

```c
#include <stdio.h>

/*
    Exercise: Calculate Area of a Circle

    Problem:
    Write a program to calculate the area of a circle.

    Steps:
    1. Take radius as input from the user.
    2. Calculate area using the formula:

            Area = pi * radius * radius

    3. Display the area.

    Formula:
        Area = 3.14 * radius * radius

    Flowchart Logic:

        Start
          |
          v
        Input radius
          |
          v
        area = 3.14 * radius * radius
          |
          v
        Print area
          |
          v
        End
*/

int main()
{
    // Declare a variable to store the radius of the circle
    float radius;

    // Declare a variable to store the calculated area
    float area;

    // Ask the user to enter the radius
    printf("Enter the radius of the circle: ");
    scanf("%f", &radius);

    // Calculate the area of the circle
    area = 3.14 * radius * radius;

    // Display the calculated area
    printf("The value of area is %.2f\n", area);

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter the radius of the circle: <kbd>2</kbd>&#10;The value of area is 12.56</pre></figure>

## Exercises

For every exercise that asks for a program, write the **pseudocode and flowchart first**, then the code.

### Exercise 1
Write a program that prints your **name**, **ID** and **department**. Each item should be printed on a separate line.

<details class="solution"><summary>Solution</summary><div class="solution-body">

Replace the name, ID and department with your own.

<p class="code-title">ex1.c</p>

```c
#include <stdio.h>

/*
    EXERCISE 1

    Write a program that prints your:
        - Name
        - ID
        - Department

    Each item should be printed on a separate line.

*/

int main()
{
    // Print name
    printf("Farhan Bin Faisal\n");

    // Print ID
    printf("123456\n");

    // Print department
    printf("EEE\n");

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Farhan Bin Faisal&#10;123456&#10;EEE</pre></figure>

</div></details>

### Exercise 2
Write a program that:

1. Creates an integer variable and assigns the value 90 to it.

1. Creates a float variable and assigns the value 20.5 to it.

1. Multiplies the two variables and stores it in a third variable.

1. Prints the result of the multiplication.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex2.c</p>

```c
#include <stdio.h>

/*

    EXERCISE 2

    Write a program that:
    1. Creates an integer variable and
                assigns the value 90 to it.
    2. Creates a float variable and assigns
                the value 20.5 to it.
    3. Multiplies the two variables and stores
                it in a third variable.
    4. Prints the result of the multiplication.
*/

int main()
{
    /*
        Create an integer variable named a.
        int is used to store whole numbers.
    */
    int a = 90;

    /*
        Create a float variable named b.
        float is used to store decimal numbers.
    */
    float b = 20.5;

    /*
        Multiply a and b, then store the result in c.

        Since b is a float, the result should also be stored
        in a float variable.
    */
    float c = a * b;

    // Print the values of a and b
    printf("a = %i and b = %.2f\n", a, b);

    // Print the result of multiplication
    printf("The result of multiplication is %.2f\n", c);

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>a = 90 and b = 20.50&#10;The result of multiplication is 1845.00</pre></figure>

`%.2f` is a float placeholder that prints **2 digits after the decimal point** (20.50 instead of 20.500000). Plain `%f` also works; it just prints six digits. Since `b` is a float, the result `c` must also be a float.

</div></details>

### Exercise 3
A circuit has three resistors: **R1 = 20.2**, **R2 = 15.5** and **R3 = 90.6**. R1 and R2 are in series, and this branch is in parallel with R3.

Write a program to store these values in variables. Calculate and print the effective resistance of this circuit.

**Hint:** Series resistance: `Rx + Ry`. Parallel resistance formula: `(Rx * Ry) / (Rx + Ry)`.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex3.c</p>

```c
/*
    EXERCISE 3
    A circuit has three resistors
    - R1 = 20.2
    - R2 = 15.5
    - R3 = 90.6

    R1 and R2 are in series and this branch is
    in parallel with R3

    Write a program to store these values in variables
    Calculate and print the effective resistance
    of this circuit

    Hint: Parallel Resistance Formula: (Rx * Ry)/(Rx + Ry)

*/

#include<stdio.h>
int main(){
    float R1 = 20.2;
    float R2 = 15.5;
    float R3 = 90.6;

    float Rs = R1 + R2;
    float Rp = (Rs * R3) / (Rs + R3);

    printf("Effective resistance is: %f ohm \n", Rp);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Effective resistance is: 25.609024 ohm</pre></figure>

Step by step: R1 and R2 in series give `Rs = 20.2 + 15.5 = 35.7`. Rs in parallel with R3 gives `(35.7 x 90.6) / (35.7 + 90.6) = 3234.42 / 126.3 = 25.609...` ohm. The brackets matter: without them, C would divide before adding.

</div></details>

### Exercise 4
For each value, write its data type (as we use them in this course) and the placeholder you would use to print it: `25`, `3.14`, `'x'`, `'7'`, `0` (meaning false).

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Value** | **Data type** | **Placeholder** |
|---|---|---|
| `25` | int | `%i` |
| `3.14` | float | `%f` |
| `'x'` | char | `%c` |
| `'7'` | char (it is in single quotes) | `%c` |
| `0` (false) | int (we use int for true/false) | `%i` |

</div></details>

### Exercise 5
This program should print a number, a price and a letter. Find and fix all the mistakes.

<p class="code-title">ex5.c</p>

```c
#include <stdio.h>
int main(){
    int 2num = 5;
    float price = 45.5
    char letter = A;
    printf("Number is %i\n", 2num);
    printf("Price is %f\n");
    printf("Letter is %i\n", letter);
    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

Five mistakes: `2num` starts with a number (renamed to `num2`, everywhere it is used); the `price` line is missing its semicolon; `A` needs single quotes; the price printf is missing the variable after the comma; `letter` is a char, so it needs `%c`, not `%i`.

<p class="code-title">ex5.c (fixed)</p>

```c
#include <stdio.h>
int main(){
    int num2 = 5;
    float price = 45.5;
    char letter = 'A';
    printf("Number is %i\n", num2);
    printf("Price is %f\n", price);
    printf("Letter is %c\n", letter);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Number is 5&#10;Price is 45.500000&#10;Letter is A</pre></figure>

</div></details>

### Exercise 6
A rectangle has length 12.5 and width 4. Store both in float variables, calculate the area (length x width) in a third variable, and print it in a descriptive sentence.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex6.c</p>

```c
#include <stdio.h>
int main(){
    float length = 12.5;
    float width = 4;
    float area = length * width;
    printf("The area of the rectangle is %f\n", area);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>The area of the rectangle is 50.000000</pre></figure>

</div></details>

### Exercise 7
Write a program to calculate the **area of a right-angled triangle**. Write the pseudocode, flowchart and code.

**Formula:** `Area = 0.5 * height * base`

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
1. take height as input (I/O)
2. take base as input (I/O)
3. calculate area (area = 0.5 * height * base)
4. print area (I/O)
```

<figure class="figure"><img src="/images/pl1-c/lab2_notes-517ee254b85853b2adc4a39ea3aa2185488edf39.png" alt="Flowchart: area of a right-angled triangle." loading="lazy"><figcaption>Flowchart: area of a right-angled triangle.</figcaption></figure>

<p class="code-title">ex7.c</p>

```c
#include <stdio.h>

int main(){

    float height;
    float base;
    float area;

    printf("Please input the value for height: ");
    scanf("%f", &height);

    printf("Please input the value for base: ");
    scanf("%f", &base);

    area = 0.5 * height * base;

    printf("The value of area is %f cm2 \n", area);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input the value for height: <kbd>4</kbd>&#10;Please input the value for base: <kbd>6</kbd>&#10;The value of area is 12.000000 cm2</pre></figure>

</div></details>

### Exercise 8
Write a program to calculate the **circumference of a circle**. Write the pseudocode, flowchart and code.

**Hint:** circumference = 2 x 3.14 x r

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
1. Take r as input (I/O)
2. Calculate cir (cir = 2 * 3.14 * r)
3. Print cir (I/O)
```

<figure class="figure"><img src="/images/pl1-c/lecture2_notes-0feb59539652b560dba37201e5c23d79529e9ef1.png" alt="Flowchart: circumference of a circle." loading="lazy"><figcaption>Flowchart: circumference of a circle.</figcaption></figure>

<p class="code-title">ex8.c</p>

```c
/*
    Write a program to calculate the
                    circumference of a circle
        Hint: circumference = 2 x 3.14 x r

        Write pseudocode, flowchart, and code

    PSEUDOCODE:
        1. Take r as input (I/O)
        2. Calculate cir (cir = 2 * 3.14 * r)
        3. Print cir (I/O)
*/

#include<stdio.h>

int main(){
    float r;
    printf("Please input a value for radius:");
    scanf("%f", &r);

    float cir = 2 * 3.14 * r;

    printf("Circumference is %f \n", cir);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a value for radius:<kbd>5</kbd>&#10;Circumference is 31.400000</pre></figure>

</div></details>

### Exercise 9
Show your understanding of placeholders by printing the following variables:

```c
int a = 20;
float b = 30.33;
char x = '9';
double g = 20.9;
```

Expected output:

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Expected output</span></figcaption><pre>Hello 20 world 20.9 PL2 30.33 EEE 9</pre></figure>

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex9.c</p>

```c
#include <stdio.h>

/*
    Course: Programming Language 1
    Topic: Placeholders / Format Specifiers in printf

    Exercise 2:
    Show your understanding of placeholders by printing the following variables:

        int a = 20;
        float b = 30.33;
        char x = '9';
        double g = 20.9;

    Expected Output:
        Hello 20 world 20.9 PL2 30.33 EEE 9

    Important Placeholders:

        %d or %i  -> int
        %f        -> float
        %lf       -> double
        %c        -> char
*/

int main()
{
    // Declare and initialize variables
    int a = 20;
    float b = 30.33;
    char x = '9';
    double g = 20.9;

    /*
        Print the variables using proper placeholders.

        a is int      -> %d
        g is double   -> %.1lf
        b is float    -> %.2f
        x is char     -> %c
    */

    printf("Hello %d world %.1lf PL2 %.2f EEE %c\n", a, g, b, x);

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Hello 20 world 20.9 PL2 30.33 EEE 9</pre></figure>

Each placeholder is filled by the variables after the comma, **in order**: `a`, then `g`, then `b`, then `x`. `%.1lf` prints the double with 1 decimal place and `%.2f` prints the float with 2, so the output matches the expected text exactly. Plain `%lf` and `%f` would print 20.900000 and 30.330000.

</div></details>

### Exercise 10
Write a program that takes the **voltage V** and **resistance R** of a circuit as input and prints the **current I**, using Ohm's law: `I = V / R`. Write the pseudocode, flowchart and code.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
1. Take V as input (I/O)
2. Take R as input (I/O)
3. Calculate I (I = V / R)
4. Print I (I/O)
```

<figure class="figure"><img src="/images/pl1-c/lecture2_notes-ec52427d3d3f2b36727592c0a1ac5e43276c94d5.png" alt="Flowchart: current from Ohm&#x27;s law." loading="lazy"><figcaption>Flowchart: current from Ohm&#x27;s law.</figcaption></figure>

<p class="code-title">ex10.c</p>

```c
#include <stdio.h>

int main(){
    float V;
    printf("Please input voltage V: ");
    scanf("%f", &V);

    float R;
    printf("Please input resistance R: ");
    scanf("%f", &R);

    float I = V / R;

    printf("The current is %.2f A\n", I);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input voltage V: <kbd>12</kbd>&#10;Please input resistance R: <kbd>4</kbd>&#10;The current is 3.00 A</pre></figure>

Use float for V, R and I. If they were int, `5 / 2` would give 2 instead of 2.5, because dividing two integers throws away the decimal part.

</div></details>

### Exercise 11
This program should take the radius as input and print the area. Find and fix all the mistakes.

<p class="code-title">ex11.c</p>

```c
#include <stdio.h>
int main(){
    float r;
    printf("Enter radius: ");
    scanf("%f\n", r);
    float area = 3.14 * r * r;
    printf("Area is %d\n", area);
    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

Three mistakes: `\n` inside scanf; missing `&` before `r`; `area` is a float, so it needs `%f`, not `%d`.

<p class="code-title">ex11.c (fixed)</p>

```c
#include <stdio.h>
int main(){
    float r;
    printf("Enter radius: ");
    scanf("%f", &r);
    float area = 3.14 * r * r;
    printf("Area is %f\n", area);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter radius: <kbd>2</kbd>&#10;Area is 12.560000</pre></figure>

</div></details>

### Exercise 12
Using **one** printf and escape sequences, print exactly:

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Expected output</span></figcaption><pre>Name:        Rahim&#10;He said 'Hello'</pre></figure>

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex12.c</p>

```c
#include <stdio.h>
int main(){
    printf("Name:\tRahim\nHe said \'Hello\'\n");
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Name:        Rahim&#10;He said 'Hello'</pre></figure>

</div></details>
