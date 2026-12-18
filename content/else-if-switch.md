+++
title = "else if and switch"
description = "Sequential conditions, else if chains, conditional groups, and rewriting else if chains as switch statements."
weight = 5

[extra]
number = 5
+++

## Sequential Conditions

Read this question:

<p class="code-title">Question</p>

```c
Write a program that takes a number as input.

if the number is greater than 0, print A
else if the number is greater than -10, print B
else if the number is greater than -20, print C
else print D
```

We take **one** number as input. The first condition to check is `x > 0`. If that is true, we print A. If it is false, we check if `x > -10`. If that is also false, we check `x > -20`, and if that is false too, we print D.

Every new check happens on the **False** arm of the one before. With the `if else` we know, the code looks like this:

<p class="code-title">abcd_nested.c</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input a number: ");
    scanf("%d", &x);

    if(x > 0){
        printf("A \n");
    }
    else{
        if(x > -10){
            printf("B \n");
        }
        else{
            if(x > -20){
                printf("C \n");
            }
            else{
                printf("D \n");
            }
        }
    }

    return 0;
}
```

There are a lot of `if else` blocks nested inside the `else`s. With 7 sequential conditions, the code would grow very big and keep moving to the right.

## else if

If you see a lot of **sequential conditions** in a question (if the first condition is false, you check the next, and so on), we can write it like this instead:

<p class="code-title">abcd_elseif.c</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input a number: ");
    scanf("%d", &x);

    if(x > 0){
        printf("A \n");
    }
    else if(x > -10){
        printf("B \n");
    }
    else if(x > -20){
        printf("C \n");
    }
    else{
        printf("D \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>5</kbd>&#10;A&#10;&#10;Please input a number: <kbd>-5</kbd>&#10;B&#10;&#10;Please input a number: <kbd>-15</kbd>&#10;C&#10;&#10;Please input a number: <kbd>-25</kbd>&#10;D</pre></figure>

`else if` makes the code **cleaner** when we have sequential conditions. The program does exactly the same thing as the nested version, and the flowchart is exactly the same too:

<figure class="figure"><img src="/images/pl1-c/lecture4_notes-e7f519e6e361c73d9bf2630035bdf057ce47ba04.png" alt="Flowchart for both versions. Each new diamond is on the False arm of the one before." loading="lazy"><figcaption>Flowchart for both versions. Each new diamond is on the False arm of the one before.</figcaption></figure>

### How else if runs

1. The conditions are checked **from top to bottom**.

1. The **first** condition that is true has its body run. Everything below it is **skipped**, even conditions that would also be true.

1. If none of the conditions is true, the body of the last `else` runs.

We can have **as many** `else if` **blocks as we like**. The last `else` is optional: without it, nothing is printed when every condition is false.

<p class="code-title">Pseudocode</p>

```txt
Take x as input
if x > 0
    print "A"
otherwise if x > -10
    print "B"
otherwise if x > -20
    print "C"
otherwise
    print "D"
