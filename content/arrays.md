+++
title = "Arrays and Matrices"
description = "Storing many values in one array, using loops with arrays, sum and minimum, then 2D arrays (matrices) with double loops."
weight = 8

[extra]
number = 8
+++

## Variables Hold One Value

So far we have used variables. In the code below, we have three variables:

<p class="code-title">variables.c</p>

```c
int main() {

    int x = 0;
    x = 1;

    double y = 2.16;
    float z = 3.14;

    return 0;
}
```

One thing to notice: at any point in time, a variable can only hold **one** value. When we do `x = 1;`, the 0 that was in `x` is gone. We cannot store more than one number in a variable at the same time.

## Creating an Array

Now look at this:

<p class="code-title">create.c</p>

```c
int main(){

    int x[10];
    double y[20];

    return 0;
}
```

`int x[10];` creates an **array** of size 10. We say we have an **integer array named x with capacity 10**. Similarly, `double y[20];` gives us a **double array named y with capacity 20**.

| **Code** | **Type** | **Name** | **Capacity** |
|---|---|---|---|
| `int x[10];` | int | x | 10 |
| `double y[20];` | double | y | 20 |

<aside class="callout callout-key"><p class="callout-title">Array</p><div class="callout-body">

An integer array with capacity 10 can hold **10 integers at the same time**. A normal `int` variable can hold only one.

</div></aside>

## Initializing an Array and Indexes

<p class="code-title">init.c</p>

```c
int main(){

    int x[4] = {5, 6, 2, 3};

    return 0;
}
```

Here we have initialized an integer array `x` of size 4. In the **0th** position (index) of `x` we have 5, in the **1st** index we have 6, in the **2nd** index we have 2, and in the **3rd** index we have 3.

| **Index** | **0** | **1** | **2** | **3** |
|---|---|---|---|---|
| **Value** | 5 | 6 | 2 | 3 |

<aside class="callout callout-key"><p class="callout-title">Indexes start from 0</p><div class="callout-body">

The first position is index **0**, not 1.

So an array of size 4 has indexes **0 to 3**. There is no `x[4]`.

</div></aside>

## Storing Values One by One

We can also create an array in one line, and then store values in each of its positions one by one in the lines after:

<p class="code-title">onebyone.c</p>

```c
int main(){

    int x[4];

    x[0] = 10;
    x[1] = 2;
    x[2] = 3;
    x[3] = 3;

    return 0;
}
```

`x[0] = 10;` means: store 10 in index 0 of `x`. The last position of a size 4 array is `x[3]`.

## Printing an Array

To print the number in each position of the array, we can do this:

<p class="code-title">print4.c</p>

```c
#include <stdio.h>

int main(){

    int x[4] = {5, 6, 2, 3};

    printf("%d \n", x[0]);
    printf("%d \n", x[1]);
    printf("%d \n", x[2]);
    printf("%d \n", x[3]);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>5&#10;6&#10;2&#10;3</pre></figure>

## Taking Input into an Array

To create an array and **populate** it (fill each of its positions) with input from the user, we can use `scanf`:

<p class="code-title">scan4.c</p>

```c
#include <stdio.h>

int main(){

    int x[4];

    scanf("%d", &x[0]);
    scanf("%d", &x[1]);
    scanf("%d", &x[2]);
    scanf("%d", &x[3]);

    return 0;
}
```

Each position of the array works like a normal variable, so the scanf rules are the same: put `&` before it, and no `\n` inside scanf.

## Using a Loop

Now say we have an array of size 100. We would need to repeat scanf 100 times:

<p class="code-title">scan100.c (not a real program, the dots mean the lines in between)</p>

```c
#include <stdio.h>

int main(){

    int x[100];

    scanf("%d", &x[0]);
    scanf("%d", &x[1]);
    scanf("%d", &x[2]);
    scanf("%d", &x[3]);
    .
    .
    .
    scanf("%d", &x[99]);

    return 0;
}
```

Writing 100 scanf lines is far too much work. But look: every scanf line looks the same. Only the index changes, from 0 to 99. And we know we can use **loops** to repeat statements.

1. We need to repeat 100 times, so write a loop that runs 100 times.

<p class="code-title">Step 1: a loop that runs 100 times</p>

```c
int main(){

    for (int i = 0; i < 100; i++){

    }

    return 0;
}
```

1. Inside the loop, write down what you want to repeat **once**, and at the index put in `i`.

<p class="code-title">Step 2: the line to repeat, with i as the index</p>

```c
#include <stdio.h>

