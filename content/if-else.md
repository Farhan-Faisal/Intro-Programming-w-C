+++
title = "Decisions with if and else"
description = "From the ternary operator to if else, diamonds in flowcharts, even and odd, nested if else, and combining conditions with && and ||."
weight = 4

[extra]
number = 4
+++

## Starting from the Ternary Operator

In Operators we used the ternary operator like this:

<p class="code-title">review1.c</p>

```c
#include<stdio.h>
int main(){

    int x = 30;

    int y = (x > 20) ? 40 : 80;

    printf("%i \n", y);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>40</pre></figure>

`?` and `:` together are the **ternary operator**. The thing before the `?` is the **condition**. Here `x` is 30, so `x > 20` is **true**.

So `y` gets **40**, and 40 is printed. When the condition is true, we take the value **after the** `?` and put it into our variable. When it is false, we take the value **after the** `:`.

| **Part** | **In our example** | **Meaning** |
|---|---|---|
| Condition (before `?`) | `x > 20` | Checked first. It is either true or false. |
| Value after `?` | `40` | Stored in `y` when the condition is **true** |
| Value after `:` | `80` | Stored in `y` when the condition is **false** |

One more example:

<p class="code-title">review2.c</p>

```c
#include<stdio.h>
int main(){
    int x = 5;

    int y = (x > 10) ? 100 : 200;

    printf("%i \n", y);

    return 0;
}
```

We can describe this program in English as: **if x > 10, the program prints 100, otherwise it prints 200**. `x` is 5, so `x > 10` is false and `y` gets 200.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>200</pre></figure>

### Example: ternary with input

<p class="code-title">Question</p>

```c
Write a program that takes an integer as input from the user.

