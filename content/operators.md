+++
title = "Operators"
description = "Arithmetic, assignment, increment and decrement, relational and ternary operators, and operator precedence."
weight = 3

[extra]
number = 3
+++

## Using a Variable's Previous Value

This topic is about **operators**. Start with this piece of code:

<p class="code-title">update_add.c</p>

```c
#include <stdio.h>
int main(){
    int x = 10;
    x = x + 4;
    printf("%d \n", x);
    return 0;
}
```

It prints **14**. C takes the current value of `x` (10), adds 4, and stores the result back in `x`.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>14</pre></figure>

So we can use the **previous value** of a variable, do some math on it, and store the updated value. The same works with multiplication:

```c
int x = 10;
x = x * 4;
printf("%d \n", x);
```

Now `x` is **40**.

<aside class="callout callout-key"><p class="callout-title">= means store, not equals</p><div class="callout-body">

`x = x + 4` is not a math equation (in math it would be impossible). In C, `=` means: **work out the right side first, then store the result in the variable on the left.**

</div></aside>

## Arithmetic Operators

The operators `+ - * /` you already know. These are **arithmetic operators**.

### Order of operations

```c
int x = 10;
int y = 2 + x * 4;
printf("%d \n", y);
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>42</pre></figure>

The answer is **42**, not 48, because `*` **and** `/` **are done before** `+` **and** `-`, just like in math. So C works out `10 * 4 = 40` first, then `2 + 40 = 42`. If you want the addition first, use brackets: `(2 + x) * 4` gives 48.

### The remainder operator: %

Now look at this:

```c
int x = 10 % 4;
printf("%d \n", x);
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>2</pre></figure>