int main(){

    int x[100];

    for (int i = 0; i < 100; i++){
        scanf("%d", &x[i]);
    }

    return 0;
}
```

In the first round of the loop (the first **iteration**) `i` is 0, so this runs `scanf("%d", &x[0]);`. In the next iteration `i` is 1, so it runs `scanf("%d", &x[1]);`, and so on until `x[99]`.

Similarly, to print the array, we can again use a loop:

<p class="code-title">scan_print.c</p>

```c
#include <stdio.h>

int main(){

    int x[100]; // Create an array

    // Populate the array
    for (int i = 0; i < 100; i++){
        scanf("%d", &x[i]);
    }

    // Print the array
    for (int i = 0; i < 100; i++){
        printf("%d \n", x[i]);
    }

    return 0;
}
```

<aside class="callout callout-key"><p class="callout-title">Array loop</p><div class="callout-body">

For an array of size n, the loop is `for (int i = 0; i < n; i++)`. It starts at index 0 and stops after index n - 1, which is the last index.

</div></aside>

## Sum of an Array

Now say we want to find the sum of an array. We can do it like this:

<p class="code-title">sum_long.c</p>

```c
#include <stdio.h>

int main(){

    int x[5] = {4, 5, 3, 2, 9};

    int y = 0;
    y += x[0];
    y += x[1];
    y += x[2];
    y += x[3];
    y += x[4];

    // now y has the sum; let's print y
    printf("%d \n", y);

    return 0;
}
```

You could add all five numbers in one line. But starting `y` at **0** and adding one element at a time gives the same answer, and it shows us a **pattern**: the `y += x[...]` line is repeated, and only the index changes. So we can let a loop do the repeating.

Again, write a loop that runs 5 times and put the repeating line inside the loop, with `i` as the index:

<p class="code-title">sum_loop.c</p>

```c
#include <stdio.h>

int main(){

    int x[5] = {4, 5, 3, 2, 9};

    int y = 0;

    for (int i = 0; i < 5; i++){
        y += x[i];
    }

    // now y has the sum; let's print y
    printf("%d \n", y);

    return 0;
}
```

| **i** | **x[i]** | **y += x[i]** | **y** |
|---|---|---|---|
|  |  | start | 0 |
| 0 | 4 | 0 + 4 | 4 |
| 1 | 5 | 4 + 5 | 9 |
| 2 | 3 | 9 + 3 | 12 |
| 3 | 2 | 12 + 2 | 14 |
| 4 | 9 | 14 + 9 | 23 |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>23</pre></figure>

## Minimum of an Array

To find the minimum value of an array, we **assume** that the minimum value is the first element:

<p class="code-title">Start: assume the first element is the minimum</p>

```c
int x[5] = {4, 5, 3, 2, 9};

int min = x[0];
```

Then we compare our assumption with each element of the array. If the element is smaller than `min`, we replace `min` with that element. We keep repeating this with each array element. By the time we finish going through the array, `min` will have the correct minimum value.

<p class="code-title">min_long.c</p>

```c
#include <stdio.h>

int main(){

    int x[5] = {4, 5, 3, 2, 9};

    int min = x[0];

    if (min > x[0]){
        min = x[0];
    }
    if (min > x[1]){
        min = x[1];
    }
    if (min > x[2]){
        min = x[2];
    }
    if (min > x[3]){
        min = x[3];
    }
    if (min > x[4]){
        min = x[4];
    }

    printf("%d \n", min);

    return 0;
}
```

Again we have a repeating pattern: the same `if` with only the index changing. So, we use a loop:

<p class="code-title">min_loop.c</p>

```c
#include <stdio.h>