If the number is greater than 20, print 40
Otherwise print 80
```

<p class="code-title">q1_ternary.c</p>

```c
#include<stdio.h>
int main(){

    int x;
    printf("Please input a value for x: ");
    scanf("%i", &x);

    int y = (x > 20) ? 40 : 80;

    printf("%i \n", y);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a value for x: <kbd>25</kbd>&#10;40&#10;&#10;Please input a value for x: <kbd>20</kbd>&#10;80</pre></figure>

Look at the second run. **20 is not greater than 20**, so the condition is false and the program prints 80. When you test a program, always try the edge value too.

### Two numbers as input

<p class="code-title">Question</p>

```c
Write a program to take two numbers as input from the user.
If the first number is bigger than the second, print 1
Otherwise, print 0
```

We can take two values with one `scanf`. Put two placeholders in the quotes and two variables after the comma, each with its `&`:

```c
scanf("%i %i", &x, &y);
```

The user types both numbers on the same line with a space between them (pressing Enter between them also works). The first number goes into `x`, the second into `y`.

<p class="code-title">compare_ternary.c</p>

```c
#include<stdio.h>
int main(){

    int x, y;
    printf("Please input two numbers: ");
    scanf("%i %i", &x, &y);

    int z = (x > y) ? 1 : 0;

    printf("%i \n", z);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input two numbers: <kbd>8 3</kbd>&#10;1&#10;&#10;Please input two numbers: <kbd>2 9</kbd>&#10;0</pre></figure>

## From Ternary to if else

Look at this line again: `int z = (x > y) ? 1 : 0;`. Nothing is printed on this line. We use it only to **store a value in our variable conditionally**, and then we print the variable on the next line.

This is **restrictive**. The ternary operator picks one of two values for a variable. We cannot use it to print anything we want, or to **do several things** when a condition is true. So from now on, we will do these types of problems with `if else`. The same problem with `if else` looks like this:

<p class="code-title">compare_ifelse.c</p>

```c
#include<stdio.h>
int main(){

    int x, y;
    printf("Please input two numbers: ");
    scanf("%i %i", &x, &y);

    if(x > y){
        printf("1 \n");
    }
    else{
        printf("0 \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input two numbers: <kbd>8 3</kbd>&#10;1&#10;&#10;Please input two numbers: <kbd>5 5</kbd>&#10;0</pre></figure>

In the second run the numbers are equal. `5 > 5` is false, so the `else` body runs and 0 is printed.

### How to write if else

<p class="code-title">The shape of if else</p>

```c
if (condition){
    // what we want to do when the condition is TRUE
}
else{
    // what we want to do when the condition is FALSE
}
```

- After `if`, we write the **condition** inside round brackets.

- We write **both** the `if` block and the `else` block, each with its own curly braces `{ }`.

- If the condition is true, what we want to do goes in the **body of if**. If the condition is false, what we want to do goes in the **body of else**.

- `else` has **no condition** of its own. It simply means "otherwise".

- There is **no semicolon** after `if (...)` or after `else`. The statements inside the bodies still end with `;` as usual.

### How the computer runs it

When the computer reaches the `if`, it checks the condition. If the condition is **true**, it executes the body of `if` and **ignores** the `else`. If the condition is **false**, it skips the body of `if` and executes the body of `else`. Exactly **one** of the two bodies runs, never both. After that, the program continues with whatever comes after the `else` block.

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-2081d5f3761e8ae98b0b0c8737342c488b3afbbf.png" alt="Exactly one of the two bodies runs, then the program continues." loading="lazy"><figcaption>Exactly one of the two bodies runs, then the program continues.</figcaption></figure>

### Conditions you can write

A condition is usually a comparison using the **relational operators** from the Operators topic. A comparison is either true (1) or false (0).

| **Operator** | **Meaning** | **Example** | **True when** |
|---|---|---|---|
| `>` | greater than | `x > y` | x is bigger than y |
| `<` | less than | `x < y` | x is smaller than y |
| `>=` | greater than or equal to | `marks >= 40` | marks is 40 or more |
| `<=` | less than or equal to | `age <= 19` | age is 19 or less |
| `==` | equal to | `x == y` | x and y are the same |
| `!=` | not equal to | `x != y` | x and y are different |

<aside class="callout callout-warn"><p class="callout-title">Remember: = and == are different</p><div class="callout-body">

`=` **stores** a value: `x = 5;` puts 5 into x.

`==` **checks** if two values are equal: `if (x == 5)` asks "is x equal to 5?"

Inside a condition you almost always want `==`.

</div></aside>

<aside class="callout callout-key"><p class="callout-title">Key idea</p><div class="callout-body">

**From now on, use if else for conditionals, not ternary.**

</div></aside>

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. `int x = 7;` then `if (x > 7){ printf("A"); } else{ printf("B"); }`. What is printed?

1. For the ternary with input example (print 40 if greater than 20, otherwise 80), which input prints 80: 20 or 21?

1. Why can't the ternary operator handle "print Hello, otherwise print World" the way `if else` can?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. **B**. `7 > 7` is false, so the else body runs.

1. **20**. `20 > 20` is false, so 80 is printed. With 21 the condition is true and 40 is printed.

1. The ternary operator only chooses **one value to store** in a variable. To print a word, or to do several things when a condition is true, we need bodies with statements in them, which is what `if else` gives us.

</div></details>

## Flowcharts and Pseudocode for Decisions

### The diamond

Here is the flowchart for the two-number question. The first thing we do is take input from the user. We do that with a **parallelogram** (slanted rectangle).

Then we have to check a condition. **Whenever you arrive at a condition checking step, draw a diamond.** Remember, from a diamond **two arms always come out**: one for True and one for False. Label each arm. The two paths join again before End.

| **Shape** | **Used for** | **Example** |
|---|---|---|
| Oval | Start and End | Start |
| Parallelogram (slanted rectangle) | Input / output (I/O) | Input x, y   /   Print 1 |
| Rectangle | Calculation | z = x % 2 |
| **Diamond** | **Checking a condition** (two arms: True and False) | x > y |
| Arrow | Order of the steps |  |

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-b44988e5b6b64b9df8c4a3c6540eb27412f36f4c.png" alt="Flowchart: print 1 if the first number is bigger, otherwise print 0." loading="lazy"><figcaption>Flowchart: print 1 if the first number is bigger, otherwise print 0.</figcaption></figure>

### Pseudocode with conditions

Here is the pseudocode for this question. **From now on, pseudocode steps do not need numbers.** Write a conditional block like this:

<p class="code-title">Pseudocode</p>

```txt
Take x, y as input
if x > y
    print "1"
otherwise
    print "0"
```

- The steps that happen when the condition is true are **indented** under `if`.

- The steps that happen when it is false are **indented** under `otherwise`.

- The indentation shows which steps belong to which branch, the same way the curly braces do in C.

### From pseudocode and flowchart to code

| **Pseudocode** | **Flowchart** | **C code** |
|---|---|---|
| Take x, y as input | Parallelogram | `printf(...)` + `scanf("%i %i", &x, &y);` |
| if x > y | Diamond | `if (x > y){` |
| print "1" (under if) | Parallelogram on the **True** arm | `printf("1 \n");` inside the if body |
| otherwise | The **False** arm | `}` then `else{` |
| print "0" (under otherwise) | Parallelogram on the **False** arm | `printf("0 \n");` inside the else body |

## Example: Equal or Not Equal

<p class="code-title">Question</p>

```c
Write a program to take two numbers as input from the user.

If the two numbers are equal,
    print "Equal"
otherwise
    print "Not equal"
```

The pseudocode, flowchart and code:

<p class="code-title">Pseudocode</p>

```txt
Take x, y as input
if x == y
    print "Equal"
otherwise
    print "Not equal"
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-025908d05d99cab0ccf9a4ab6e92279ce89f2ac3.png" alt="Flowchart: Equal or Not equal." loading="lazy"><figcaption>Flowchart: Equal or Not equal.</figcaption></figure>

<p class="code-title">equal.c</p>

```c
#include<stdio.h>
int main(){
    int x, y;
    printf("Please input two numbers: ");
    scanf("%i %i", &x, &y);

    if(x == y){
        printf("Equal \n");
    }
    else{
        printf("Not equal \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input two numbers: <kbd>4 4</kbd>&#10;Equal&#10;&#10;Please input two numbers: <kbd>4 7</kbd>&#10;Not equal</pre></figure>

Notice the condition uses `==`, because we are **checking** whether `x` and `y` are equal, not storing anything.

## Even or Odd with %

Something a bit more challenging:

```c
int a;
scanf("%i", &a);

int z = a % 2;
```

`%` gives the **remainder** after division. If `a` is 4, `z` is **0**. If `a` is 5, `z` is **1**. A table makes the pattern clear:

| **a** | **a % 2 (this is z)** | **a is** |
|---|---|---|
| 4 | 0 | even |
| 5 | 1 | odd |
| 6 | 0 | even |
| 7 | 1 | odd |
| 8 | 0 | even |
| 9 | 1 | odd |

`z` is 1 when `a` is **odd**, and 0 when `a` is **even**.

<aside class="callout callout-key"><p class="callout-title">Key idea</p><div class="callout-body">

To check if a number is even, take the number **modulo 2** (`n % 2`) and check if the remainder is 0 or 1. Remainder **0 means even**, otherwise it is odd.

</div></aside>

Here is the full program with the flowchart:

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-80161c4543e84fb9f8d8a05ab4d430f1f270ca41.png" alt="Flowchart: even or odd." loading="lazy"><figcaption>Flowchart: even or odd.</figcaption></figure>

<p class="code-title">even_odd.c</p>

```c
#include<stdio.h>
int main(){
    int a;
    printf("Please input a number: ");
    scanf("%i", &a);

    int z = a % 2;

    if (z == 0){
        printf("a was even \n");
    }
    else{
        printf("a was odd \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>6</kbd>&#10;a was even&#10;&#10;Please input a number: <kbd>9</kbd>&#10;a was odd</pre></figure>

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. Which shape do we draw for a condition check? How many arms come out of it?

1. What are `10 % 2`, `13 % 2` and `0 % 2`?

1. Write the pseudocode (new style, no numbers) for: take a number; if it is greater than 0 print "Positive", otherwise print "Not positive".

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. A **diamond**. Two arms come out of it: one for True and one for False.

1. `10 % 2` is **0**, `13 % 2` is **1**, `0 % 2` is **0** (0 is even).

1. Pseudocode:

<p class="code-title">Pseudocode</p>

```txt
Take n as input
if n > 0
    print "Positive"
otherwise
    print "Not positive"
```

</div></details>

## Two Conditions: Nested if else

Now a question with **two conditions**, using the even/odd idea. Draw the flowchart first, then write the code.

<p class="code-title">Question</p>

```c
Write a program that takes an integer as input from the user.

If the input is greater than 10,
    and if it is even, print "Hello"
Otherwise
    print "World"
```

Start with the easy parts of the flowchart.

### Drawing the flowchart step by step

**Step 1.** Start, then take `x` as input, then check the first condition, `x > 10`. That is a diamond. If `x > 10` is **false**, we print "World".

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-deb150600ff21ecbb9e2d49f9160f9b8ec32684d.png" alt="Step 1: the False arm of x &gt; 10 is easy. The True arm is not done yet." loading="lazy"><figcaption>Step 1: the False arm of x &gt; 10 is easy. The True arm is not done yet.</figcaption></figure>

**Step 2.** If `x > 10` is **true**, we check **another condition**: is `x` even? First we calculate `z = x % 2` (a rectangle). To check a condition, we again draw a diamond with two arms: `z == 0`. If it is true, print "Hello". If it is false, print "World".

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-0d0a3bbcda0e809841b62fdfee8fa547736b0d5f.png" alt="Step 2: the complete flowchart. Each condition has its own diamond." loading="lazy"><figcaption>Step 2: the complete flowchart. Each condition has its own diamond.</figcaption></figure>

The pseudocode follows the flowchart. The inner `if` is indented one more level because it lives inside the outer `if`:

<p class="code-title">Pseudocode</p>

```txt
Take x as input
if x > 10
    z = x % 2
    if z == 0
        print "Hello"
    otherwise
        print "World"
otherwise
    print "World"
```

### From flowchart to code

<aside class="callout callout-key"><p class="callout-title">Rule</p><div class="callout-body">

If there is a diamond in the flowchart, **write an if else block immediately**, and then fill the bodies out.

</div></aside>

We have two diamonds, so we need two `if else` blocks. Start with the first diamond, `x > 10`, and write its block with empty bodies:

<p class="code-title">Step A: block for the first diamond</p>

```c
if (x > 10){

}
else{

}
```

The False arm of `x > 10` prints "World", so that goes in the `else` body. The True arm calculates `z` and then reaches the second diamond, so we write a second `if else` block **inside** the body of the first `if`:

<p class="code-title">Step B: second block inside the first</p>

```c
if (x > 10){
    int z = x % 2;
    if (z == 0){

    }
    else{

    }
}
else{
    printf("World \n");
}
```

Now fill out the bodies of the second block from its two arms. The full program:

<p class="code-title">hello_world.c</p>

```c
#include<stdio.h>
int main(){

    int x;
    printf("Please input a number: ");
    scanf("%i", &x);

    if (x > 10){
        int z = x % 2;
        if (z == 0){
            printf("Hello \n");
        }
        else{
            printf("World \n");
        }
    }
    else{
        printf("World \n");
    }
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>14</kbd>&#10;Hello&#10;&#10;Please input a number: <kbd>15</kbd>&#10;World&#10;&#10;Please input a number: <kbd>8</kbd>&#10;World</pre></figure>

| **Input** | **x > 10 ?** | **z = x % 2** | **z == 0 ?** | **Printed** |
|---|---|---|---|---|
| 14 | true | 0 | true | Hello |
| 15 | true | 1 | false | World |
| 8 | false | (not calculated) | (not checked) | World |

An `if else` inside another `if else` is called a **nested** `if else`. Indent the inner block so you can see which `else` belongs to which `if`.

You can also skip the variable `z` and put the remainder check straight into the condition. Both versions work the same:

<p class="code-title">hello_world2.c (the if else part)</p>

```c
if (x > 10){
    if (x % 2 == 0){
        printf("Hello \n");
    }
    else{
        printf("World \n");
    }
}
else{
    printf("World \n");
}
```

## Range Check: Area of a Rectangle

One more question:

<p class="code-title">Question</p>

```c
Write a program to calculate the area of a rectangle.

If the area is greater than 10 and less than 200
    print "GOOD"
Otherwise
    print "BAD"
```

We need the area to be **between** 10 and 200. That is two conditions: `area > 10` and `area < 200`.

<aside class="callout callout-key"><p class="callout-title">Rule</p><div class="callout-body">

**In one diamond, you can check only one condition.** Two conditions means two diamonds.

</div></aside>

<p class="code-title">Pseudocode</p>

```txt
Take h, w as input
area = h * w
if area > 10
    if area < 200
        print "GOOD"
    otherwise
        print "BAD"
otherwise
    print "BAD"
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-e7e7dd56a62d9980a2c91d8ae1d8b02909f5e6dd.png" alt="Flowchart: GOOD only when the area is greater than 10 and less than 200." loading="lazy"><figcaption>Flowchart: GOOD only when the area is greater than 10 and less than 200.</figcaption></figure>

<p class="code-title">area_nested.c</p>

```c
#include<stdio.h>
int main(){
    int h, w;
    printf("Please input height and width: ");
    scanf("%i %i", &h, &w);

    int area = h * w;

    if (area > 10){
        if(area < 200){
            printf("GOOD \n");
        }
        else{
            printf("BAD \n");
        }
    }
    else{
        printf("BAD \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input height and width: <kbd>3 4</kbd>&#10;GOOD&#10;&#10;Please input height and width: <kbd>2 5</kbd>&#10;BAD&#10;&#10;Please input height and width: <kbd>10 20</kbd>&#10;BAD</pre></figure>

Check the runs: 3 x 4 = 12 is between 10 and 200, so GOOD. 2 x 5 = 10 is **not greater than** 10, so BAD. 10 x 20 = 200 is **not less than** 200, so BAD.

## Compound Conditions: && and ||

It would be easier to write both conditions in one line, like this:

<p class="code-title">Not C yet</p>

```c
if (area > 10 AND area < 200){
```

C lets us do exactly that. We write AND as `&&`. So the code becomes:

<p class="code-title">area_and.c</p>

```c
#include<stdio.h>
int main(){
    int h, w;
    printf("Please input height and width: ");
    scanf("%i %i", &h, &w);

    int area = h * w;

    if (area > 10 && area < 200){
        printf("GOOD \n");
    }
    else{
        printf("BAD \n");
    }
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input height and width: <kbd>3 4</kbd>&#10;GOOD&#10;&#10;Please input height and width: <kbd>2 5</kbd>&#10;BAD&#10;&#10;Please input height and width: <kbd>10 20</kbd>&#10;BAD</pre></figure>

Same answers as the nested version, with one `if else` instead of two.

Similarly, for OR we use `||` (two vertical bar keys, usually above Enter, typed with Shift).

| **Operator** | **Name** | **The whole condition is true when** | **Example** |
|---|---|---|---|
| `&&` | AND | **both** sides are true | `area > 10 && area < 200` |
| `\|\|` | OR | **at least one** side is true | `day == 6 \|\| day == 7` |

| **A** | **B** | **A && B** | **A \|\| B** |
|---|---|---|---|
| true | true | true | true |
| true | false | false | true |
| false | true | false | true |
| false | false | false | false |

A condition joined with `&&` or `||` is called a **compound condition**. From now on, you can join conditions with `&&` and `||`. This should save you a lot of the trouble that comes with nesting.

### Careful: AND vs OR for a range

Here is the area question with OR instead of AND:

<p class="code-title">area_or_wrong.c (the if else part)</p>

```c
if (area > 10 || area < 200){
    printf("GOOD \n");
}
else{
    printf("BAD \n");
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input height and width: <kbd>2 5</kbd>&#10;GOOD&#10;&#10;Please input height and width: <kbd>10 20</kbd>&#10;GOOD</pre></figure>

Both runs print GOOD, which is wrong. **Every** number is either greater than 10 or less than 200: if a number is not greater than 10, it is definitely less than 200. So this condition is **always true** and BAD can never be printed.

<aside class="callout callout-warn"><p class="callout-title">Remember</p><div class="callout-body">

For **"between"** (inside a range), join the two conditions with `&&`.

In English we sometimes say "or" loosely. Before you write `||`, check that **one** true side should be enough.

</div></aside>

OR is the right choice for the opposite check: the area is BAD when it is **too small or too big**:

<p class="code-title">area_or_right.c (the if else part)</p>

```c
if (area <= 10 || area >= 200){
    printf("BAD \n");
}
else{
    printf("GOOD \n");
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input height and width: <kbd>3 4</kbd>&#10;GOOD&#10;&#10;Please input height and width: <kbd>10 20</kbd>&#10;BAD</pre></figure>

### Compound conditions in a flowchart

In a flowchart, keep the rule: **one condition per diamond**. The `&&` code is a short way of writing the two-diamond flowchart in Range Check above. For `||`, the second condition is checked on the **False** arm of the first one (you will see this in the solution to Exercise 8).

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. Let x = 15. Is `x > 10 && x < 12` true or false? Is `x > 10 || x < 12` true or false?

1. Write a condition that is true when `x` is from 1 to 100, both included.

1. Write a condition that is true when `n` is even **or** greater than 50.

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. `x > 10 && x < 12` is **false** (15 is not less than 12). `x > 10 || x < 12` is **true** (15 > 10 is enough).

1. `x >= 1 && x <= 100`

1. `n % 2 == 0 || n > 50`

</div></details>

## Worked Example: Increasing Order

The pseudocode, flowchart and code for this question:

<p class="code-title">Question</p>

```c
QUESTION 1
Write a program that takes three numbers as input from the user (a, b, c)
If the numbers are in increasing order (a < b < c), print "increasing"
Otherwise, print "not increasing"

Example:
    Input:  1 2 3      Output: increasing
    Input:  1 3 2      Output: not increasing

HINT: use AND (&&)
```

"Increasing order" means **two** things must both be true: `a < b` **and** `b < c`. So we join them with `&&`.

<p class="code-title">Pseudocode</p>

```txt
Take a, b, c as input
if a < b && b < c
    print "increasing"
otherwise
    print "not increasing"
```

<figure class="figure"><img src="/images/pl1-c/lab3_notes-b25121306ced061d14407251b4fd84a49de1bce7.png" alt="Flowchart: increasing or not increasing." loading="lazy"><figcaption>Flowchart: increasing or not increasing.</figcaption></figure>

<p class="code-title">ex1.c</p>

```c
#include<stdio.h>
int main(){
    int a, b, c;
    printf("Please input three numbers: ");
    scanf("%i %i %i", &a, &b, &c);

    if(a < b && b < c){
        printf("increasing \n");
    }
    else{
        printf("not increasing \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input three numbers: <kbd>1 2 3</kbd>&#10;increasing&#10;&#10;Please input three numbers: <kbd>1 3 2</kbd>&#10;not increasing&#10;&#10;Please input three numbers: <kbd>3 2 1</kbd>&#10;not increasing&#10;&#10;Please input three numbers: <kbd>2 2 3</kbd>&#10;not increasing</pre></figure>

Look at the last run. 2 and 2 are equal, and `2 < 2` is false, so equal numbers are **not** increasing.

<aside class="callout callout-warn"><p class="callout-title">Do not write a &lt; b &lt; c in C</p><div class="callout-body">

It looks right and it even compiles, but it gives wrong answers. C works it out left to right: first `a < b` gives 1 or 0, then it checks if **that 1 or 0** is less than `c`.

Always write `a < b && b < c`. (Exercise 14 shows what goes wrong.)

</div></aside>

### The nested version

Remember, you can also do this with one condition per diamond, like the area question above. Both are correct:

<figure class="figure"><img src="/images/pl1-c/lab3_notes-2e4999e371c82d03b7ad8a13f33c30e580f876ff.png" alt="The same question with two diamonds (nested if else)." loading="lazy"><figcaption>The same question with two diamonds (nested if else).</figcaption></figure>

<p class="code-title">Nested version (the if else part)</p>

```c
if (a < b){
    if (b < c){
        printf("increasing \n");
    }
    else{
        printf("not increasing \n");
    }
}
else{
    printf("not increasing \n");
}
```

## Worked Example: The Largest of Three Numbers

This one is slightly more difficult.

<p class="code-title">Question</p>

```c
EX2
Write a program that takes three numbers as input from the user (a, b, c)
Print the largest of the three numbers

HINT: you can use nested if else, AND (&&), or both
```

### Thinking it through

Finding the larger of **two** numbers is easy. With three, think in a different way: **check one number at a time.**

1. **Is a the largest?** The condition is `a > b && a > c`. Draw the flowchart up to that diamond.

1. If that is **true**, we print `a`. That is simple.

1. If it is **false**, we know `a` is not the biggest. So the biggest is `b` or `c`. From the False arm of that diamond, we draw another diamond where we check `b > c`.

1. If `b > c` is true, `b` is the biggest. Otherwise `c` is the biggest. We don't need `a` anymore, because `a` is **out of the competition**.

<figure class="figure"><img src="/images/pl1-c/lab3_notes-ec0f7d673d453c08ddc7cd3a97cff3b611e04c75.png" alt="Flowchart: largest of three. Check a first, then compare only b and c." loading="lazy"><figcaption>Flowchart: largest of three. Check a first, then compare only b and c.</figcaption></figure>

<p class="code-title">Pseudocode</p>

```txt
Take a, b, c as input
if a > b && a > c
    print a
otherwise
    if b > c
        print b
    otherwise
        print c
```

### The code

The code follows the flowchart. There are two diamonds, so two `if else` blocks, and the second one is inside the `else` of the first:

<p class="code-title">ex2.c</p>

```c
#include<stdio.h>
int main(){
    int a, b, c;
    printf("Please input three numbers: ");
    scanf("%i %i %i", &a, &b, &c);

    if(a > b && a > c){
        printf("The largest is %i \n", a);
    }
    else{
        if(b > c){
            printf("The largest is %i \n", b);
        }
        else{
            printf("The largest is %i \n", c);
        }
    }
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input three numbers: <kbd>9 4 2</kbd>&#10;The largest is 9&#10;&#10;Please input three numbers: <kbd>4 9 2</kbd>&#10;The largest is 9&#10;&#10;Please input three numbers: <kbd>2 4 9</kbd>&#10;The largest is 9&#10;&#10;Please input three numbers: <kbd>5 5 3</kbd>&#10;The largest is 5&#10;&#10;Please input three numbers: <kbd>7 7 7</kbd>&#10;The largest is 7</pre></figure>

The last two runs have equal numbers. For 5 5 3, `a > b` is false (5 is not greater than 5), so we go to the `else`. There `b > c` is true, so 5 is printed. The answer is still right, and it is printed only once.

### Another way: nested only

You can use nested if else, `&&`, or both. Here is the version with only nesting. First compare `a` and `b`, then compare the winner with `c`:

<figure class="figure"><img src="/images/pl1-c/lab3_notes-f422e6b71b7fc48c90a65f4da68a2cb839de6c70.png" alt="Largest of three with nested if else only." loading="lazy"><figcaption>Largest of three with nested if else only.</figcaption></figure>

<p class="code-title">ex2_nested.c</p>

```c
#include<stdio.h>
int main(){
    int a, b, c;
    printf("Please input three numbers: ");
    scanf("%i %i %i", &a, &b, &c);

    if(a > b){
        if(a > c){
            printf("The largest is %i \n", a);
        }
        else{
            printf("The largest is %i \n", c);
        }
    }
    else{
        if(b > c){
            printf("The largest is %i \n", b);
        }
        else{
            printf("The largest is %i \n", c);
        }
    }
    return 0;
}
```

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. In the code above, what is printed for the input 3 8 8? Which arms do we go through?

1. In the inner diamond we only check `b > c`. Why don't we need to compare with `a` again?

1. For the increasing order example, a student writes `if (a < b || b < c)`. What does it print for 1 3 2? Is that correct?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. `a > b` is `3 > 8`, false, so `a > b && a > c` is false and we go to the `else`. Then `b > c` is `8 > 8`, also false, so we print `c`: **The largest is 8**.

1. We only reach the inner diamond when `a` is **not** the largest. So the largest must be `b` or `c`, and comparing those two is enough.

1. `1 < 3` is true, and with `||` one true side is enough, so it prints **increasing**. That is wrong, because 3 > 2. Increasing order needs both, so use `&&`.

</div></details>

## Common Mistakes
| **Mistake** | **Wrong** | **Correct** |
|---|---|---|
| `=` instead of `==` in a condition | `if (x = 0)` | `if (x == 0)` |
| Semicolon after the if | `if (x > y);{` | `if (x > y){` |
| Missing `;` inside a body | `int z = x % 2` | `int z = x % 2;` |
| A condition after else | `else (x < y){` | `else{` |
| Writing AND / OR in English | `if (a > 10 AND a < 200)` | `if (a > 10 && a < 200)` |
| OR for a "between" range | `area > 10 \|\| area < 200` (always true) | `area > 10 && area < 200` |
| Math-style range | `10 < area < 200` (compiles, but always true) | `area > 10 && area < 200` |
| Odd check with `== 1` | `if (n % 2 == 1)` (fails for negative n: `-3 % 2` is -1) | `if (n % 2 == 0)` for even, else odd |
| Wrong edge value | "20 or more" written as `x > 20` | `x >= 20` |
| Two conditions in one diamond | one diamond: 10 < area < 200 | two diamonds, one per condition |
| Only one arm on a diamond | a diamond with only a True arrow | always two arms, labelled True and False |
| Math-style chain | `if (a < b < c)` (compiles, wrong answers) | `if (a < b && b < c)` |
| Printing the wrong words | `printf("Decreasing")` when the question says "not increasing" | print exactly what the question asks |
| Comparing a again | inner diamond `a > c` after `a` already lost | inner diamond only `b > c` |
| OR instead of AND | `a < b \|\| b < c` for increasing | `a < b && b < c` |
| Single & or \| | `a < b & b < c` | `&&` and `\|\|` (two characters) |

## Summary
| **Concept** | **One-line summary** |
|---|---|
| Ternary `? :` | Picks one of two values for a variable. Value after `?` if true, after `:` if false |
| if else | Runs the if body when the condition is true, otherwise the else body. Exactly one runs |
| Condition | A comparison such as `x > y` or `x == y`. It is true (1) or false (0) |
| `==` vs `=` | `==` checks equality, `=` stores a value |
| Diamond | Flowchart shape for a condition. Two arms: True and False |
| One diamond, one condition | Two conditions need two diamonds |
| Diamond rule | Every diamond becomes an if else block in the code |
| Pseudocode | No step numbers. Indent the steps under if and otherwise |
| `n % 2` | 0 means even, otherwise odd |
| Nested if else | An if else inside the body of another if or else |
| `&&` (AND) | True only when both sides are true. Use it for "between" |
| `\|\|` (OR) | True when at least one side is true |
| Increasing order | `a < b && b < c`, never `a < b < c` |
| Largest of three | Check if `a` is largest (`a > b && a > c`). If not, compare only `b` and `c` |

## Exercises

For every exercise that asks for a program, write the **pseudocode and flowchart first**, then the code. Use `if else`, not the ternary operator.

### Exercise 1
Take the marks of a student as input. If the marks are **40 or more**, print "Pass". Otherwise, print "Fail".

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take marks as input
if marks >= 40
    print "Pass"
otherwise
    print "Fail"
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-2138d78dc69c268f9e0565e0871c8758524ed6a0.png" alt="Flowchart: Pass or Fail." loading="lazy"><figcaption>Flowchart: Pass or Fail.</figcaption></figure>

<p class="code-title">ex1.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: if else

    Exercise 1:
    Take the marks of a student as input.
    If the marks are 40 or more, print "Pass"
    Otherwise, print "Fail"
*/

int main(){
    int marks;

    // I/O
    printf("Please input the marks: ");
    scanf("%i", &marks);

    if (marks >= 40){
        printf("Pass \n");      // I/O
    }
    else{
        printf("Fail \n");      // I/O
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input the marks: <kbd>75</kbd>&#10;Pass&#10;&#10;Please input the marks: <kbd>40</kbd>&#10;Pass&#10;&#10;Please input the marks: <kbd>39</kbd>&#10;Fail</pre></figure>

"40 or more" means `>=`. With `marks > 40`, a student with exactly 40 would fail.

</div></details>

### Exercise 2
Take an integer as input. If it is even, print "Even". Otherwise, print "Odd".

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take n as input
z = n % 2
if z == 0
    print "Even"
otherwise
    print "Odd"
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-77847795a2fb57bc9dc6fbaaa5b205becd1c5f91.png" alt="Flowchart: Even or Odd." loading="lazy"><figcaption>Flowchart: Even or Odd.</figcaption></figure>

<p class="code-title">ex2.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: if else, %

    Exercise 2:
    Take an integer as input.
    If it is even, print "Even"
    Otherwise, print "Odd"
*/

int main(){
    int n;

    // I/O
    printf("Please input a number: ");
    scanf("%i", &n);

    int z = n % 2;

    if (z == 0){
        printf("Even \n");      // I/O
    }
    else{
        printf("Odd \n");       // I/O
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>10</kbd>&#10;Even&#10;&#10;Please input a number: <kbd>7</kbd>&#10;Odd&#10;&#10;Please input a number: <kbd>-3</kbd>&#10;Odd</pre></figure>

For -3, `z` is -1 (not 1), but since we check `z == 0` for even, the else still correctly prints Odd.

</div></details>

### Exercise 3
Take two numbers as input and print the **larger** one, for example `The larger number is 9`.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take x, y as input
if x > y
    print x
otherwise
    print y
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-590c05277e6d3a195090a6c88061afc040cbae44.png" alt="Flowchart: print the larger of two numbers." loading="lazy"><figcaption>Flowchart: print the larger of two numbers.</figcaption></figure>

<p class="code-title">ex3.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: if else

    Exercise 3:
    Take two numbers as input and print the larger one.
*/

int main(){
    int x, y;

    // I/O
    printf("Please input two numbers: ");
    scanf("%i %i", &x, &y);

    if (x > y){
        printf("The larger number is %i \n", x);     // I/O
    }
    else{
        printf("The larger number is %i \n", y);     // I/O
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input two numbers: <kbd>8 3</kbd>&#10;The larger number is 8&#10;&#10;Please input two numbers: <kbd>2 9</kbd>&#10;The larger number is 9</pre></figure>

If both numbers are equal, `x > y` is false and `y` is printed. That is still correct, since both are the largest.

</div></details>

### Exercise 4
This program uses the ternary operator:

<p class="code-title">ex4a.c</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input your age: ");
    scanf("%i", &x);

    int y = (x >= 18) ? 1 : 0;

    printf("%i \n", y);

    return 0;
}
```

1. Rewrite it with `if else` so that it prints exactly the same thing.

1. Now change your `if else` version to print "Adult" or "Not adult" instead of 1 or 0.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex4.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: if else instead of ternary

    Exercise 4:
    Rewrite the ternary program with if else.
    Then change it to print "Adult" or "Not adult".
*/

int main(){
    int x;

    // I/O
    printf("Please input your age: ");
    scanf("%i", &x);

    // Part (a): same output as the ternary version
    if (x >= 18){
        printf("1 \n");
    }
    else{
        printf("0 \n");
    }

    // Part (b): print words instead
    if (x >= 18){
        printf("Adult \n");
    }
    else{
        printf("Not adult \n");
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input your age: <kbd>20</kbd>&#10;1&#10;Adult&#10;&#10;Please input your age: <kbd>15</kbd>&#10;0&#10;Not adult</pre></figure>

Part (b) is the reason we moved to `if else`: each body can print whatever we want.

</div></details>

### Exercise 5
Without running it, write what this program prints when the user types **3**, **7**, **10** and **5**.

<p class="code-title">ex5.c</p>

```c
int main(){
    int x;
    scanf("%i", &x);

    if (x > 5){
        if (x < 10){
            printf("A \n");
        }
        else{
            printf("B \n");
        }
    }
    else{
        printf("C \n");
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Input** | **x > 5 ?** | **x < 10 ?** | **Printed** |
|---|---|---|---|
| 3 | false | (not checked) | C |
| 7 | true | true | A |
| 10 | true | false | B |
| 5 | false (5 is not greater than 5) | (not checked) | C |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal (four separate runs; yellow = what the user types)</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre><kbd>3</kbd>&#10;C&#10;&#10;<kbd>7</kbd>&#10;A&#10;&#10;<kbd>10</kbd>&#10;B&#10;&#10;<kbd>5</kbd>&#10;C</pre></figure>

</div></details>

### Exercise 6
Take a person's age as input. If the age is **from 13 to 19 (both included)**, print "Teen". Otherwise, print "Not teen". Write it twice: first with a nested `if else`, then with `&&`.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take age as input
if age >= 13
    if age <= 19
        print "Teen"
    otherwise
        print "Not teen"
otherwise
    print "Not teen"
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-91657d55f52002e427e77a1bdaa7be94793322b0.png" alt="Flowchart: Teen or Not teen (one condition per diamond)." loading="lazy"><figcaption>Flowchart: Teen or Not teen (one condition per diamond).</figcaption></figure>

<p class="code-title">ex6.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: nested if else, &&

    Exercise 6:
    Take a person's age as input.
    If the age is from 13 to 19 (both included), print "Teen"
    Otherwise, print "Not teen"
*/

int main(){
    int age;

    // I/O
    printf("Please input the age: ");
    scanf("%i", &age);

    // Version 1: nested if else
    if (age >= 13){
        if (age <= 19){
            printf("Teen \n");
        }
        else{
            printf("Not teen \n");
        }
    }
    else{
        printf("Not teen \n");
    }

    // Version 2: compound condition with &&
    if (age >= 13 && age <= 19){
        printf("Teen \n");
    }
    else{
        printf("Not teen \n");
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input the age: <kbd>15</kbd>&#10;Teen&#10;Teen&#10;&#10;Please input the age: <kbd>19</kbd>&#10;Teen&#10;Teen&#10;&#10;Please input the age: <kbd>20</kbd>&#10;Not teen&#10;Not teen&#10;&#10;Please input the age: <kbd>12</kbd>&#10;Not teen&#10;Not teen</pre></figure>

Each run prints twice because the file has both versions. They always agree. 13 and 19 are included, so the conditions use `>=` and `<=`.

</div></details>

### Exercise 7
Take an integer as input. If it is divisible by **both 3 and 5**, print "FizzBuzz". Otherwise, print the number itself.

**Hint:** `n % 3 == 0` means n is divisible by 3.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take n as input
if n % 3 == 0
    if n % 5 == 0
        print "FizzBuzz"
    otherwise
        print n
otherwise
    print n
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-3f3896e9986b1510268328568e6a7fd54c556ce9.png" alt="Flowchart: FizzBuzz. The code joins the two diamonds with &amp;&amp;." loading="lazy"><figcaption>Flowchart: FizzBuzz. The code joins the two diamonds with &amp;&amp;.</figcaption></figure>

<p class="code-title">ex7.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: %, &&

    Exercise 7:
    Take an integer as input.
    If it is divisible by both 3 and 5, print "FizzBuzz"
    Otherwise, print the number
*/

int main(){
    int n;

    // I/O
    printf("Please input a number: ");
    scanf("%i", &n);

    if (n % 3 == 0 && n % 5 == 0){
        printf("FizzBuzz \n");      // I/O
    }
    else{
        printf("%i \n", n);         // I/O
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>30</kbd>&#10;FizzBuzz&#10;&#10;Please input a number: <kbd>9</kbd>&#10;9&#10;&#10;Please input a number: <kbd>7</kbd>&#10;7</pre></figure>

9 is divisible by 3 but not by 5, so the number itself is printed.

</div></details>

### Exercise 8
Days are numbered 1 to 7 (1 = Monday, ..., 6 = Saturday, 7 = Sunday). Take a day number as input. If it is 6 **or** 7, print "Weekend". Otherwise, print "Weekday". Use `||`.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take day as input
if day == 6
    print "Weekend"
otherwise
    if day == 7
        print "Weekend"
    otherwise
        print "Weekday"
```

<figure class="figure"><img src="/images/pl1-c/lecture3_notes-91ae1258ac471d997c2d6b69aa3c9fd8fe513a2d.png" alt="Flowchart: with OR, the second condition is checked on the False arm of the first." loading="lazy"><figcaption>Flowchart: with OR, the second condition is checked on the False arm of the first.</figcaption></figure>

<p class="code-title">ex8.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: ||

    Exercise 8:
    Days are numbered 1 to 7 (1 = Monday, ..., 6 = Saturday, 7 = Sunday).
    Take a day number as input.
    If it is 6 or 7, print "Weekend"
    Otherwise, print "Weekday"
*/

int main(){
    int day;

    // I/O
    printf("Please input the day number: ");
    scanf("%i", &day);

    if (day == 6 || day == 7){
        printf("Weekend \n");       // I/O
    }
    else{
        printf("Weekday \n");       // I/O
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input the day number: <kbd>6</kbd>&#10;Weekend&#10;&#10;Please input the day number: <kbd>7</kbd>&#10;Weekend&#10;&#10;Please input the day number: <kbd>3</kbd>&#10;Weekday</pre></figure>

</div></details>

### Exercise 9
This program should print "Zero" if the user types 0, otherwise "Not zero". It has **three** mistakes. Find and fix them.

<p class="code-title">ex9_bug.c</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input a number: ");
    scanf("%i", x);

    if (x = 0){
        printf("Zero \n");
    }
    else{
        printf("Not zero \n")
    }
    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

1. `scanf("%i", x);` is missing the `&`. It must be `scanf("%i", &x);`.

1. `if (x = 0)` **stores** 0 in x instead of checking. The condition becomes 0 (false), so it would always print "Not zero". It must be `if (x == 0)`.

1. `printf("Not zero \n")` is missing its `;`.

<p class="code-title">ex9.c (fixed)</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input a number: ");
    scanf("%i", &x);

    if (x == 0){
        printf("Zero \n");
    }
    else{
        printf("Not zero \n");
    }
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>0</kbd>&#10;Zero&#10;&#10;Please input a number: <kbd>5</kbd>&#10;Not zero</pre></figure>

</div></details>

### Exercise 10
A student wrote this for the area question (GOOD when the area is greater than 10 and less than 200):

```c
if (area > 10 || area < 200){
    printf("GOOD \n");
}
else{
    printf("BAD \n");
}
```

1. What does it print for height 2, width 5? And for height 10, width 20?

1. Is there **any** input that prints BAD? Explain why.

1. Fix the condition.

<details class="solution"><summary>Solution</summary><div class="solution-body">

1. Both print **GOOD**. The areas are 10 and 200, and both should be BAD.

1. **No.** Any number is either greater than 10 or less than 200 (a number that is not greater than 10 is surely less than 200). So the condition is always true and the else never runs.

1. Use `&&`: `if (area > 10 && area < 200)`.

<p class="code-title">ex10.c (fixed)</p>

```c
#include<stdio.h>
int main(){
    int h, w;
    printf("Please input height and width: ");
    scanf("%i %i", &h, &w);

    int area = h * w;

    if (area > 10 && area < 200){
        printf("GOOD \n");
    }
    else{
        printf("BAD \n");
    }
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input height and width: <kbd>2 5</kbd>&#10;BAD&#10;&#10;Please input height and width: <kbd>10 20</kbd>&#10;BAD</pre></figure>

</div></details>

### Exercise 11
Take three numbers as input (a, b, c). If they are in **decreasing** order (a > b > c), print "decreasing". Otherwise, print "not decreasing".

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take a, b, c as input
if a > b && b > c
    print "decreasing"
otherwise
    print "not decreasing"
```

<figure class="figure"><img src="/images/pl1-c/lab3_notes-febb8a9fd371238e3e3d94ad9d1e10d2a3585aaf.png" alt="Flowchart: decreasing or not decreasing." loading="lazy"><figcaption>Flowchart: decreasing or not decreasing.</figcaption></figure>

<p class="code-title">ex11.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: Logical operators (&&)

    Exercise 1:
    Take three numbers as input (a, b, c).
    If they are in decreasing order (a > b > c), print "decreasing"
    Otherwise, print "not decreasing"
*/

int main(){
    int a, b, c;

    // I/O
    printf("Please input three numbers: ");
    scanf("%i %i %i", &a, &b, &c);

    if (a > b && b > c){
        printf("decreasing \n");        // I/O
    }
    else{
        printf("not decreasing \n");    // I/O
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input three numbers: <kbd>9 5 2</kbd>&#10;decreasing&#10;&#10;Please input three numbers: <kbd>9 2 5</kbd>&#10;not decreasing</pre></figure>

</div></details>

### Exercise 12
Take three numbers as input (a, b, c) and print the **smallest** of the three. **Hint:** use the same idea as the largest of three worked example: check one number at a time.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take a, b, c as input
if a < b && a < c
    print a
otherwise
    if b < c
        print b
    otherwise
        print c
```

<figure class="figure"><img src="/images/pl1-c/lab3_notes-13297c46cfa8de7a095ea10d5739be0ba7b00182.png" alt="Flowchart: smallest of three. Check a first, then compare only b and c." loading="lazy"><figcaption>Flowchart: smallest of three. Check a first, then compare only b and c.</figcaption></figure>

<p class="code-title">ex12_smallest.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: Nested if else, &&

    Exercise 2:
    Take three numbers as input (a, b, c).
    Print the smallest of the three numbers.
*/

int main(){
    int a, b, c;

    // I/O
    printf("Please input three numbers: ");
    scanf("%i %i %i", &a, &b, &c);

    if (a < b && a < c){
        printf("The smallest is %i \n", a);     // I/O
    }
    else{
        // a is out of the competition, so compare b and c
        if (b < c){
            printf("The smallest is %i \n", b); // I/O
        }
        else{
            printf("The smallest is %i \n", c); // I/O
        }
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input three numbers: <kbd>4 9 2</kbd>&#10;The smallest is 2&#10;&#10;Please input three numbers: <kbd>9 4 2</kbd>&#10;The smallest is 2&#10;&#10;Please input three numbers: <kbd>9 4 4</kbd>&#10;The smallest is 4</pre></figure>

</div></details>

### Exercise 13
Take a year as input. A year is a **leap year** if it is divisible by 4 **and** not divisible by 100, **or** if it is divisible by 400. Print "Leap year" or "Not a leap year". Test it with 2024, 1900, 2000 and 2026.

<details class="solution"><summary>Solution</summary><div class="solution-body">

The condition from the question, written in C:

```c
(y % 4 == 0 && y % 100 != 0) || y % 400 == 0
```

The brackets around the `&&` part are not strictly needed (`&&` is done before `||`), but they make it match the English and are easier to read.

For the flowchart, keep one simple check per diamond. Check the biggest rule first (400), then 100, then 4:

<figure class="figure"><img src="/images/pl1-c/lab3_notes-0384dadf6b5da16710d75e708651faa3a960bec0.png" alt="Flowchart: leap year, one check per diamond." loading="lazy"><figcaption>Flowchart: leap year, one check per diamond.</figcaption></figure>

<p class="code-title">Pseudocode</p>

```txt
Take y as input
if y % 400 == 0
    print "Leap year"
otherwise
    if y % 100 == 0
        print "Not a leap year"
    otherwise
        if y % 4 == 0
            print "Leap year"
        otherwise
            print "Not a leap year"
```

The code uses the compound condition. Both give the same answers:

<p class="code-title">ex13.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: &&, ||, %

    Exercise 3:
    Take a year as input.
    A year is a leap year if
        it is divisible by 4 AND not divisible by 100,
        OR it is divisible by 400.
    Print "Leap year" or "Not a leap year".
*/

int main(){
    int y;

    // I/O
    printf("Please input a year: ");
    scanf("%i", &y);

    if ((y % 4 == 0 && y % 100 != 0) || y % 400 == 0){
        printf("Leap year \n");         // I/O
    }
    else{
        printf("Not a leap year \n");   // I/O
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a year: <kbd>2024</kbd>&#10;Leap year&#10;&#10;Please input a year: <kbd>1900</kbd>&#10;Not a leap year&#10;&#10;Please input a year: <kbd>2000</kbd>&#10;Leap year&#10;&#10;Please input a year: <kbd>2026</kbd>&#10;Not a leap year</pre></figure>

1900 is divisible by 4 **and** by 100, so the `&&` part is false, and it is not divisible by 400. 2000 is divisible by 400, so it is a leap year.

</div></details>

### Exercise 14
A student wrote this for the increasing order example:

```c
if(a < b < c){
    printf("increasing \n");
}
else{
    printf("not increasing \n");
}
```

1. What does it print for the input 3 2 1?

1. Explain why, step by step.

1. Fix the condition.

<details class="solution"><summary>Solution</summary><div class="solution-body">

1. It prints **increasing**, which is wrong.

1. C does `a < b` first: `3 < 2` is false, so it gives **0**. Then it checks `0 < c`, which is `0 < 1`, true. So the whole condition is true. gcc even warns about this line: "comparisons like 'X<=Y<=Z' do not have their mathematical meaning".

1. Use `if (a < b && b < c)`.

<p class="code-title">ex14.c (the wrong version)</p>

```c
#include<stdio.h>
int main(){
    int a, b, c;
    printf("Please input three numbers: ");
    scanf("%i %i %i", &a, &b, &c);

    if(a < b < c){
        printf("increasing \n");
    }
    else{
        printf("not increasing \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input three numbers: <kbd>3 2 1</kbd>&#10;increasing</pre></figure>

</div></details>