```

Look at the input -5 in the run above. `-5 > 0` is false, so we check `-5 > -10`, which is true: B is printed and the C check is never reached. That is why the order of the conditions matters.

## Example: Day of the Week

Try this question before reading the solution:

<p class="code-title">Question</p>

```c
EX 1
Write a program that takes a number as input
if number is 1, print "Sunday"
if number is 2, print "Monday"
if number is 3, print "Tuesday"
if number is 4, print "Wednesday"
if number is 5, print "Thursday"
if number is 6, print "Friday"
if number is 7, print "Saturday"
else, print "Invalid"
```

<figure class="figure"><img src="/images/pl1-c/lecture4_notes-ecefdd016a7d7b947d77e68fbf22c62d218700a3.png" alt="Flowchart: day of the week. Seven diamonds chained on the False arms, then Invalid." loading="lazy"><figcaption>Flowchart: day of the week. Seven diamonds chained on the False arms, then Invalid.</figcaption></figure>

Here is the solution:

<p class="code-title">ex1_days.c</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input a number: ");
    scanf("%d", &x);

    if(x == 1){
        printf("Sunday \n");
    }
    else if(x == 2){
        printf("Monday \n");
    }
    else if(x == 3){
        printf("Tuesday \n");
    }
    else if(x == 4){
        printf("Wednesday \n");
    }
    else if(x == 5){
        printf("Thursday \n");
    }
    else if(x == 6){
        printf("Friday \n");
    }
    else if(x == 7){
        printf("Saturday \n");
    }
    else{
        printf("Invalid \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>3</kbd>&#10;Tuesday&#10;&#10;Please input a number: <kbd>7</kbd>&#10;Saturday&#10;&#10;Please input a number: <kbd>9</kbd>&#10;Invalid</pre></figure>

<aside class="callout callout-check"><p class="callout-title">Knowledge Check</p><div class="callout-body">

1. For the A/B/C/D program, what is printed for the inputs 0 and -10? Careful with the edges.

1. In the day program, how many conditions are checked for the input 5? And for 9?

1. If we remove the last `else` from the day program, what is printed for the input 9?

</div></aside>

<details class="solution"><summary>Answers</summary><div class="solution-body">

1. For 0: `0 > 0` is false, `0 > -10` is true, so **B**. For -10: `-10 > -10` is false, `-10 > -20` is true, so **C**.

1. For 5, five conditions are checked (`x == 1` up to `x == 5`), then Thursday is printed and the rest are skipped. For 9, all seven are checked, all false, so the `else` prints Invalid.

1. **Nothing** is printed. Without the `else`, there is nothing to run when every condition is false.

</div></details>

## Conditional Groups

One more idea about `if else`. Look at this code:

<p class="code-title">group1.c</p>

```c
#include<stdio.h>
int main(){
    int x = 10;

    if(x == 10){
        printf("Sunday \n");
    }
    else if(x > 2){
        printf("Monday \n");
    }
    else if(x == 3){
        printf("Tuesday \n");
    }
    else if(x >= 4){
        printf("Wednesday \n");
    }
    else if(x == 5){
        printf("Thursday \n");
    }
    else{
        printf("Invalid \n");
    }

    return 0;
}
```

There is only **one** `if` here (not counting `else if`). So all the `if`, `else if` and `else` blocks here belong to **one conditional group**. In a conditional group, only the **first condition that is true** gets its body run.

So here **Sunday** is printed. Notice that the conditions for Sunday (`x == 10`), Monday (`x > 2`) and Wednesday (`x >= 4`) are **all true**. But they are all in the same group, so only the first one, Sunday, is executed.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Sunday</pre></figure>

### Two groups

<p class="code-title">group2.c</p>

```c
#include<stdio.h>
int main(){
    int x = 10;

    if(x == 10){
        printf("Sunday \n");
    }
    else if(x > 2){
        printf("Monday \n");
    }
    else if(x == 3){
        printf("Tuesday \n");
    }

    if(x >= 4){
        printf("Wednesday \n");
    }
    else if(x == 5){
        printf("Thursday \n");
    }
    else{
        printf("Invalid \n");
    }

    return 0;
}
```

Here there are **two** groups, because there are two `if`s. A new `if` always starts a new group:

| **Group** | **Blocks** | **First true condition** | **Prints** |
|---|---|---|---|
| 1 | `if (x == 10)`, `else if (x > 2)`, `else if (x == 3)` | `x == 10` | Sunday |
| 2 | `if (x >= 4)`, `else if (x == 5)`, `else` | `x >= 4` | Wednesday |

In each group, the first one that is true is printed. In the first group Sunday is printed, and in the second one Wednesday is printed.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Sunday&#10;Wednesday</pre></figure>

### Three groups

<p class="code-title">group3.c</p>

```c
#include<stdio.h>
int main(){
    int x = 10;

    if(x == 10){
        printf("Sunday \n");
    }

    if(x > 2){
        printf("Monday \n");
    }
    else if(x == 3){
        printf("Tuesday \n");
    }

    if(x >= 4){
        printf("Wednesday \n");
    }
    else if(x == 5){
        printf("Thursday \n");
    }
    else{
        printf("Invalid \n");
    }

    return 0;
}
```

Here there are **three** groups, and each group prints its first true body:

| **Group** | **Blocks** | **First true condition** | **Prints** |
|---|---|---|---|
| 1 | `if (x == 10)` | `x == 10` | Sunday |
| 2 | `if (x > 2)`, `else if (x == 3)` | `x > 2` | Monday |
| 3 | `if (x >= 4)`, `else if (x == 5)`, `else` | `x >= 4` | Wednesday |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Sunday&#10;Monday&#10;Wednesday</pre></figure>

<aside class="callout callout-key"><p class="callout-title">Rule</p><div class="callout-body">

Count the `if`s (not the `else if`s). That is the **number of groups**.

Every group is checked. Inside each group, **at most one** body runs: the first true one, or the `else` if none is true.

</div></aside>

## switch

Remember the day of the week example:

<p class="code-title">Question</p>

```c
EX 1
Write a program that takes a number as input
if number is 1, print "Sunday"
if number is 2, print "Monday"
if number is 3, print "Tuesday"
if number is 4, print "Wednesday"
if number is 5, print "Thursday"
if number is 6, print "Friday"
if number is 7, print "Saturday"
else, print "Invalid"
```

We did this using `if`, `else if` and `else`:

<p class="code-title">days_if.c</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input a number: ");
    scanf("%d", &x);

    if(x == 1){
        printf("Sunday \n");
    }
    else if(x == 2){
        printf("Monday \n");
    }
    else if(x == 3){
        printf("Tuesday \n");
    }
    else if(x == 4){
        printf("Wednesday \n");
    }
    else if(x == 5){
        printf("Thursday \n");
    }
    else if(x == 6){
        printf("Friday \n");
    }
    else if(x == 7){
        printf("Saturday \n");
    }
    else{
        printf("Invalid \n");
    }

    return 0;
}
```