int main(){

    int x[5] = {4, 5, 3, 2, 9};

    int min = x[0];

    for (int i = 0; i < 5; i++){
        if (min > x[i]){
            min = x[i];
        }
    }

    printf("%d \n", min);

    return 0;
}
```

| **i** | **x[i]** | **min > x[i] ?** | **min** |
|---|---|---|---|
|  |  | start: min = x[0] | 4 |
| 0 | 4 | 4 > 4 is F | 4 |
| 1 | 5 | 4 > 5 is F | 4 |
| 2 | 3 | 4 > 3 is **T**, replace | 3 |
| 3 | 2 | 3 > 2 is **T**, replace | 2 |
| 4 | 9 | 2 > 9 is F | 2 |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>2</pre></figure>

Since `min` already starts as `x[0]`, the loop can also start from `i = 1`. Both give the same answer. The max and min program in the solution to Exercise 2 starts from 1.

## 2D Arrays (Matrices)

A 2D array is like a **table** or a **matrix**. It has rows and columns:

<p class="code-title">Creating and initializing a 2D array</p>

```c
int b[5][3] = {
    {3, 4, 5},
    {5, 4, 3},
    {9, 8, 7},
    {4, 5, 7},
    {0, 1, 3}
};
```

`int b[5][3]` means **5 rows** and **3 columns**, so 5 × 3 = 15 elements. Each `{ }` inside is one row. Just like 1D arrays, both the row index and the column index start from **0**:

|  | **Column 0** | **Column 1** | **Column 2** |
|---|---|---|---|
| **Row 0** | 3 | 4 | 5 |
| **Row 1** | 5 | 4 | 3 |
| **Row 2** | 9 | 8 | 7 |
| **Row 3** | 4 | 5 | 7 |
| **Row 4** | 0 | 1 | 3 |

## Accessing an Element

To get one element we write `b[row][column]`. For `b[2][0]`, go to row 2, then column 0: the value is **9**.

<p class="code-title">access.c</p>

```c
#include <stdio.h>