`%` is the **remainder** (modulus) operator. It gives the **remainder of a division**. 10 divided by 4 is 2 with a remainder of 2, so `x` becomes **2**. (Inside printf's quotes, `%` starts a placeholder; outside the quotes, it is the remainder operator.)

<aside class="callout callout-warn"><p class="callout-title">Dividing two integers</p><div class="callout-body">

When **both** numbers are ints, `/` gives only the **whole part** and drops the decimal. `%` gives what is left over.

`10 / 4` gives **2** (not 2.5), and `10 % 4` gives **2**. If you need the decimal, use a float: `10.0 / 4` gives 2.5.

</div></aside>

| **Operator** | **Meaning** | **Example (x = 10)** | **Result** |
|---|---|---|---|
| `+` | Addition | `x + 4` | 14 |
| `-` | Subtraction | `x - 4` | 6 |
| `*` | Multiplication | `x * 4` | 40 |
| `/` | Division | `x / 4` | 2 (ints: whole part only) |
| `%` | Remainder | `x % 4` | 2 |

`*`, `/` and `%` are done first, then `+` and `-`.

## Assignment Operators

The line `x = x + 4` can be written as `x += 4`. Similarly, `x = x * 4` becomes `x *= 4`, and so on.

So when we update a variable's value using math on its previous value, we can use these **shorthand notations**. They do the math **and** assign the new value to the variable in one step.

| **Operator** | **Shorthand** | **Same as** | **Result (x = 10)** |
|---|---|---|---|
| `=` | `x = 4;` | store 4 in x | 4 |
| `+=` | `x += 4;` | `x = x + 4;` | 14 |
| `-=` | `x -= 4;` | `x = x - 4;` | 6 |
| `*=` | `x *= 4;` | `x = x * 4;` | 40 |
| `/=` | `x /= 4;` | `x = x / 4;` | 2 |
| `%=` | `x %= 4;` | `x = x % 4;` | 2 |

## Increment and Decrement Operators

The line `x = x + 1` can be written in shorthand as `x += 1`. But updating by 1 is very common, so C makes it even shorter:

```c
x++;     // post increment
++x;     // pre increment
```

`++` is the **increment** operator. Both lines add 1 to `x`. `x++` is **post increment** and `++x` is **pre increment**.

Similarly, `--` is the **decrement** operator, shorthand for `x = x - 1`. `x--` is **post decrement** and `--x` is **pre decrement**.

| **Operator** | **Name** | **Effect** |
|---|---|---|
| `x++` | Post increment | x = x + 1 |
| `++x` | Pre increment | x = x + 1 |
| `x--` | Post decrement | x = x - 1 |
| `--x` | Pre decrement | x = x - 1 |

When `++` or `--` is **on its own line**, pre and post do exactly the same thing. Now try Exercise 1 (an output tracing question) before reading on.

### Pre and post on their own lines

<p class="code-title">trace_a.c</p>

```c
#include <stdio.h>
int main(){
    int x = 50;
    int y = 10;

    ++x;
    x = 2 + x * y + 10;
    y--;

    printf("%d \n", x);
    printf("%d \n", y);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>522&#10;9</pre></figure>

Trace it line by line: `++x` makes x = 51. Then `x = 2 + x * y + 10` is `2 + (51 * 10) + 10 = 522`. Then `y--` makes y = 9.

### Pre and post inside a calculation

Now the `++` and `--` are inside a calculation:

<p class="code-title">trace_b.c</p>

```c
#include <stdio.h>
int main(){
    int x = 40;
    int y = 10;

    int z = 2 + x++ * y-- + 10;

    printf("%d \n", x);
    printf("%d \n", y);
    printf("%d \n", z);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>41&#10;9&#10;412</pre></figure>

This is tricky, especially because of the `z` line. **This is where the difference between pre and post becomes important.** If you see `++` or `--` inside any calculation line, you need to do some preprocessing before solving it:

<aside class="callout callout-key"><p class="callout-title">The pre/post rule</p><div class="callout-body">

1. For any **pre** operator (`++x`, `--x`), copy that operator and its variable to **the line before**.

1. For any **post** operator (`x++`, `x--`), copy that operator and its variable to **the line after**.

1. Then **cut out** the pre and post operators from the calculation line, and solve it normally.

</div></aside>

<figure class="figure"><img src="/images/pl1-c/lab2_notes-052356e2dfadf3d80e35450903ee194cf0022a42.png" alt="Applying the rule to z = 2 + ++x * y-- + 10;" loading="lazy"><figcaption>Applying the rule to z = 2 + ++x * y-- + 10;</figcaption></figure>

For the line in the figure above, with x = 40 and y = 10: `++x` makes x = 41 first, then z = 2 + (41 * 10) + 10 = **422**, then `y--` makes y = 9.

In our code, `x++` and `y--` are **both post**, so both move to the line after:

<p class="code-title">trace_b.c (after the rule)</p>

```c
#include <stdio.h>
int main(){
    int x = 40;
    int y = 10;

    // int z = 2 + x++ * y-- + 10;
    int z = 2 + x * y + 10;  // z = 2 + (40 * 10) + 10
    x++;                     // x = 41
    y--;                     // y = 9

    printf("%d \n", x);
    printf("%d \n", y);
    printf("%d \n", z);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>41&#10;9&#10;412</pre></figure>

Since both are post operators, the calculation uses the **old** values (40 and 10), and x and y change only **after** z is worked out.

<aside class="callout callout-key"><p class="callout-title">Note</p><div class="callout-body">

The rule works as long as each variable with `++` or `--` appears **only once** in the line. Never write something like `x++ + x` in real code: C does not define what it means, and different compilers give different answers.

</div></aside>

So the operators we have covered so far:

<p class="code-title">Summary so far</p>

```c
Operator Types
- Arithmetic Operators: +, -, *, /, %
- Assignment Operators: =, +=, -=, *=, /=, %=
- Increment/Decrement Operators: ++, --
    post increment: x++, post decrement: x--
    pre increment: ++x, pre decrement: --x
```

## The Ternary Operator and Relational Operators

Now the last few operators. Look at this code:

<p class="code-title">ternary1.c</p>

```c
#include <stdio.h>
int main(){
    int x = 9;

    x = 9 % 5;

    int y = (x > 9) ? 20 : 40;

    printf("%d \n", y);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>40</pre></figure>

When you see the `?` and `:` signs, follow this procedure:

1. Look at the thing **before the** `?`: `(x > 9)`. This is what we call a **condition**.

1. Work out whether the condition holds. Here `x = 9 % 5`, so x is **4**. 4 is not greater than 9, so the condition is **false**.

1. If the condition is **false**, `y` gets the value **after the colon** `:`, in this case **40**.

1. If the condition is **true**, `y` gets the value **after the** `?`, in this case 20.

<figure class="figure"><img src="/images/pl1-c/lab2_notes-3a61dbfe97f9d2cb32da3fd3f5c31e3849aaa58e.png" alt="How the ternary operator chooses a value." loading="lazy"><figcaption>How the ternary operator chooses a value.</figcaption></figure>

Now with `x <= 9` as the condition:

```c
int x = 9;
x = 9 % 5;
int y = (x <= 9) ? 20 : 40;
printf("%d \n", y);
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>20</pre></figure>

Now **y = 20**, because x = 4 and `x <= 9` holds: the condition is **true**.

### Relational operators

The operators we use to make conditions are called **relational operators**:

| **Operator** | **Checks** | **Example (x = 4)** | **Result** |
|---|---|---|---|
| `>` | greater than | `x > 9` | false |
| `>=` | greater than or equal to | `x >= 4` | true |
| `<` | less than | `x < 9` | true |
| `<=` | less than or equal to | `x <= 9` | true |
| `==` | equal to | `x == 4` | true |
| `!=` | not equal to | `x != 4` | false |

<aside class="callout callout-warn"><p class="callout-title">== is not =</p><div class="callout-body">

To **check** if two things are equal, use `==` (two equals signs). A single `=` **stores** a value. `x == 4` asks a question; `x = 4` changes x.

</div></aside>

In C, a condition is just a number: **true is 1** and **false is 0**. This is why we use int for true/false values in this course. `printf("%d", 5 > 3);` prints 1.

### The ternary operator

Based on the condition, `?` and `:` choose which value to put into the variable on the left-hand side. Together, `? :` is the **ternary operator**. Remember, `? :` **is one operator, not two**. It is called ternary because it has three parts: the condition, the value if true, and the value if false.

<p class="code-title">General form</p>

```c
variable = (condition) ? value_if_true : value_if_false;
```

## Operator Precedence

When a line has several operators, C does them in this order, from first to last. Operators on the same row are done left to right.

| **Order** | **Operators** | **Notes** |
|---|---|---|
| 1 (first) | `( )` | Brackets always go first |
| 2 | `++` `--` | Use the pre/post rule from above |
| 3 | `*` `/` `%` |  |
| 4 | `+` `-` |  |
| 5 | `<` `<=` `>` `>=` | Relational |
| 6 | `==` `!=` | Relational |
| 7 | `? :` | Ternary |
| 8 (last) | `=` `+=` `-=` `*=` `/=` `%=` | Assignment happens last |

<aside class="callout callout-key"><p class="callout-title">Rule of thumb</p><div class="callout-body">

`*` `/` `%` before `+` `-`. When you are unsure, **add brackets**. They cost nothing and make the code easier to read.

</div></aside>

## Summary

<p class="code-title">All operators in this topic</p>

```c
Operator Types
- Arithmetic Operators: +, -, *, /, %
- Assignment Operators: =, +=, -=, *=, /=, %=
- Increment/Decrement Operators: ++, --
    post increment: x++, post decrement: x--
    pre increment: ++x, pre decrement: --x
- Relational Operators: >, <, >=, <=, ==, !=
- Ternary Operator: ? :
```

## Common Mistakes

| **Mistake** | **Wrong** | **Correct** |
|---|---|---|
| Forgetting * before + (precedence) | expecting `2 + 10 * 4` to be 48 | it is 42; write `(2 + 10) * 4` for 48 |
| Expecting a decimal from int division | `int r = 10 / 4;` expecting 2.5 | it is 2; use `10.0 / 4` with a float |
| Using = to compare | `(x = 4) ? 1 : 0` | `(x == 4) ? 1 : 0` |
| Mixing up the ternary values | thinking the value after `:` is for true | after `?` = true, after `:` = false |
| Pre/post in a calculation | using the new value for `x++` | apply the pre/post rule first |
| Reversed shorthand | `x =+ 4;` (stores +4) | `x += 4;` |

## Exercises

For the tracing exercises, copy the code, write the value of each variable after every line as a comment, and finally write what will be printed.

### Exercise 1
Trace this code and write what it prints.

<p class="code-title">ex1.c</p>

```c
#include <stdio.h>
int main(){
    int u;
    u = 50;

    int x = 50;
    int y = 10;

    x = x + 10;

    x++;
    ++x;
    x *= 2;
    --x;

    y /= 2;
    x = x + y;

    printf("%d \n", x);

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex1.c (with rough work)</p>

```c
#include <stdio.h>

int main(){
    int u;              // u declared
    u = 50;             // u = 50

    int x = 50;         // x = 50
    int y = 10;         // y = 10

    x = x + 10;         // x = 50 + 10 = 60

    x++;                // x = 61
    ++x;                // x = 62
    x *= 2;             // x = 62 * 2 = 124
    --x;                // x = 123

    y /= 2;             // y = 10 / 2 = 5
    x = x + y;          // x = 123 + 5 = 128

    printf("%d \n", x); // prints 128

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>128</pre></figure>

</div></details>

### Exercise 2
Trace this code and write what it prints.

<p class="code-title">ex2.c</p>

```c
#include<stdio.h>

int main(){
    int x = 10;
    x = x % 3;
    x += 2;

    int y = 50;

    int z = 10 + y++ * --x + 5;

    int m = (z > 50) ? 33 : 44;

    printf("%d \n", x);
    printf("%d \n", y);
    printf("%d \n", z);
    printf("%d \n", m);

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

Apply the pre/post rule to the `z` line first: `--x` is pre, so it moves before; `y++` is post, so it moves after.

<p class="code-title">ex2.c (with rough work)</p>

```c
#include<stdio.h>

int main(){
    int x = 10;                  // x = 10
    x = x % 3;                   // 10 % 3 = 1, so x = 1
    x += 2;                      // x = 1 + 2 = 3

    int y = 50;                  // y = 50

    // int z = 10 + y++ * --x + 5;
    --x;                         // pre: moved before, x = 2
    int z = 10 + y * x + 5;      // z = 10 + (50 * 2) + 5 = 115
    y++;                         // post: moved after, y = 51

    int m = (z > 50) ? 33 : 44;  // 115 > 50 is true, so m = 33

    printf("%d \n", x);          // 2
    printf("%d \n", y);          // 51
    printf("%d \n", z);          // 115
    printf("%d \n", m);          // 33

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>2&#10;51&#10;115&#10;33</pre></figure>

</div></details>

### Exercise 3
Trace this code and write what it prints.

<p class="code-title">ex3.c</p>

```c
#include <stdio.h>

int main(){
    int a = 17;
    int b = a / 5;
    int c = a % 5;
    b *= c;
    c = b-- + ++a;
    int d = (c != 24) ? c : b;

    printf("%d \n", a);
    printf("%d \n", b);
    printf("%d \n", c);
    printf("%d \n", d);

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex3.c (with rough work)</p>

```c
#include <stdio.h>

int main(){
    int a = 17;                  // a = 17
    int b = a / 5;               // 17 / 5 = 3 (int division), b = 3
    int c = a % 5;               // 17 % 5 = 2, c = 2
    b *= c;                      // b = 3 * 2 = 6

    // c = b-- + ++a;
    ++a;                         // pre: moved before, a = 18
    c = b + a;                   // c = 6 + 18 = 24
    b--;                         // post: moved after, b = 5

    int d = (c != 24) ? c : b;   // 24 != 24 is false, so d = b = 5

    printf("%d \n", a);          // 18
    printf("%d \n", b);          // 5
    printf("%d \n", c);          // 24
    printf("%d \n", d);          // 5

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>18&#10;5&#10;24&#10;5</pre></figure>

</div></details>

### Exercise 4
Write a program that takes a time in **seconds** as input and prints it as **minutes and seconds**. For example, 135 seconds is 2 minutes and 15 seconds. **Hint:** use `/` and `%` with ints.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
1. take total seconds as input (I/O)
2. calculate minutes (minutes = total / 60)
3. calculate seconds (seconds = total % 60)
4. print minutes and seconds (I/O)
```

<p class="code-title">ex4.c</p>

```c
#include <stdio.h>

int main(){
    int total;
    printf("Please input the time in seconds: ");
    scanf("%d", &total);

    int minutes = total / 60;
    int seconds = total % 60;

    printf("%d seconds is %d minutes and %d seconds\n", total, minutes, seconds);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input the time in seconds: <kbd>135</kbd>&#10;135 seconds is 2 minutes and 15 seconds</pre></figure>

`135 / 60` is 2 (int division drops the .25), and `135 % 60` is 15 (what is left over).

</div></details>

### Exercise 5
Write a program that takes an integer as input and stores **1** in a variable `isEven` if the number is even, or **0** if it is odd. Print `isEven`. **Hint:** a number is even when its remainder after dividing by 2 is 0. Use `%`, `==` and the ternary operator.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex5.c</p>

```c
#include <stdio.h>

int main(){
    int n;
    printf("Please input an integer: ");
    scanf("%d", &n);

    int isEven = (n % 2 == 0) ? 1 : 0;

    printf("isEven = %d\n", isEven);
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input an integer: <kbd>7</kbd>&#10;isEven = 0</pre></figure>

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input an integer: <kbd>10</kbd>&#10;isEven = 1</pre></figure>

`7 % 2` is 1, so the condition `7 % 2 == 0` is false and isEven gets 0. `10 % 2` is 0, so the condition is true and isEven gets 1.

</div></details>