All these conditions have two things in common: `x` **and** `==`. We compare the **same variable** with `==` over and over again.

<aside class="callout callout-key"><p class="callout-title">When to use switch</p><div class="callout-body">

When we can solve something with `if` / `else if` statements where we compare **the same variable** over and over again, we can use a **switch** statement instead.

</div></aside>

### Translating if else into switch

1. **The variable being compared goes in the switch.** `x` is compared over and over again, so we write `switch(x){ }`.

1. Each `if` / `else if` **becomes a** `case`. In the first `if`, `x` is compared to 1, and if that is true we print Sunday. That becomes `case 1:`, then the `printf`, then `break;`. Repeat for every `else if`.

1. The `else` **becomes** `default`.

<p class="code-title">Step 1: the first if becomes case 1</p>

```c
switch(x){
    case 1:
        printf("Sunday \n");
        break;
}
```

| **if else version** | **switch version** |
|---|---|
| `if(x == 1){` | `case 1:` |
| `else if(x == 2){` | `case 2:` |
| ... | ... |
| `else if(x == 7){` | `case 7:` |
| `else{` | `default:` |
| end of each body `}` | `break;` |

The full program:

<p class="code-title">days_switch.c</p>

```c
#include<stdio.h>
int main(){
    int x;
    printf("Please input a number: ");
    scanf("%d", &x);

    switch(x){
        case 1:
            printf("Sunday \n");
            break;
        case 2:
            printf("Monday \n");
            break;
        case 3:
            printf("Tuesday \n");
            break;
        case 4:
            printf("Wednesday \n");
            break;
        case 5:
            printf("Thursday \n");
            break;
        case 6:
            printf("Friday \n");
            break;
        case 7:
            printf("Saturday \n");
            break;
        default:
            printf("Invalid \n");
            break;
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>1</kbd>&#10;Sunday&#10;&#10;Please input a number: <kbd>4</kbd>&#10;Wednesday&#10;&#10;Please input a number: <kbd>9</kbd>&#10;Invalid</pre></figure>

Same answers as the `if else` version. It does not matter whether you use `if` / `else if` or `switch`: both work.

## Common Mistakes
| **Mistake** | **Wrong** | **Correct** |
|---|---|---|
| Writing `elseif` or `else if` with no condition | `elseif (x > 2)` / `else if {` | `else if (x > 2){` |
| Wrong order of conditions | `if (marks >= 50)` before `if (marks >= 80)` | most specific (highest) check first |
| Thinking every true condition prints | Sunday, Monday, Wednesday for one group | only the first true one per group |
| Forgetting a new `if` starts a new group | treating two `if`s as one group | count the `if`s |

## Summary
| **Concept** | **One-line summary** |
|---|---|
| else if | Checks conditions top to bottom; the first true one runs and the rest are skipped |
| Last else | Runs only if no condition in the group is true; it is optional |
| Flowchart | Each new diamond goes on the False arm of the one before |
| Conditional group | Starts at an `if`; at most one body per group runs |
| `switch(x)` | Use when the same variable is compared with `==` over and over |
| `case value:` | Replaces `if(x == value)` / `else if(x == value)`; ends with `break;` |
| `default:` | Replaces the final `else` |

## Exercises

For every exercise that asks for a program, write the **pseudocode and flowchart first**, then the code.

### Exercise 1
Take the marks of a student as input and print the grade: 80 or more is A, 70 or more is B, 60 or more is C, 50 or more is D, and below 50 is F. Then answer: what would go wrong if you checked `marks >= 50` first?

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take marks as input
if marks >= 80
    print "A"
otherwise if marks >= 70
    print "B"
otherwise if marks >= 60
    print "C"
otherwise if marks >= 50
    print "D"
otherwise
    print "F"
```

<figure class="figure"><img src="/images/pl1-c/lecture4_notes-70ef8e409fcd1f45b3f8b84f62daec62e2f462e4.png" alt="Flowchart: grades with else if." loading="lazy"><figcaption>Flowchart: grades with else if.</figcaption></figure>

<p class="code-title">ex1.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: else if

    Exercise 1:
    Take the marks of a student as input and print the grade.
        80 or more : A
        70 or more : B
        60 or more : C
        50 or more : D
        below 50   : F
*/

int main(){
    int marks;

    // I/O
    printf("Please input the marks: ");
    scanf("%d", &marks);

    if (marks >= 80){
        printf("A \n");
    }
    else if (marks >= 70){
        printf("B \n");
    }
    else if (marks >= 60){
        printf("C \n");
    }
    else if (marks >= 50){
        printf("D \n");
    }
    else{
        printf("F \n");
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input the marks: <kbd>85</kbd>&#10;A&#10;&#10;Please input the marks: <kbd>70</kbd>&#10;B&#10;&#10;Please input the marks: <kbd>65</kbd>&#10;C&#10;&#10;Please input the marks: <kbd>50</kbd>&#10;D&#10;&#10;Please input the marks: <kbd>49</kbd>&#10;F</pre></figure>

**If you check** `marks >= 50` **first,** then 85 is also 50 or more, so that first condition is true and D is printed. The A, B and C checks are never reached. In an `else if` chain, put the **highest** (most specific) check first.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal: the wrong order</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input the marks: <kbd>85</kbd>&#10;D</pre></figure>

</div></details>

### Exercise 2
Take three **different** numbers as input (a, b, c) and print the **middle** number, the one that is neither the largest nor the smallest. For example, 4 9 2 prints 4. **Hint:** `a` is the middle if b < a < c, or if c < a < b.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Take a, b, c as input
if (a > b && a < c) || (a < b && a > c)
    print a
otherwise if (b > a && b < c) || (b < a && b > c)
    print b
otherwise
    print c
```

If neither `a` nor `b` is in the middle, it must be `c`, so the last `else` does not need a check.

<p class="code-title">ex2.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: else if, &&, ||

    Exercise 2:
    Take three different numbers as input (a, b, c).
    Print the middle number (neither the largest nor the smallest).
*/

int main(){
    int a, b, c;

    // I/O
    printf("Please input three numbers: ");
    scanf("%d %d %d", &a, &b, &c);

    // a is the middle if b < a < c, or c < a < b
    if ((a > b && a < c) || (a < b && a > c)){
        printf("The middle number is %d \n", a);
    }
    else if ((b > a && b < c) || (b < a && b > c)){
        printf("The middle number is %d \n", b);
    }
    else{
        printf("The middle number is %d \n", c);
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input three numbers: <kbd>4 9 2</kbd>&#10;The middle number is 4&#10;&#10;Please input three numbers: <kbd>7 1 3</kbd>&#10;The middle number is 3&#10;&#10;Please input three numbers: <kbd>3 1 2</kbd>&#10;The middle number is 2</pre></figure>

</div></details>

### Exercise 3
How many conditional groups are there? What does this program print?

<p class="code-title">ex3.c</p>

```c
int main(){
    int x = 7;

    if(x > 5){
        printf("P \n");
    }
    else if(x == 7){
        printf("Q \n");
    }

    if(x % 2 == 0){
        printf("R \n");
    }
    else if(x > 6){
        printf("S \n");
    }
    else{
        printf("T \n");
    }

    if(x < 0){
        printf("U \n");
    }
    else{
        printf("V \n");
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

There are **three** `if`s, so **three groups**. `x` is 7.

| **Group** | **Checks** | **Prints** |
|---|---|---|
| 1: `if (x > 5)`, `else if (x == 7)` | `7 > 5` is T. `x == 7` is also true, but it is skipped | **P** |
| 2: `if (x % 2 == 0)`, `else if (x > 6)`, `else` | 7 % 2 = 1, so F. Then `7 > 6` is T | **S** |
| 3: `if (x < 0)`, `else` | `7 < 0` is F, so the else runs | **V** |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>P&#10;S&#10;V</pre></figure>

</div></details>

### Exercise 4
What is printed?

<p class="code-title">ex4.c</p>

```c
int main(){
    int x = 3;

    switch(x){
        case 1:
            printf("A \n");
            break;
        case 3:
            printf("C \n");
            break;
        default:
            printf("D \n");
            break;
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

`x` is 3, so `case 3` runs: **C** is printed, then `break` leaves the switch.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>C</pre></figure>

</div></details>

### Exercise 5
Rewrite this program using a `switch` statement.

<p class="code-title">ex5_if.c</p>

```c
int main(){
    int c;
    printf("Please input a colour code: ");
    scanf("%d", &c);

    if(c == 1){
        printf("Red \n");
    }
    else if(c == 2){
        printf("Green \n");
    }
    else if(c == 3){
        printf("Blue \n");
    }
    else{
        printf("Unknown \n");
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

`c` is compared with `==` over and over, so it goes in the `switch`. Each `if` / `else if` becomes a `case`, and the `else` becomes `default`.

<p class="code-title">ex5.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: switch

    Exercise 5:
    Rewrite the colour code program using a switch statement.
*/

int main(){
    int c;

    // I/O
    printf("Please input a colour code: ");
    scanf("%d", &c);

    switch(c){              // c is compared over and over again
        case 1:
            printf("Red \n");
            break;
        case 2:
            printf("Green \n");
            break;
        case 3:
            printf("Blue \n");
            break;
        default:            // the else
            printf("Unknown \n");
            break;
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a colour code: <kbd>2</kbd>&#10;Green&#10;&#10;Please input a colour code: <kbd>5</kbd>&#10;Unknown</pre></figure>

</div></details>

### Exercise 6
Rewrite this program using `if`, `else if` and `else`.

<p class="code-title">ex6_switch.c</p>

```c
int main(){
    int n;
    printf("Please input a number: ");
    scanf("%d", &n);

    switch(n){
        case 10:
            printf("Ten \n");
            break;
        case 20:
            printf("Twenty \n");
            break;
        default:
            printf("Other \n");
            break;
    }

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

Each `case` becomes a comparison with `==`, and `default` becomes the final `else`.

<p class="code-title">ex6.c</p>

```c
#include<stdio.h>

/*
    Course: Programming Language 1
    Topic: switch

    Exercise 6:
    Rewrite the switch program using if, else if and else.
*/

int main(){
    int n;

    // I/O
    printf("Please input a number: ");
    scanf("%d", &n);

    if(n == 10){            // case 10
        printf("Ten \n");
    }
    else if(n == 20){       // case 20
        printf("Twenty \n");
    }
    else{                   // default
        printf("Other \n");
    }

    // return 0 means the program ended successfully
    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>20</kbd>&#10;Twenty&#10;&#10;Please input a number: <kbd>7</kbd>&#10;Other</pre></figure>

</div></details>

### Exercise 7: Number to word using switch
Take an integer as input from the user. Assume that the input is between 1 and 5 inclusive. Print the spelled-out version of the input: 1 prints One, 2 prints Two, 3 prints Three, 4 prints Four and 5 prints Five. Complete the missing cases in the switch statement:

<p class="code-title">Starter code</p>

```c
switch (number) {

    case 1:
        printf("One\n");
        break;

    case 2:
        // Write your code here
        break;

    ...

    default:
        printf("Invalid input\n");
        break;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex7.c</p>

```c
#include <stdio.h>

int main() {

    int number;

    printf("Please input a number between 1 and 5: ");
    scanf("%d", &number);

    switch (number) {

        case 1:
            printf("One\n");
            break;

        case 2:
            printf("Two\n");
            break;

        case 3:
            printf("Three\n");
            break;

        case 4:
            printf("Four\n");
            break;

        case 5:
            printf("Five\n");
            break;

        default:
            printf("Invalid input\n");
            break;
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number between 1 and 5: <kbd>3</kbd>&#10;Three&#10;&#10;Please input a number between 1 and 5: <kbd>7</kbd>&#10;Invalid input</pre></figure>

</div></details>