int main(){

    int b[5][3] = {
        {3, 4, 5},
        {5, 4, 3},
        {9, 8, 7},
        {4, 5, 7},
        {0, 1, 3}
    };

    printf("b[2][0] = %d \n", b[2][0]);
    printf("b[0][1] = %d \n", b[0][1]);
    printf("b[4][2] = %d \n", b[4][2]);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>b[2][0] = 9&#10;b[0][1] = 4&#10;b[4][2] = 3</pre></figure>

<aside class="callout callout-key"><p class="callout-title">Row first, then column</p><div class="callout-body">

The **first** index is always the **row**. The **second** index is always the **column**.

</div></aside>

## Printing One Row and One Column

To print row 0, we need `b[0][0]`, `b[0][1]` and `b[0][2]`. The **row stays the same** and the **column changes**, so we loop over the column. To print column 2, we need `b[0][2]`, `b[1][2]`, ... `b[4][2]`. Now the **column stays the same** and the **row changes**, so we loop over the row.

<p class="code-title">rowcol.c</p>

```c
#include <stdio.h>

int main(){

    int b[5][3] = {
        {3, 4, 5},
        {5, 4, 3},
        {9, 8, 7},
        {4, 5, 7},
        {0, 1, 3}
    };

    // Row 0: the row stays 0, the column changes
    for (int col = 0; col < 3; col++){
        printf("%d ", b[0][col]);
    }
    printf("\n");

    // Column 2: the column stays 2, the row changes
    for (int row = 0; row < 5; row++){
        printf("%d ", b[row][2]);
    }
    printf("\n");

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>3 4 5&#10;5 3 7 7 3</pre></figure>

## Nested Loops: Visiting Every Element

To visit **every** element, we need both indexes to change. So we use two loops, one inside the other: the **outer loop for rows**, the **inner loop for columns**.

<p class="code-title">full.c</p>

```c
#include <stdio.h>

int main(){

    int b[5][3] = {
        {3, 4, 5},
        {5, 4, 3},
        {9, 8, 7},
        {4, 5, 7},
        {0, 1, 3}
    };

    for (int row = 0; row < 5; row++){
        for (int col = 0; col < 3; col++){
            printf("%d ", b[row][col]);
        }
        printf("\n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>3 4 5&#10;5 4 3&#10;9 8 7&#10;4 5 7&#10;0 1 3</pre></figure>

For each value of `row`, the inner loop runs completely through every column. Then `printf("\n")` moves to a new line before the next row starts:

| **row** | **col goes** | **Elements visited** | **Then** |
|---|---|---|---|
| 0 | 0, 1, 2 | `b[0][0]`, `b[0][1]`, `b[0][2]` | new line |
| 1 | 0, 1, 2 | `b[1][0]`, `b[1][1]`, `b[1][2]` | new line |
| 2 | 0, 1, 2 | `b[2][0]`, `b[2][1]`, `b[2][2]` | new line |
| ... | ... | ... | ... |

<aside class="callout callout-key"><p class="callout-title">The big idea</p><div class="callout-body">

A 2D array is **the same thing as a 1D array**, but with two indexes. Wherever we used **one loop** for a 1D array, we now use a **double loop**.

Outer loop: rows. Inner loop: columns. Inside: `x[row][col]`.

</div></aside>

## Same Operations, Double Loop

Everything we did with 1D arrays works the same way for a matrix. For each operation below, compare the 1D version with the 2D version. The line inside the loop stays (almost) the same: `x[i]` becomes `x[row][col]`, and the single loop becomes a double loop. The matrix here is `int x[3][3];`.

### Populating (taking input)

<p class="code-title">1D array</p>

```c
for (int i = 0; i < 5; i++){
    scanf("%d", &x[i]);
}
```

<p class="code-title">2D array: the same thing, with a double loop</p>

```c
for (int row = 0; row < 3; row++){
    for (int col = 0; col < 3; col++){
        scanf("%d", &x[row][col]);
    }
}
```

### Printing

<p class="code-title">1D array</p>

```c
for (int i = 0; i < 5; i++){
    printf("%d \n", x[i]);
}
```

<p class="code-title">2D array: the same thing, with a double loop</p>

```c
for (int row = 0; row < 3; row++){
    for (int col = 0; col < 3; col++){
        printf("%d\t", x[row][col]);
    }
    printf("\n");
}
```

`\t` is a tab. It spaces the numbers out so the columns line up. The `printf("\n")` after the inner loop ends each row.

### Sum of all elements

<p class="code-title">1D array</p>

```c
int sum = 0;
for (int i = 0; i < 5; i++){
    sum += x[i];
}
```

<p class="code-title">2D array: the same thing, with a double loop</p>

```c
int sum = 0;
for (int row = 0; row < 3; row++){
    for (int col = 0; col < 3; col++){
        sum += x[row][col];
    }
}
```

### Product of all elements

<p class="code-title">1D array</p>

```c
int product = 1;
for (int i = 0; i < 5; i++){
    product *= x[i];
}
```

<p class="code-title">2D array: the same thing, with a double loop</p>

```c
int product = 1;
for (int row = 0; row < 3; row++){
    for (int col = 0; col < 3; col++){
        product *= x[row][col];
    }
}
```

Same as before: the product starts at **1**, not 0, because 0 × anything = 0.

### Minimum

<p class="code-title">1D array</p>

```c
int min = x[0];
for (int i = 0; i < 5; i++){
    if (x[i] < min){
        min = x[i];
    }
}
```

<p class="code-title">2D array: the same thing, with a double loop</p>

```c
int min = x[0][0];
for (int row = 0; row < 3; row++){
    for (int col = 0; col < 3; col++){
        if (x[row][col] < min){
            min = x[row][col];
        }
    }
}
```

We assume the first element, `x[0][0]`, is the minimum, and replace it whenever we find something smaller.

### Maximum

<p class="code-title">1D array</p>

```c
int max = x[0];
for (int i = 0; i < 5; i++){
    if (x[i] > max){
        max = x[i];
    }
}
```

<p class="code-title">2D array: the same thing, with a double loop</p>

```c
int max = x[0][0];
for (int row = 0; row < 3; row++){
    for (int col = 0; col < 3; col++){
        if (x[row][col] > max){
            max = x[row][col];
        }
    }
}
```

## Putting It All Together

One program that populates a 3 × 3 matrix, prints it, and finds the sum, product, minimum and maximum:

<p class="code-title">matrix.c</p>

```c
#include <stdio.h>

int main(){

    int x[3][3];

    // Populate the matrix
    for (int row = 0; row < 3; row++){
        for (int col = 0; col < 3; col++){
            printf("x[%d][%d]: ", row, col);
            scanf("%d", &x[row][col]);
        }
    }

    // Print the matrix
    for (int row = 0; row < 3; row++){
        for (int col = 0; col < 3; col++){
            printf("%d\t", x[row][col]);
        }
        printf("\n");
    }

    // Sum
    int sum = 0;
    for (int row = 0; row < 3; row++){
        for (int col = 0; col < 3; col++){
            sum += x[row][col];
        }
    }

    // Product
    int product = 1;
    for (int row = 0; row < 3; row++){
        for (int col = 0; col < 3; col++){
            product *= x[row][col];
        }
    }

    // Minimum
    int min = x[0][0];
    for (int row = 0; row < 3; row++){
        for (int col = 0; col < 3; col++){
            if (x[row][col] < min){
                min = x[row][col];
            }
        }
    }

    // Maximum
    int max = x[0][0];
    for (int row = 0; row < 3; row++){
        for (int col = 0; col < 3; col++){
            if (x[row][col] > max){
                max = x[row][col];
            }
        }
    }

    printf("Sum = %d \n", sum);
    printf("Product = %d \n", product);
    printf("Minimum = %d \n", min);
    printf("Maximum = %d \n", max);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>x[0][0]: <kbd>2</kbd>&#10;x[0][1]: <kbd>5</kbd>&#10;x[0][2]: <kbd>1</kbd>&#10;x[1][0]: <kbd>3</kbd>&#10;x[1][1]: <kbd>1</kbd>&#10;x[1][2]: <kbd>4</kbd>&#10;x[2][0]: <kbd>6</kbd>&#10;x[2][1]: <kbd>2</kbd>&#10;x[2][2]: <kbd>1</kbd>&#10;2    5    1&#10;3    1    4&#10;6    2    1&#10;Sum = 25&#10;Product = 1440&#10;Minimum = 1&#10;Maximum = 6</pre></figure>

## Summary
| **Concept** | **One-line summary** |
|---|---|
| Variable | Holds one value at a time |
| `int x[10];` | Integer array named x with capacity 10 |
| `int x[4] = {5, 6, 2, 3};` | Creates and initializes an array |
| Index | Starts from 0. A size n array has indexes 0 to n - 1 |
| `x[i]` | The value at index i; works like a normal variable |
| Array loop | `for (int i = 0; i < n; i++)`, with `i` as the index |
| Sum | Start at 0, add each element |
| Minimum | Assume `x[0]`, replace whenever an element is smaller |
| Create | `int a[5];` | `int x[3][4];` (3 rows, 4 columns) |
| Access | `a[i]` | `x[row][col]` |
| Visit every element | one loop | double loop: outer = rows, inner = columns |
| Print | one loop | double loop, `\n` after each row |
| Sum / product | start at 0 / 1 | same |
| Min / max | assume `a[0]` | assume `x[0][0]` |

## Exercises

For every program, write the **pseudocode first**, then the code.

### Exercise 1: Product of an array
For the array `int x[5] = {4, 5, 3, 2, 9};`, find the product of all the elements using a loop.

<details class="solution"><summary>Solution</summary><div class="solution-body">

Same pattern as the sum, with one change: the product must start at **1**, not 0. Anything multiplied by 0 is 0, so starting at 0 always gives 0.

<p class="code-title">hw_product.c</p>

```c
#include <stdio.h>

int main(){

    int x[5] = {4, 5, 3, 2, 9};

    int p = 1;

    for (int i = 0; i < 5; i++){
        p *= x[i];
    }

    printf("%d \n", p);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>1080</pre></figure>

</div></details>

### Exercise 2: Maximum of an array
For the same array, find the maximum value using a loop.

<details class="solution"><summary>Solution</summary><div class="solution-body">

Same pattern as the minimum. Assume `x[0]` is the maximum, and replace `max` whenever an element is **bigger**.

<p class="code-title">hw_max.c</p>

```c
#include <stdio.h>

int main(){

    int x[5] = {4, 5, 3, 2, 9};

    int max = x[0];

    for (int i = 0; i < 5; i++){
        if (max < x[i]){
            max = x[i];
        }
    }

    printf("%d \n", max);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>9</pre></figure>

#### Max and min in one loop

Both exercises together: one loop can find the maximum and the minimum at the same time. Since `x[0]` is already in both, the loop starts from index 1.

<p class="code-title">minmax.c</p>

```c
#include <stdio.h>

int main() {

    int x[6] = {2, 3, -1, 1, 0, 9};

    // Start by assuming the first element is both minimum and maximum
    int max = x[0];
    int min = x[0];

    /*
        We start the loop from index 1 because index 0 is already stored
        in both max and min.

        Array:
        index:  0   1   2   3   4   5
        value:  2   3  -1   1   0   9
    */

    for (int i = 1; i < 6; i++) {

        // If the current value is greater than max, update max
        if (x[i] > max) {
            max = x[i];
        }

        // If the current value is smaller than min, update min
        if (x[i] < min) {
            min = x[i];
        }
    }

    printf("Maximum value = %d\n", max);
    printf("Minimum value = %d\n", min);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Maximum value = 9&#10;Minimum value = -1</pre></figure>

</div></details>

### Exercise 3
Write a C program that performs the following tasks:

1. Create a double array of size 20.

1. Populate the array by taking input from the user.

1. Find the minimum and maximum values in the array.

1. Print the minimum and maximum values.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">Pseudocode</p>

```txt
Create a double array numbers of size 20
repeat 20 times (i = 0 to 19)
    take input into numbers[i]
minimum = numbers[0], maximum = numbers[0]
repeat for i = 1 to 19
    if numbers[i] < minimum, minimum = numbers[i]
    if numbers[i] > maximum, maximum = numbers[i]
print minimum and maximum
```

<p class="code-title">ex3.c</p>

```c
#include <stdio.h>

int main() {

    double numbers[20];

    // Populate the array
    for (int i = 0; i < 20; i++) {
        printf("Enter number %d: ", i + 1);
        scanf("%lf", &numbers[i]);
    }

    // Assume first element is both minimum and maximum
    double minimum = numbers[0];
    double maximum = numbers[0];

    // Find minimum and maximum
    for (int i = 1; i < 20; i++) {

        if (numbers[i] < minimum) {
            minimum = numbers[i];
        }

        if (numbers[i] > maximum) {
            maximum = numbers[i];
        }

    }

    // Print results
    printf("\nMinimum = %.2lf\n", minimum);
    printf("Maximum = %.2lf\n", maximum);

    return 0;
}
```

For a double, scanf needs `%lf`. `%.2lf` prints 2 decimal places.

</div></details>

### Exercise 4: Array of size n
1. Take an integer n as input from the user.

1. Create a float array of size n, and populate it.

1. Print all the numbers in the array.

1. Calculate and print the minimum, maximum and sum of the array.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex4.c</p>

```c
#include <stdio.h>

int main(){

    int n;

    printf("Please input a number: ");
    scanf("%d", &n);

    // Step 1: Create the array
    float x[n];

    // Step 2: Populate the array
    for (int i = 0; i < n; i++){
        printf("Please input the number for x[%d]: ", i);
        scanf("%f", &x[i]);
    }

    // Step 3: Print the array
    printf("Array elements: \n");
    for (int i = 0; i < n; i++){
        printf("%f \n", x[i]);
    }

    // Step 4: Calculate sum, minimum and maximum
    float sum = 0;
    float min = x[0];
    float max = x[0];

    for (int i = 0; i < n; i++){

        sum += x[i];

        if (x[i] < min){
            min = x[i];
        }

        if (x[i] > max){
            max = x[i];
        }
    }

    // Step 5: Print results
    printf("Sum: %f \n", sum);
    printf("Minimum: %f \n", min);
    printf("Maximum: %f \n", max);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Please input a number: <kbd>3</kbd>&#10;Please input the number for x[0]: <kbd>2.5</kbd>&#10;Please input the number for x[1]: <kbd>-1</kbd>&#10;Please input the number for x[2]: <kbd>4</kbd>&#10;Array elements:&#10;2.500000&#10;-1.000000&#10;4.000000&#10;Sum: 5.500000&#10;Minimum: -1.000000&#10;Maximum: 4.000000</pre></figure>

`float x[n];` creates an array whose capacity is the number the user typed.

</div></details>

### Exercise 5: Adding two matrices
Create these two 2 × 3 matrices. Add them into a third matrix `sum`, and print it. To add two matrices, add the elements in the same position: `sum[row][col] = first[row][col] + second[row][col]`.

<p class="code-title">The matrices</p>

```c
first:      second:
1  2  3     10  20  30
4  5  6     40  50  60
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex5.c</p>

```c
#include <stdio.h>

int main(){

    int first[2][3] = {
        {1, 2, 3},
        {4, 5, 6}
    };

    int second[2][3] = {
        {10, 20, 30},
        {40, 50, 60}
    };

    int sum[2][3];

    // Add element by element
    for (int row = 0; row < 2; row++){
        for (int col = 0; col < 3; col++){
            sum[row][col] = first[row][col] + second[row][col];
        }
    }

    // Print the result
    for (int row = 0; row < 2; row++){
        for (int col = 0; col < 3; col++){
            printf("%d\t", sum[row][col]);
        }
        printf("\n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>11    22    33&#10;44    55    66</pre></figure>

Same double loop as always. The only new line is `sum[row][col] = first[row][col] + second[row][col];`, which fills one position of the new matrix.

</div></details>

### Exercise 6
1. Create a 7 × 5 float matrix.

1. Populate the matrix by taking input from the user.

1. Calculate the minimum value of the matrix.

1. Print the minimum value, and its row index and column index.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex6.c</p>

```c
#include <stdio.h>

int main(){

    float matrix[7][5];

    // Taking input into the matrix: 7 rows, 5 columns
    for (int row = 0; row < 7; row++){
        for (int col = 0; col < 5; col++){
            printf("Enter value for matrix[%d][%d]: ", row, col);
            scanf("%f", &matrix[row][col]);
        }
    }

    // Assume the first element is the minimum
    float min = matrix[0][0];
    int min_row = 0;
    int min_col = 0;

    // Check all elements of the matrix
    for (int row = 0; row < 7; row++){
        for (int col = 0; col < 5; col++){
            if (matrix[row][col] < min){
                min = matrix[row][col];
                min_row = row;
                min_col = col;
            }
        }
    }

    printf("The minimum value is: %.2f \n", min);
    printf("The row index of the minimum value is: %d \n", min_row);
    printf("The column index of the minimum value is: %d \n", min_col);

    return 0;
}
```

Besides `min`, we also remember **where** we found it. Every time `min` is replaced, `min_row` and `min_col` are updated to the current `row` and `col`.

</div></details>

### Exercise 7: Main diagonal of a matrix
1. Create an integer 2D array of size 5 × 5.

1. Take 25 integer inputs from the user and populate the entire matrix.

1. Print the complete matrix.

1. Print all the elements on the **main diagonal**.

|  | **Col 0** | **Col 1** | **Col 2** | **Col 3** | **Col 4** |
|---|---|---|---|---|---|
| **Row 0** | **10** | 2 | 3 | 4 | 5 |
| **Row 1** | 6 | **20** | 8 | 9 | 10 |
| **Row 2** | 11 | 12 | **30** | 14 | 15 |
| **Row 3** | 16 | 17 | 18 | **40** | 20 |
| **Row 4** | 21 | 22 | 23 | 24 | **50** |

For this matrix the main diagonal is 10 20 30 40 50. **Hint:** look at the indexes of the diagonal elements: `[0][0]`, `[1][1]`, `[2][2]`, `[3][3]`, `[4][4]`.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex7.c</p>

```c
#include <stdio.h>

int main(){

    int matrix[5][5];

    // Step 1: Populate the matrix
    for (int row = 0; row < 5; row++){
        for (int col = 0; col < 5; col++){
            printf("Enter matrix[%d][%d]: ", row, col);
            scanf("%d", &matrix[row][col]);
        }
    }

    // Step 2: Print the matrix
    printf("Matrix: \n");
    for (int row = 0; row < 5; row++){
        for (int col = 0; col < 5; col++){
            printf("%d\t", matrix[row][col]);
        }
        printf("\n");
    }

    // Step 3: Print the main diagonal (row == col)
    printf("Main Diagonal: \n");
    for (int row = 0; row < 5; row++){
        for (int col = 0; col < 5; col++){
            if (row == col){
                printf("%d ", matrix[row][col]);
            }
        }
    }
    printf("\n");

    return 0;
}
```

On the main diagonal, the **row index equals the column index**. So while visiting every element, `if (row == col)` picks out exactly the diagonal elements. For the example matrix it prints 10 20 30 40 50.

</div></details>

### Exercise 8
Create an integer matrix of size 4 × 5. Populate the matrix and print its diagonal elements.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex8.c</p>

```c
#include <stdio.h>

int main(){

    int mat[4][5];

    printf("Please input the matrix elements: \n");
    for (int j = 0; j < 4; j++){
        for (int i = 0; i < 5; i++){
            printf("mat[%d][%d]: ", j, i);
            scanf("%d", &mat[j][i]);
        }
    }

    for (int j = 0; j < 4; j++){
        for (int i = 0; i < 5; i++){
            if (i == j){
                printf("%d \n", mat[j][i]);
            }
        }
    }

    return 0;
}
```

Same idea as Exercise 7: print when the row index equals the column index. Here `j` is the row and `i` is the column. The matrix has 4 rows, so there are only 4 diagonal elements: `mat[0][0]`, `mat[1][1]`, `mat[2][2]` and `mat[3][3]`.

</div></details>
