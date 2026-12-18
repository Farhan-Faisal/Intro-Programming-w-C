+++
title = "Logical and Bitwise Operators"
description = "Conditions as values, the logical operators &&, || and !, truth tables, 6-bit binary, and the bitwise operators &, |, ^ and ~."
weight = 6

[extra]
number = 6
+++

## Logical Operators

### A condition is a value: 1 or 0

A condition is not only for `if`. It gives back a value that we can store in a variable. **True is 1 and false is 0.**

<p class="code-title">condition_value.c</p>

```c
#include<stdio.h>
int main(){

    int z = 10;
    z++;

    int x = (z > 10);

    printf("%i \n", x);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>1</pre></figure>

Here `z` starts at 10 and `z++` makes it 11. `11 > 10` is **true**, so `x` gets **1**, and we print 1.

### AND (&&) and OR (||)

Conditions can be joined into **compound conditions**:

- If you join two conditions with **AND** (`&&`), the result is **true only if both** conditions are true.

- If you join two conditions with **OR** (`||`), the result is **false only if both** conditions are false.

<p class="code-title">sample1.c</p>

```c
#include<stdio.h>
int main(){

    int z = 9;
    z++;

    int x = (z > 10) && (z < 20);  // F && T = F (0)

    printf("%i \n", x);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0</pre></figure>

Here `z` starts at 9, and `z++` makes it **10**. `10 > 10` is **false**, and `10 < 20` is **true**. F && T is F, so `x` is **0**.

The truth tables:

| **A** | **B** | **A && B** | **A \|\| B** |
|---|---|---|---|
| T | T | T (1) | T (1) |
| T | F | F (0) | T (1) |
| F | T | F (0) | T (1) |
| F | F | F (0) | F (0) |

<aside class="callout callout-key"><p class="callout-title">Easy way to remember</p><div class="callout-body">

`&&` needs **everyone** to agree. One false makes it false.

`||` needs **just one**. One true makes it true.

</div></aside>

### NOT (!)

The third one is `!`. It just **inverts** the result: true becomes false, and false becomes true.

<p class="code-title">not_demo.c</p>

```c
#include<stdio.h>
int main(){

    int z = 10;

    int x = !(z > 5);       // z > 5 is T, so !T = F (0)
    printf("%i \n", x);

    int y = !(z == 3);      // z == 3 is F, so !F = T (1)
    printf("%i \n", y);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;1</pre></figure>

| **Operator** | **Name** | **Result** |
|---|---|---|
| `!T` | NOT true | F (0) |
| `!F` | NOT false | T (1) |

Notice that `!(z == 3)` means the same thing as `z != 3`.

### The three logical operators

These three operators together are known as the **logical operators**:

| **Operator** | **Name** | **The result is true (1) when** |
|---|---|---|
| `&&` | AND | both sides are true |
| `\|\|` | OR | at least one side is true |
| `!` | NOT | the condition is false (it flips the result) |

<aside class="callout callout-key"><p class="callout-title">Good to know: which is done first?</p><div class="callout-body">

`!` is done first, then `%`, then the relational operators (`>`, `==` and so on), then `&&`, and `||` last.

So `a % 2 == 0 || b > 5` means `(a % 2 == 0) || (b > 5)`. When you put `!` in front of a whole condition, use brackets: `!(a % 2 == 0)`. When in doubt, use brackets.

</div></aside>

## Output Tracing with Logical Operators

An output tracing question that uses all of this:

<p class="code-title">ex3.c</p>

```c
#include<stdio.h>
int main(){
    int a = 7, b = 4, c;

    a++;

    c = a % 3;
    printf("%i \n", c);

    c = a > b && c == 2;
    printf("%i \n", c);

    b--;
    c = !(a % 2 == 0) || b > 5;
    printf("%i \n", c);

    --a;
    c = a + b;
    b++;

    c = c % 4;
    printf("%i \n", c);

    b = (a % 2 == 1) && !(b == 3);
    printf("%i \n", b);

    return 0;
}
```

**How to trace:** keep a table with one column for each variable. Go line by line, and every time a variable changes, write its new value. When you reach a `printf`, write down what is printed. Never skip a line: `b--` and `++a` have no `printf`, but they change the values for later.

| **Line** | **a** | **b** | **c** | **Printed** |
|---|---|---|---|---|
| `int a = 7, b = 4, c;` | 7 | 4 | ? |  |
| `a++;` | 8 | 4 | ? |  |
| `c = a % 3;`  (8 % 3 = 2) | 8 | 4 | 2 | **2** |
| `c = a > b && c == 2;`  (T && T) | 8 | 4 | 1 | **1** |
| `b--;` | 8 | 3 | 1 |  |
| `c = !(a % 2 == 0) \|\| b > 5;`  (!T is F, F \|\| F) | 8 | 3 | 0 | **0** |
| `--a;` | 7 | 3 | 0 |  |
| `c = a + b;` | 7 | 3 | 10 |  |
| `b++;` | 7 | 4 | 10 |  |
| `c = c % 4;`  (10 % 4 = 2) | 7 | 4 | 2 | **2** |
| `b = (a % 2 == 1) && !(b == 3);`  (T && !F) | 7 | 1 | 2 | **1** |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>2&#10;1&#10;0&#10;2&#10;1</pre></figure>

- 2nd print: `c` was 2 from the line before, so `c == 2` is true. The new value is stored in `c` only **after** the right side is worked out.

- 3rd print: `a` is 8, `8 % 2 == 0` is true, and `!` turns it into false.

- 5th print: `b` was changed to 4 by `b++`, so `b == 3` is false and `!` turns it into true. The result (1) is then stored in `b` itself.

## Truth Tables

A truth table lists the result for every combination of inputs. There are four gates: AND, OR, NOT and XOR.

| **A** | **B** | **A AND B** | **A OR B** | **A XOR B** |
|---|---|---|---|---|
| T | T | T | T | F |
| T | F | F | T | T |
| F | T | F | T | T |
| F | F | F | F | F |

| **A** | **NOT A** |
|---|---|
| T | F |
| F | T |

<aside class="callout callout-key"><p class="callout-title">To help you remember</p><div class="callout-body">

**AND** is true only if **both** are true.

**OR** is false only when **both** are false.

**NOT** inverts (flips) the value.

**XOR** is true when the two values **don't match**. If they match, it is false.

</div></aside>

## Binary Numbers

To convert a number like 43 to binary, use this method. **In this course, every binary number will be 6 bits.** Remember these 6 numbers:

| **32** | **16** | **8** | **4** | **2** | **1** |
|---|---|---|---|---|---|

### Decimal to binary: 43

1. In 43, the biggest of these that fits is **32**. The remaining capacity is 43 - 32 = **11**.

1. In 11, the biggest that fits is **8**. Remaining: **3**.

1. In 3, the biggest that fits is **2**. Remaining: **1**.

1. In 1, the biggest that fits is **1**. Remaining: **0**, so we are done.

So 43 is made of 32, 8, 2 and 1. Now go through the six numbers and write 1 if it is present, 0 if not:

|  | **32** | **16** | **8** | **4** | **2** | **1** |
|---|---|---|---|---|---|---|
| Present? | YES | NO | YES | NO | YES | YES |
| **Bit** | **1** | **0** | **1** | **0** | **1** | **1** |

**43 = 101011**

### Decimal to binary: 29

29 = 16 + 8 + 4 + 1 (32 does not fit).

|  | **32** | **16** | **8** | **4** | **2** | **1** |
|---|---|---|---|---|---|---|
| Present? | NO | YES | YES | YES | NO | YES |
| **Bit** | **0** | **1** | **1** | **1** | **0** | **1** |

**29 = 011101**

### Binary to decimal

Going back is easier: add up the numbers that have a 1 under them. For example, `111110` = 32 + 16 + 8 + 4 + 2 = **62**.

## Bitwise Operators

Now look at this line. (`^` is the symbol for XOR.)

```c
int x = 35 ^ 29;
```

35 and 29 are not conditions, or true and false values. We cannot just do AND, OR or XOR between whole numbers. So we do **bitwise** operations: we convert both numbers to binary first, then apply the gate **to every column** separately.

### XOR: 35 ^ 29

<p class="code-title">Column by column</p>

```c
35 = 1 0 0 0 1 1
29 = 0 1 1 1 0 1
================
     1 1 1 1 1 0     (XOR: 1 where the bits are different)
```

The result is `111110` = 32 + 16 + 8 + 4 + 2 = **62**. So `x = 62`.

### AND: 35 & 29

Next: `int x = 35 & 29;`. Same binary numbers, but now do AND in every column:

<p class="code-title">Column by column</p>

```c
35 = 1 0 0 0 1 1
29 = 0 1 1 1 0 1
================
     0 0 0 0 0 1     (AND: 1 only where both bits are 1)
```

Only the last column has a 1 in both numbers. The result is `000001` = **1**. So `x = 1`.

### OR: 35 | 29

<p class="code-title">Column by column</p>

```c
35 = 1 0 0 0 1 1
29 = 0 1 1 1 0 1
================
     1 1 1 1 1 1     (OR: 1 where at least one bit is 1)
```

The result is `111111` = 32 + 16 + 8 + 4 + 2 + 1 = **63**.

<p class="code-title">bitwise.c</p>

```c
#include<stdio.h>
int main(){
    int x = 35 ^ 29;
    printf("%d \n", x);

    x = 35 & 29;
    printf("%d \n", x);

    x = 35 | 29;
    printf("%d \n", x);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>62&#10;1&#10;63</pre></figure>

### Logical vs bitwise

Between **conditions** (true/false values), we use the **logical** operators. Between **numbers**, bit by bit, we use the **bitwise** operators:

| **Gate** | **Logical operator (conditions)** | **Bitwise operator (numbers, bit by bit)** |
|---|---|---|
| AND | `&&` | `&` |
| OR | `\|\|` | `\|` |
| NOT | `!` | `~` |
| XOR | (none in C) | `^` |

<aside class="callout callout-warn"><p class="callout-title">Do not mix up &amp; and &amp;&amp;</p><div class="callout-body">

`4 && 2` is **1**: both numbers are non-zero, so both count as true, and T && T is T.

`4 & 2` is **0**: 4 is `000100` and 2 is `000010`. No column has 1 in both, so the result is `000000`.

</div></aside>

<aside class="callout callout-key"><p class="callout-title">Good to know: ~ (bitwise NOT)</p><div class="callout-body">

`~` flips every bit. But in C an `int` has **32** bits, not 6, so `~` also flips all the leading zeros into 1s, and the answer comes out **negative**.

The rule for any `int`: **~x = -(x + 1)**. So `~35` is **-36**, not 28.

</div></aside>

<p class="code-title">and_vs_andand.c</p>

```c
#include<stdio.h>
int main(){
    int p = 4 && 2;
    printf("%d \n", p);

    int q = 4 & 2;
    printf("%d \n", q);

    int r = ~35;
    printf("%d \n", r);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>1&#10;0&#10;-36</pre></figure>

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. Convert 50 to 6-bit binary.

1. What is `50 & 43`? Show the columns.

1. What are `5 && 2` and `5 & 2`?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. 50 = 32 + 16 + 2, so **110010**.

1. `110010 & 101011 = 100010` = 32 + 2 = **34**.

1. `5 && 2` is **1** (both non-zero, so T && T). `5 & 2` is `000101 & 000010 = 000000` = **0**.

</div></details>

## Output Tracing with Bitwise Operators

Trace the output, with all the rough work.

<p class="code-title">trace.c</p>

```c
#include<stdio.h>
int main(){
    int x = 10;
    int y = 20;

    y += 3;

    x = ++x & y--;

    y ^= 20;

    if (y > 2){
        printf("A \n");
    }
    else if (y < 1){
        printf("B \n");
    }
    else{
        printf("C \n");
    }

    printf("%d \n", x);
    printf("%d \n", y);

    return 0;
}
```

<aside class="callout callout-warn"><p class="callout-title">One line to fix first</p><div class="callout-body">

The line `x = ++x & y--;` changes `x` twice in one statement: once with `++x` and once with `x =`. C does not say which happens first, so this is **undefined behaviour**. gcc warns: "operation on 'x' may be undefined".

In an exam, never write a variable that is changed twice on one line. The rough work below splits it into separate steps, which is what we mean. Writing it as `int z = ++x & y--;` and printing `z` gives the same answers without the problem.

</div></aside>

Step by step. Recall from Operators: `y += 3` means `y = y + 3`, and `y ^= 20` means `y = y ^ 20`.

<p class="code-title">trace.c (with rough work)</p>

```c
#include<stdio.h>
int main(){
    int x = 10;
    int y = 20;

    y = y + 3; // x = 10, y = 23
    ++x;       // x = 11, y = 23

    x = x & y;
    // x = 11 = 0 0 1 0 1 1
    // y = 23 = 0 1 0 1 1 1
    // ====================
    // x = 3  = 0 0 0 0 1 1

    // x = 3, y = 23

    y--;       // x = 3, y = 22

    y = y ^ 20;
    //   20 = 0 1 0 1 0 0
    // y = 22 = 0 1 0 1 1 0
    // ====================
    // y = 2  = 0 0 0 0 1 0

    // x = 3, y = 2

    if (y > 2){
        printf("A \n");
    }
    else if (y < 1){
        printf("B \n");
    }
    else{
        printf("C \n");   // PRINT C
    }

    printf("%d \n", x);    // PRINT 3
    printf("%d \n", y);    // PRINT 2

    return 0;
}
```

| **Step** | **x** | **y** | **Rough work** |
|---|---|---|---|
| `int x = 10; int y = 20;` | 10 | 20 |  |
| `y = y + 3;` | 10 | 23 |  |
| `++x;` | 11 | 23 | pre-increment happens before x is used |
| `x = x & y;` | 3 | 23 | 001011 & 010111 = 000011 = 3 |
| `y--;` | 3 | 22 | post-decrement happens after y is used |
| `y = y ^ 20;` | 3 | 2 | 010110 ^ 010100 = 000010 = 2 |
| `if (y > 2)` / `else if (y < 1)` / `else` | 3 | 2 | 2 > 2 is F, 2 < 1 is F, so the else runs: **C** |

So the final answer is:

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>C&#10;3&#10;2</pre></figure>

## Common Mistakes
| **Mistake** | **Wrong** | **Correct** |
|---|---|---|
| `!` without brackets | `!a % 2 == 0` | `!(a % 2 == 0)` |
| Skipping lines in tracing | ignoring `b--;` because it has no printf | update the value table on every line |
| Using an old value | using b = 3 after `b++` | always use the latest value in your table |
| `&` instead of `&&` in a condition | `if (a > 0 & b > 0)` | `if (a > 0 && b > 0)` |
| Doing bitwise without binary | `35 ^ 29` = 6 (subtracting) | convert to binary, do every column |
| Binary with the wrong number of bits | 29 = 11101 (5 bits) | 29 = 011101 (6 bits) |
| Changing a variable twice on one line | `x = ++x & y;` | `++x;` then `x = x & y;` |

## Summary
| **Concept** | **One-line summary** |
|---|---|
| Condition value | A condition gives 1 (true) or 0 (false), and can be stored in a variable |
| `&&` (AND) | True only if both sides are true |
| `\|\|` (OR) | False only if both sides are false |
| `!` (NOT) | Flips true to false and false to true |
| Logical operators | `&&`, `\|\|` and `!` |
| Output tracing | Keep a table of values. Update it on every line, even lines with no printf |
| AND / OR / NOT / XOR | Both true / at least one true / flip / different |
| 6-bit binary | Place values 32 16 8 4 2 1; take the biggest that fits, repeat |
| Bitwise operators | `&`, `\|`, `^`, `~` between numbers, column by column |
| `~x` | In C, always -(x + 1) |

## Exercises

For tracing and bitwise questions, show **all rough work**: keep a value table and write out the binary columns.

### Exercise 1
Without running it, write what each `printf` prints:

<p class="code-title">ex1.c</p>

```c
#include<stdio.h>
int main(){
    int p = 6, q = 3, r;

    r = p > q && q > 5;
    printf("%i \n", r);

    r = p > q || q > 5;
    printf("%i \n", r);

    r = !(p == q);
    printf("%i \n", r);

    r = !(p % q == 0);
    printf("%i \n", r);

    r = (p % 4 == 2) && !(q % 2 == 0);
    printf("%i \n", r);

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Line** | **Working** | **Prints** |
|---|---|---|
| `p > q && q > 5` | 6 > 3 is T, 3 > 5 is F. T && F | **0** |
| `p > q \|\| q > 5` | T \|\| F | **1** |
| `!(p == q)` | 6 == 3 is F, !F | **1** |
| `!(p % q == 0)` | 6 % 3 = 0, so 0 == 0 is T, !T | **0** |
| `(p % 4 == 2) && !(q % 2 == 0)` | 6 % 4 = 2, so T. 3 % 2 = 1, 1 == 0 is F, !F is T. T && T | **1** |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;1&#10;1&#10;0&#10;1</pre></figure>

</div></details>

### Exercise 2
Output tracing. Without running it, write what each `printf` prints. Keep a value table for x, y and z.

<p class="code-title">ex2.c</p>

```c
#include<stdio.h>
int main(){
    int x = 5, y = 12, z;

    x--;
    z = y % x;
    printf("%i \n", z);

    z = !z && y > x;
    printf("%i \n", z);

    y++;
    z = y % 2 == 0 || x > 5;
    printf("%i \n", z);

    ++x;
    z = x + y;
    x = z % 7;
    printf("%i \n", x);

    y = (x % 2 == 0) && !(y < 10);
    printf("%i \n", y);

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Line** | **x** | **y** | **z** | **Printed** |
|---|---|---|---|---|
| `int x = 5, y = 12, z;` | 5 | 12 | ? |  |
| `x--;` | 4 | 12 | ? |  |
| `z = y % x;`  (12 % 4 = 0) | 4 | 12 | 0 | **0** |
| `z = !z && y > x;`  (!0 is T, 12 > 4 is T) | 4 | 12 | 1 | **1** |
| `y++;` | 4 | 13 | 1 |  |
| `z = y % 2 == 0 \|\| x > 5;`  (F \|\| F) | 4 | 13 | 0 | **0** |
| `++x;` | 5 | 13 | 0 |  |
| `z = x + y;` | 5 | 13 | 18 |  |
| `x = z % 7;`  (18 % 7 = 4) | 4 | 13 | 18 | **4** |
| `y = (x % 2 == 0) && !(y < 10);`  (T && !F) | 4 | 1 | 18 | **1** |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;1&#10;0&#10;4&#10;1</pre></figure>

Watch the 2nd print: `!z` with z = 0 is **1**, because 0 means false and `!` flips it to true.

</div></details>

### Exercise 3
Convert to 6-bit binary: **13**, **37**, **50**, **63**. Convert to decimal: **101010**, **010111**.

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Number** | **Made of** | **6-bit binary** |
|---|---|---|
| 13 | 8 + 4 + 1 | 001101 |
| 37 | 32 + 4 + 1 | 100101 |
| 50 | 32 + 16 + 2 | 110010 |
| 63 | 32 + 16 + 8 + 4 + 2 + 1 | 111111 |

| **Binary** | **Add up** | **Decimal** |
|---|---|---|
| 101010 | 32 + 8 + 2 | 42 |
| 010111 | 16 + 4 + 2 + 1 | 23 |

</div></details>

### Exercise 4
Find `45 & 27`, `45 | 27` and `45 ^ 27`. Show the columns.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Rough work</p>

```c
45 = 1 0 1 1 0 1
27 = 0 1 1 0 1 1
================
&    0 0 1 0 0 1   = 8 + 1           = 9
|    1 1 1 1 1 1   = 63
^    1 1 0 1 1 0   = 32 + 16 + 4 + 2 = 54
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>9&#10;63&#10;54</pre></figure>

</div></details>

### Exercise 5
What are the values of `6 && 1`, `6 & 1`, `6 || 0` and `6 | 1`?

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Expression** | **Working** | **Value** |
|---|---|---|
| `6 && 1` | both non-zero: T && T | **1** |
| `6 & 1` | 000110 & 000001 = 000000 | **0** |
| `6 \|\| 0` | T \|\| F | **1** |
| `6 \| 1` | 000110 \| 000001 = 000111 | **7** |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>1&#10;0&#10;1&#10;7</pre></figure>

</div></details>

### Exercise 6
Trace the output. Show all rough work, including the binary columns.

<p class="code-title">ex6.c</p>

```c
#include<stdio.h>
int main(){
    int a = 12, b = 25, c;

    a -= 2;

    c = a | 5;

    b ^= c;

    c = b-- & a;

    if (c == 2 && b > 21){
        printf("P \n");
    }
    else if (c == 2){
        printf("Q \n");
    }
    else{
        printf("R \n");
    }

    printf("%d \n", a);
    printf("%d \n", b);
    printf("%d \n", c);

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Step** | **a** | **b** | **c** | **Rough work** |
|---|---|---|---|---|
| `int a = 12, b = 25, c;` | 12 | 25 | ? |  |
| `a -= 2;` | 10 | 25 | ? | a = a - 2 |
| `c = a \| 5;` | 10 | 25 | 15 | 001010 \| 000101 = 001111 = 15 |
| `b ^= c;` | 10 | 22 | 15 | 011001 ^ 001111 = 010110 = 22 |
| `c = b-- & a;` | 10 | 21 | 2 | uses b = 22 first: 010110 & 001010 = 000010 = 2, then b becomes 21 |
| `if (c == 2 && b > 21)` |  |  |  | T && F is F, so check the else if |
| `else if (c == 2)` |  |  |  | T, so print **Q** |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Q&#10;10&#10;21&#10;2</pre></figure>

The trap is `b--`: the `&` uses the old value 22, and `b` becomes 21 only afterwards. So `b > 21` is false and P is not printed.

</div></details>
