+++
title = "Loops, break and continue"
description = "while, for and do-while loops, the three parts of every loop, the repetition and range templates, and break and continue."
weight = 7

[extra]
number = 7
+++

## if Moves Forward Only

Start with this code:

<p class="code-title">if1.c</p>

```c
#include<stdio.h>
int main(){

    int x = 0;

    if (x < 10){
        printf("Hello \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (1 line)</span></figcaption><pre>Hello</pre></figure>

It prints **Hello**. `x = 0`, then we move on to the `if`. We check the condition: `0 < 10` is true, so we print Hello. Then we come out of the `if` and go to `return`.

Now change the starting value:

<p class="code-title">if2.c</p>

```c
#include<stdio.h>
int main(){

    int x = 11;

    if (x < 10){
        printf("Hello \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>(nothing is printed)</pre></figure>

Now `x = 11`. The computer goes to the `if` and checks the condition. `11 < 10` is not true, so we **skip** the body of the `if` and go to `return`.

<aside class="callout callout-key"><p class="callout-title">So far</p><div class="callout-body">

We have learned to code **sequentially**, one line after another.

We have also learned to **skip** chunks of code using `if`s.

But we only ever move **forward**. We have never gone back, like line 1, then 2, then 4, then back to 2.

</div></aside>

## From if to while

Now look at this example. We replace the `if` with `while`:

<p class="code-title">infinite.c</p>

```c
#include<stdio.h>
int main(){

    int x = 0;

    while (x < 5){
        printf("Hello \n");
    }

    return 0;
}
```

`x = 0`. We go to the `while`: the condition is true, so we enter and print Hello. But after the print, we **come back to the while line**. The condition is again true, we enter the `while` and print, and then we come back to the `while` again.

So Hello is printed **infinitely** many times. Nothing ever changes `x`, so `x < 5` is true forever.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal outpu</span></figcaption><pre>Hello&#10;Hello&#10;Hello&#10;...  (never stops)</pre></figure>

### Adding an update

Now add an update line:

<p class="code-title">while2.c</p>

```c
#include<stdio.h>
int main(){

    int x = 0;

    while (x < 5){
        printf("Hello \n");

        x += 2;
    }

    return 0;
}
```

| **Step** | **x** | **x < 5 ?** | **What happens** |
|---|---|---|---|
| Start | 0 |  |  |
| 1st check | 0 | true | print Hello, x becomes 2 |
| 2nd check | 2 | true | print Hello, x becomes 4 |
| 3rd check | 4 | true | print Hello, x becomes 6 |
| 4th check | 6 | **false** | skip the loop, go to `return` |

In total, Hello is printed **three** times.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (3 lines)</span></figcaption><pre>Hello&#10;Hello&#10;Hello</pre></figure>

### Changing the start

Now change where `x` starts:

<p class="code-title">while3.c</p>

```c
#include<stdio.h>
int main(){

    int x = 2;

    while (x < 5){
        printf("Hello \n");

        x++;
    }

    return 0;
}
```

| **Step** | **x** | **x < 5 ?** | **What happens** |
|---|---|---|---|
| Start | 2 |  |  |
| 1st check | 2 | true | print Hello, x becomes 3 |
| 2nd check | 3 | true | print Hello, x becomes 4 |
| 3rd check | 4 | true | print Hello, x becomes 5 |
| 4th check | 5 | **false** | skip the loop, go to `return` |

Hello is printed **three** times: for x = 2, 3 and 4.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (3 lines)</span></figcaption><pre>Hello&#10;Hello&#10;Hello</pre></figure>

The way we set up the `while` here is known as a **loop**. We just used a **while loop**. Loops are used to **repeat** things. In this case we repeat printing Hello multiple times.

As you can see, by changing the **initial value** of `x`, the **condition**, or the **update** step, we can change how many times the loop runs. By using a different combination of these, you can set up a loop to run any number of times you want.

## The Three Parts of a Loop

Any loop in C has these three things: **accumulator**, **condition** and **update**.

<p class="code-title">parts.c</p>

```c
#include<stdio.h>
int main(){

    int x = 0;          // Accumulator

    while (x < 90){     // Condition
        printf("Hello \n");

        x++;            // Update
    }

    return 0;
}
```

| **Part** | **In the code** | **Job** |
|---|---|---|
| Accumulator | `int x = 0;` | The variable the loop starts with |
| Condition | `while (x < 90)` | Checked every time; the loop runs while it is true |
| Update | `x++;` | Changes the accumulator so the condition becomes false one day |

<aside class="callout callout-warn"><p class="callout-title">Remember</p><div class="callout-body">

If you forget the **update**, the condition never changes and the loop runs forever (as in From if to while).

</div></aside>

## Scenario 1: Repetition

There are three common scenarios for using a loop (the third one, arrays, is covered in the Arrays topic). **The first scenario is when we want to repeat something.**

You can set up a loop however you want, but here is a **template**. When you want to repeat something:

| **Part** | **Set it to** |
|---|---|
| Accumulator | 0 |
| Condition | accumulator `<` number of repeats |
| Update | `x++` |

<p class="code-title">Repetition template</p>

```c
int x = 0;          // Accumulator
while (x < 90) {    // condition

    x++;            // Update
}
```

This loop runs **90** times. If you wanted it to run 800 times, just replace 90 with 800.

After you have set up the loop, put **whatever you want to repeat** in the loop's body. Here we want to repeat Hello, so we just print Hello in the body:

<p class="code-title">Repetition template, filled in</p>

```c
int x = 0;          // Accumulator
while (x < 90) {    // condition
    printf("Hello \n");

    x++;            // Update
}
```

### Question 1

Try this one:

<p class="code-title">Question</p>

```c
QUESTION 1
Write a program that prints your name 45 times on the screen
```

<p class="code-title">q1.c (while loop)</p>

```c
#include<stdio.h>

int main(){
    int i = 0; // Accumulator

    while (i < 45) { // condition

        printf("Your Name \n");

        i++; // update
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (45 lines in total, shortened)</span></figcaption><pre>Your Name&#10;Your Name&#10;Your Name&#10;...&#10;Your Name</pre></figure>

<figure class="figure"><img src="/images/pl1-c/loops-flowchart-question-1.png" alt="Flowchart for Question 1. The arrow from i++ goes back up to the condition: that is the loop." loading="lazy"><figcaption>Flowchart for Question 1. The arrow from i++ goes back up to the condition: that is the loop.</figcaption></figure>

### The same loop with for

So far we have learned the **while** loop. We can do the same thing with a **for** loop. Remember, all loops have the three things: accumulator, condition and update. But unlike a `while` loop, a `for` loop has **all three on the same line**:

<p class="code-title">Question 1 with a for loop</p>

```c
for (int i = 0; i < 45; i++) {
//   accumulator  condition  update
    printf("Your Name \n");
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (45 lines in total, shortened)</span></figcaption><pre>Your Name&#10;Your Name&#10;Your Name&#10;...&#10;Your Name</pre></figure>

## Scenario 2: Range

The second question:

<p class="code-title">Question</p>

```c
QUESTION 2
Write a program that prints all numbers between 20 and 30
```

You may see the answer right away, but there is a **template** for this too. The question does not ask you to repeat something; it gives a **range**. **If you see an explicit range, that is the second scenario where you use a loop.** Set up the loop like this:

| **Part** | **Set it to** |
|---|---|
| Accumulator | the **lower limit** |
| Condition | accumulator `<=` **upper limit** |
| Update | increment (`x++`) |

<p class="code-title">Range template</p>

```c
int x = 20;           // lower limit
while (x <= 30) {     // upper limit
    // Body

    x++;              // update
}
```

Now that you have set up the loop, read the question again. **Decide what to do with each number in the range.** Here, print it. Whatever you want to do to each number, just do it to the **accumulator**. So here we just print the accumulator:

<p class="code-title">q2.c</p>

```c
#include<stdio.h>

int main(){

    int x = 20; // lower limit

    while (x <= 30) { // upper limit

        printf("%i \n", x);

        x++; // update
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (11 lines)</span></figcaption><pre>20&#10;21&#10;22&#10;23&#10;24&#10;25&#10;26&#10;27&#10;28&#10;29&#10;30</pre></figure>

<figure class="figure"><img src="/images/pl1-c/loops-flowchart-question-2.png" alt="Flowchart for Question 2." loading="lazy"><figcaption>Flowchart for Question 2.</figcaption></figure>

## Question 3: Still Scenario 2 (Range)

<p class="code-title">Question</p>

```c
QUESTION 3

Write a program that prints all even numbers between 5 and 100 (inclusive)

Hint:
- range is 5 - 100 (set up the loop)
- for each number in the range, check if it is even and if it is even, print the number
```

### Working it out with the range template

1. **There is a range:** 5 to 100. So this is Scenario 2. Use the range template.

1. **Lower limit:** the accumulator starts at **5**: `int i = 5;`

1. **Upper limit:** the condition is `i <= 100`. We use `<=` because the question says **inclusive**, so 100 must be checked too.

1. **Update:** `i++`, so we visit every number 5, 6, 7, ..., 100.

1. **What do we do to each number?** Check if it is even (`i % 2 == 0`), and if it is, print it. That `if` goes in the **body**, before the update.

<p class="code-title">Template filled in</p>

```c
int i = 5;              // lower limit
while (i <= 100) {      // upper limit
    if (i % 2 == 0) {   // what to do to each number
        printf("%d \n", i);
    }

    i++;                // update
}
```

### The solution

<p class="code-title">q3.c (while loop)</p>

```c
#include<stdio.h>

int main(){

    // USING A WHILE LOOP
    int i = 5; // Accumulator = lower limit

    while (i <= 100) { // condition: upper limit
        if (i % 2 == 0) {
            printf("%d \n", i);
        }

        i++; // update
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (48 lines in total, shortened)</span></figcaption><pre>6&#10;8&#10;10&#10;...&#10;100</pre></figure>

The first number printed is **6**: 5 is in the range but it is odd. The last is **100**, because `<=` includes the upper limit. That is 48 numbers in total.

<figure class="figure"><img src="/images/pl1-c/loops-flowchart-question-3.png" alt="Flowchart for Question 3. i++ is outside the if, so it runs for odd and even numbers." loading="lazy"><figcaption>Flowchart for Question 3. i++ is outside the if, so it runs for odd and even numbers.</figcaption></figure>

<aside class="callout callout-warn"><p class="callout-title">Remember</p><div class="callout-body">

`i++` must be **outside** the `if`. If it is inside, an odd `i` is never updated, and the loop runs forever.

</div></aside>

### The same solution with do-while

Here is the same solution using a **do-while** loop:

<p class="code-title">q3.c (do-while loop)</p>

```c
#include<stdio.h>

int main(){

    // ALTERNATIVELY USING A DO-WHILE LOOP
    int i = 5; // Accumulator = lower limit

    do {
        if (i % 2 == 0) {
            printf("%d \n", i);
        }

        i++; // update
    }
    while (i <= 100); // condition: upper limit

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (48 lines in total, shortened)</span></figcaption><pre>6&#10;8&#10;10&#10;...&#10;100</pre></figure>

In a `do-while` loop, the body is written first and the condition comes **at the end**, after `while`, followed by a semicolon `;`. The body runs, and **then** the condition is checked to decide whether to go back up.

## Tracing a for Loop

Before break and continue, trace this loop:

<p class="code-title">loop.c</p>

```c
#include<stdio.h>
int main(){
    for(int i = 0; i < 5; i++){
        printf("%d \n", i);
    }

    return 0;
}
```

Initially the value of `i` is 0. The condition is true (`0 < 5`), so we enter the loop and **0** is printed. Then `i` gets incremented to 1. The condition is true (`1 < 5`), so we enter the loop again and **1** is printed. And so on.

| **i** | **i < 5 ?** | **What happens** | **Printed** |
|---|---|---|---|
| 0 | true | enter the loop, print, then i++ | 0 |
| 1 | true | enter the loop, print, then i++ | 1 |
| 2 | true | enter the loop, print, then i++ | 2 |
| 3 | true | enter the loop, print, then i++ | 3 |
| 4 | true | enter the loop, print, then i++ | 4 |
| 5 | **false** | the loop ends |  |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;1&#10;2&#10;3&#10;4</pre></figure>

## break

Now a `break` inside the loop:

<p class="code-title">break1.c</p>

```c
#include<stdio.h>
int main(){
    for(int i = 0; i < 5; i++){
        break;
        printf("%d \n", i);
    }

    return 0;
}
```

<aside class="callout callout-key"><p class="callout-title">break</p><div class="callout-body">

When a `break` statement is executed, **the loop just ends** and we exit the loop.

</div></aside>

Here `break` is the very first thing inside the loop. So when `i = 0`, we enter the loop and hit `break` straight away. The loop ends before the `printf` is reached. **Nothing is printed.**

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>(nothing is printed)</pre></figure>

### break inside an if

Now the `break` is inside an `if`:

<p class="code-title">break2.c</p>

```c
#include<stdio.h>
int main(){
    for(int i = 0; i < 5; i++){
        if(i == 2){
            break;
        }
        printf("%d \n", i);
    }

    return 0;
}
```

| **i** | **i < 5 ?** | **What happens** | **Printed** |
|---|---|---|---|
| 0 | true | enter the loop. `i == 2` is false, so we don't enter the if. Print | 0 |
| 1 | true | enter the loop. `i == 2` is false, so we don't enter the if. Print | 1 |
| 2 | true | enter the loop. `i == 2` is **true**, so we enter the if: **break**. The loop ends |  |

In total, **0 1** is printed. Remember, `break` just ends the loop: 3 and 4 are never reached.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;1</pre></figure>

## continue

Now with `continue` instead:

<p class="code-title">continue1.c</p>

```c
#include<stdio.h>
int main(){
    for(int i = 0; i < 5; i++){
        if(i == 2){
            continue;
        }
        printf("%d \n", i);
    }

    return 0;
}
```

<aside class="callout callout-key"><p class="callout-title">continue</p><div class="callout-body">

With `continue`, we just **skip an iteration**. The rest of the loop body is skipped, `i` is updated, and the loop carries on with the next value.

</div></aside>

| **i** | **i < 5 ?** | **What happens** | **Printed** |
|---|---|---|---|
| 0 | true | `i == 2` is false. Print | 0 |
| 1 | true | `i == 2` is false. Print | 1 |
| 2 | true | `i == 2` is **true**: **continue**. This iteration is skipped, `i` becomes 3 |  |
| 3 | true | `i == 2` is false. Print | 3 |
| 4 | true | `i == 2` is false. Print | 4 |
| 5 | **false** | the loop ends |  |

In total, **0 1 3 4** is printed. Only 2 is skipped.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;1&#10;3&#10;4</pre></figure>

### continue on its own

Now `continue` is the first thing in the loop:

<p class="code-title">continue2.c</p>

```c
#include<stdio.h>
int main(){
    for(int i = 0; i < 5; i++){
        continue;
        printf("%d \n", i);
    }

    return 0;
}
```

`continue` is the first thing in the loop, so every iteration is skipped before the `printf` is reached. The loop still runs 5 times (i = 0 to 4), but **nothing is printed**.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>(nothing is printed)</pre></figure>

| **Statement** | **What happens** | **Does the loop go on?** |
|---|---|---|
| `break` | The loop **ends** immediately | No |
| `continue` | The rest of **this iteration** is skipped | Yes, with the next value of `i` |

## Summary
| **Topic** | **What to remember** |
|---|---|
| Loop | Lets the program go back to an earlier line and repeat |
| Three parts | Accumulator, condition, update |
| while | `while (condition) { body; update; }` |
| for | `for (accumulator; condition; update) { body }` (all three on one line) |
| do-while | `do { body; update; } while (condition);` (condition at the end, with `;`) |
| Scenario 1: Repetition | Accumulator 0, condition `< number of repeats`, update `++` |
| Scenario 2: Range | Accumulator = lower limit, condition `<=` upper limit, update `++` |
| No update | Infinite loop |
| `for` loop trace | Check the condition, run the body, update, check again |
| `break` | Ends the loop immediately |
| `continue` | Skips the rest of the current iteration; the loop goes on |

## Exercises

For each program, first decide: is it **repetition** or a **range**? Set up the loop with the template, then fill in the body. For tracing questions, make a table of the loop variable.

### Exercise 1
Print "PL1" **10 times**, using a `for` loop.

<details class="solution"><summary>Solution</summary><div class="solution-body">

Repetition: accumulator 0, condition `i < 10`, update `i++`.

<p class="code-title">ex1.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: Loops (repetition)

    Exercise 1:
    Print "PL1" 10 times, using a for loop.
*/

int main(){

    for (int i = 0; i < 10; i++) {   // repeat 10 times
        printf("PL1 \n");
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (10 lines in total, shortened)</span></figcaption><pre>PL1&#10;PL1&#10;PL1&#10;...&#10;PL1</pre></figure>

</div></details>

### Exercise 2
Rewrite Question 2 (print all numbers between 20 and 30) using (a) a `for` loop and (b) a `do-while` loop.

<details class="solution"><summary>Solution</summary><div class="solution-body">

Range: lower limit 20, upper limit 30.

<p class="code-title">ex2_for.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: Loops (range)

    Exercise 2:
    Rewrite Question 2 (print all numbers between 20 and 30)
    using (a) a for loop and (b) a do-while loop.
*/

int main(){

    // (a) for loop
    for (int x = 20; x <= 30; x++) {
        printf("%i \n", x);
    }

    // (b) do-while loop
    int y = 20;             // lower limit
    do {
        printf("%i \n", y);
        y++;                // update
    }
    while (y <= 30);        // upper limit

    // return 0 means the program ended successfully
    return 0;
}
```

Each loop prints 20 to 30, so the program prints that list twice (22 lines).

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (22 lines in total, shortened)</span></figcaption><pre>20&#10;21&#10;22&#10;...&#10;30</pre></figure>

</div></details>

### Exercise 3
Print all **odd** numbers between 1 and 30 (inclusive).

<details class="solution"><summary>Solution</summary><div class="solution-body">

Range 1 to 30. For each number, check if it is odd (`i % 2 == 1`), and print it if it is.

<p class="code-title">ex3.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: Loops (range)

    Exercise 3:
    Print all odd numbers between 1 and 30 (inclusive).
*/

int main(){

    int i = 1;                  // lower limit

    while (i <= 30) {           // upper limit
        if (i % 2 == 1) {
            printf("%d \n", i);
        }

        i++;                    // update
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (15 lines)</span></figcaption><pre>1&#10;3&#10;5&#10;7&#10;9&#10;11&#10;13&#10;15&#10;17&#10;19&#10;21&#10;23&#10;25&#10;27&#10;29</pre></figure>

</div></details>

### Exercise 4
Print all numbers between 1 and 50 (inclusive) that are **divisible by 7**.

<details class="solution"><summary>Solution</summary><div class="solution-body">

Range 1 to 50. For each number, check `i % 7 == 0`.

<p class="code-title">ex4.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: Loops (range)

    Exercise 4:
    Print all numbers between 1 and 50 (inclusive) that are divisible by 7.
*/

int main(){

    for (int i = 1; i <= 50; i++) {
        if (i % 7 == 0) {
            printf("%d \n", i);
        }
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (7 lines)</span></figcaption><pre>7&#10;14&#10;21&#10;28&#10;35&#10;42&#10;49</pre></figure>

</div></details>

### Exercise 5
How many times is Hi printed? Trace it with a table.

<p class="code-title">ex5.c</p>

```c
int main(){

    int x = 3;

    while (x < 12){
        printf("Hi \n");

        x += 3;
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Step** | **x** | **x < 12 ?** | **What happens** |
|---|---|---|---|
| Start | 3 |  |  |
| 1st check | 3 | true | print Hi, x becomes 6 |
| 2nd check | 6 | true | print Hi, x becomes 9 |
| 3rd check | 9 | true | print Hi, x becomes 12 |
| 4th check | 12 | **false** | skip the loop |

Hi is printed **3** times. At the 4th check `x` is 12, and `12 < 12` is false.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (3 lines)</span></figcaption><pre>Hi&#10;Hi&#10;Hi</pre></figure>

</div></details>

### Exercise 6
What does this program print?

<p class="code-title">ex6.c</p>

```c
int main(){

    for (int i = 1; i <= 20; i += 4){
        printf("%d \n", i);
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

`i` starts at 1 and goes up by 4 each time: 1, 5, 9, 13, 17. The next value, 21, fails `i <= 20`.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (5 lines)</span></figcaption><pre>1&#10;5&#10;9&#10;13&#10;17</pre></figure>

</div></details>

### Exercise 7
Rewrite Question 3 (even numbers between 5 and 100, inclusive) using a `for` loop.

<details class="solution"><summary>Solution</summary><div class="solution-body">

Lower limit 5, upper limit 100, all three on one line.

<p class="code-title">ex7.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: Loops (range)

    Exercise 7:
    Rewrite Question 3 (even numbers between 5 and 100, inclusive)
    using a for loop.
*/

int main(){

    for (int i = 5; i <= 100; i++) {    // lower limit; upper limit; update
        if (i % 2 == 0) {
            printf("%d \n", i);
        }
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output (48 lines in total, shortened)</span></figcaption><pre>6&#10;8&#10;10&#10;...&#10;100</pre></figure>

Same output as the while and do-while versions in Question 3.

</div></details>

### Exercise 8
What is printed?

<p class="code-title">ex8.c</p>

```c
int main(){
    for(int i = 0; i <= 5; i++){
        if(i == 3){
            break;
        }
        printf("%d \n", i);
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **i** | **i <= 5 ?** | **What happens** | **Printed** |
|---|---|---|---|
| 0 | true | `i == 3` is false. Print | 0 |
| 1 | true | `i == 3` is false. Print | 1 |
| 2 | true | `i == 3` is false. Print | 2 |
| 3 | true | `i == 3` is **true**: **break**. The loop ends |  |

Printed: **0 1 2**. 4 and 5 are never reached.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;1&#10;2</pre></figure>

</div></details>

### Exercise 9
What is printed?

<p class="code-title">ex9.c</p>

```c
int main(){
    for(int i = 1; i <= 6; i++){
        if(i % 2 == 0){
            continue;
        }
        printf("%d \n", i);
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

Every even `i` (2, 4, 6) hits `continue` and is skipped. The odd ones are printed: **1 3 5**.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>1&#10;3&#10;5</pre></figure>

</div></details>

### Exercise 10
What is printed? This one has both `continue` and `break`.

<p class="code-title">ex10.c</p>

```c
int main(){
    for(int i = 0; i < 5; i++){
        if(i == 1){
            continue;
        }
        if(i == 3){
            break;
        }
        printf("%d \n", i);
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **i** | **i < 5 ?** | **What happens** | **Printed** |
|---|---|---|---|
| 0 | true | `i == 1` false, `i == 3` false. Print | 0 |
| 1 | true | `i == 1` **true**: **continue**. Skipped |  |
| 2 | true | `i == 1` false, `i == 3` false. Print | 2 |
| 3 | true | `i == 1` false, `i == 3` **true**: **break**. The loop ends |  |

Printed: **0 2**.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>0&#10;2</pre></figure>

</div></details>

### Exercise 11: Print even numbers using continue
Write a program that takes an integer `n` as input. Assume that `n` is greater than 0. Print all even numbers from 0 up to n - 1. Use the `continue` statement to skip printing odd numbers. For example, input 10 prints 0 2 4 6 8.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex11.c</p>

```c
#include <stdio.h>

int main() {

    int n;

    printf("Please enter a number: ");
    scanf("%d", &n);

    int i = 0;

    while (i < n) {

        /*
            If i is odd, we do not want to print it.

            So:
            1. Increase i first
            2. Use continue to skip the rest of this loop iteration

            This is important because if we use continue before i++,
            the loop can become infinite.
        */

        if (i % 2 != 0) {
            i++;
            continue;
        }

        // This line only runs when i is even
        printf("%d\n", i);

        i++;
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please enter a number: <kbd>10</kbd>&#10;0&#10;2&#10;4&#10;6&#10;8</pre></figure>

</div></details>
