+++
title = "Functions"
description = "The function design recipe (input, name, output), void functions, and calling functions from main."
weight = 11

[extra]
number = 11
+++

## What Is a Function?

A function is a reusable block of code that does **one job**. Think of it like a machine: we give it input, it does the job, and it gives us output.

<p class="code-title">A function is a machine</p>

```c
INPUT  --->  FUNCTION  --->  OUTPUT
```

We have already been using functions: `printf`, `scanf`, `strlen`, `strcat`. Someone else wrote them, and we just call them whenever we need that job done. Now we write our own.

## The Function Design Recipe

When you are told to make a function, follow these three steps **before** writing any code:

1. **Input:** what variables do we need to get this job done? Make a variable for each one. Together they are the **input list**. If the function needs nothing, the input list is empty: `()`.

1. **Name:** come up with a name that says what the job is, like `sum` or `print_array`. The naming rules are the same as for variables.

1. **Output (return type):** what does the function give back? If it calculates an answer, the return type is the type of that answer (`int`, `float`, `double`, `char`...). If the job is to **print** something, nothing comes back, and the return type is **void**.

Then we put the three together. Inside the curly brackets we do the job, and `return` gives the output back:

<p class="code-title">General structure</p>

```c
return_type function_name(input list){
    // do the job
    return output;
}
```

### Example: add two integers

| **Recipe** |  |
|---|---|
| 1. Input | To add, we need two integers: `int a, int b` |
| 2. Name | `add` |
| 3. Output (return type) | The answer of int + int is an int: `int` |

<p class="code-title">The function</p>

```c
int add(int a, int b){
    return a + b;
}
```

<aside class="callout callout-key"><p class="callout-title">Return type</p><div class="callout-body">

The function **calculates** an answer: the return type is the type of the answer.

The function only **prints**: the return type is `void`, and there is no `return` value.

</div></aside>

## Drilling the Recipe

Practise the recipe on several jobs. Every time: input first, then name, then output.

### Sum of three integers

| **Recipe** |  |
|---|---|
| 1. Input | `int a, int b, int c` |
| 2. Name | `sum` |
| 3. Output (return type) | The sum of integers is an integer: `int` |

<p class="code-title">The function</p>

```c
int sum(int a, int b, int c){
    return a + b + c;
}
```

### Product of two floats

| **Recipe** |  |
|---|---|
| 1. Input | `float a, float b` |
| 2. Name | `product` |
| 3. Output (return type) | float × float is a float: `float` |

<p class="code-title">The function</p>

```c
float product(float a, float b){
    return a * b;
}
```

### Print "Hello World" five times

| **Recipe** |  |
|---|---|
| 1. Input | Nothing: the job is always the same. Input list `()` |
| 2. Name | `print_hello_five_times` |
| 3. Output (return type) | It only prints: `void` |

<p class="code-title">The function</p>

```c
void print_hello_five_times(){
    printf("Hello World \n");
    printf("Hello World \n");
    printf("Hello World \n");
    printf("Hello World \n");
    printf("Hello World \n");
}
```

### Print "Hello World" n times

| **Recipe** |  |
|---|---|
| 1. Input | To repeat n times, we need n: `int n` |
| 2. Name | `print_hello` |
| 3. Output (return type) | It only prints: `void` |

<p class="code-title">The function</p>

```c
void print_hello(int n){
    for (int i = 0; i < n; i++){
        printf("Hello World \n");
    }
}
```

### Print a float array

| **Recipe** |  |
|---|---|
| 1. Input | To print an array, we need the array **and its size** (to know when the loop stops): `int size, float arr[size]` |
| 2. Name | `print_array` |
| 3. Output (return type) | It only prints: `void` |

<p class="code-title">The function</p>

```c
void print_array(int size, float arr[size]){
    for (int i = 0; i < size; i++){
        printf("%.2f ", arr[i]);
    }
    printf("\n");
}
```

Notice `size` comes **before** the array in the input list, because the array uses it: `arr[size]`.

### Sum of a double array

| **Recipe** |  |
|---|---|
| 1. Input | `int size, double arr[size]` |
| 2. Name | `sum_array` |
| 3. Output (return type) | Adding doubles gives a double: `double` |

<p class="code-title">The function</p>

```c
double sum_array(int size, double arr[size]){
    double total = 0;

    for (int i = 0; i < size; i++){
        total += arr[i];
    }

    return total;
}
```

### Print a float matrix

| **Recipe** |  |
|---|---|
| 1. Input | The matrix and both its sizes: `int row, int col, float mat[row][col]` |
| 2. Name | `print_matrix` |
| 3. Output (return type) | It only prints: `void` |

<p class="code-title">The function</p>

```c
void print_matrix(int row, int col, float mat[row][col]){
    for (int i = 0; i < row; i++){
        for (int j = 0; j < col; j++){
            printf("%.2f ", mat[i][j]);
        }
        printf("\n");
    }
}
```

### Sum of a float matrix

| **Recipe** |  |
|---|---|
| 1. Input | `int row, int col, float mat[row][col]` |
| 2. Name | `sum_matrix` |
| 3. Output (return type) | Adding floats gives a float: `float` |

<p class="code-title">The function</p>

```c
float sum_matrix(int row, int col, float mat[row][col]){
    float total = 0;

    for (int i = 0; i < row; i++){
        for (int j = 0; j < col; j++){
            total += mat[i][j];
        }
    }

    return total;
}
```

### All eight recipes at a glance

| **Job** | **1. Input** | **2. Name** | **3. Output** |
|---|---|---|---|
| Sum of 3 ints | `int a, int b, int c` | `sum` | `int` |
| Product of 2 floats | `float a, float b` | `product` | `float` |
| Print Hello 5 times | none `()` | `print_hello_five_times` | `void` |
| Print Hello n times | `int n` | `print_hello` | `void` |
| Print a float array | `int size, float arr[size]` | `print_array` | `void` |
| Sum of a double array | `int size, double arr[size]` | `sum_array` | `double` |
| Print a float matrix | `int row, int col, float mat[row][col]` | `print_matrix` | `void` |
| Sum of a float matrix | `int row, int col, float mat[row][col]` | `sum_matrix` | `float` |

Every "print" job is `void`. Every "calculate" job returns the type of its answer.

## Calling a Function

A function does nothing on its own. It runs only when we **call** it. We write our functions **above main**. Then, inside main, whenever we need a job like that done, we just call the function: its name, and the values for its inputs in brackets, in the **same order** as the input list.

- The names in main do not have to match the input names. `add(p, q)` sends the value of p into `a` and the value of q into `b`.

- To send an array or matrix, write just its name, without square brackets: `print_array(x, arr);`.

How we call it depends on the return type.

### Calling a function that returns a value

The function sends an answer back. We **store it in a variable** of the same type, so we can use it later:

<p class="code-title">Calling add</p>

```c
int r = add(3, 4);   // r is now 7
```

If we just write `add(3, 4);` on its own line, the 7 comes back but nothing catches it, so it is lost.

### Calling a void function

The function does its job (printing) and sends nothing back. So we **just call it on its own line**:

<p class="code-title">Calling a void function</p>

```c
print_sum(3, 4);
```

There is nothing to store. Writing `int r = print_sum(3, 4);` is an error.

#### Both in one program

<p class="code-title">add_vs_print.c</p>

```c
#include <stdio.h>

int add(int a, int b){
    return a + b;
}

void print_sum(int a, int b){
    int s = a + b;
    printf("Sum = %d \n", s);
}

int main(){

    // add returns a value, so we store it in a variable
    int r = add(3, 4);
    printf("r = %d \n", r);

    // print_sum returns nothing (void), so we just call it
    print_sum(3, 4);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>r = 7&#10;Sum = 7</pre></figure>

|  | **Returns a value (int, float, ...)** | **void** |
|---|---|---|
| Its job | Calculates an answer | Prints something |
| Has `return value;` | Yes | No |
| How to call it | `int r = add(3, 4);` | `print_sum(3, 4);` |

## Example: Printing an Array Three Times

Write a function to print a float array. In main: take an integer x as input, create a float array of size x, populate it, and print it three times.

Without a function, we would write the printing loop **three** times. With a function, we write the loop **once** and call it three times:

<p class="code-title">print3.c</p>

```c
#include <stdio.h>

void print_array(int size, float arr[size]){
    for (int i = 0; i < size; i++){
        printf("%.2f ", arr[i]);
    }
    printf("\n");
}

int main(){

    // Take array size as input
    int x;
    printf("Enter array size: ");
    scanf("%d", &x);

    // Create the array
    float arr[x];

    // Populate the array
    for (int i = 0; i < x; i++){
        printf("arr[%d]: ", i);
        scanf("%f", &arr[i]);
    }

    // Call the function three times
    print_array(x, arr);
    print_array(x, arr);
    print_array(x, arr);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter array size: <kbd>3</kbd>&#10;arr[0]: <kbd>1.5</kbd>&#10;arr[1]: <kbd>2</kbd>&#10;arr[2]: <kbd>3.25</kbd>&#10;1.50 2.00 3.25&#10;1.50 2.00 3.25&#10;1.50 2.00 3.25</pre></figure>

## Example: Sum of a Matrix

Write a function to calculate the sum of all values in a float matrix. In main: take m and n as input, create an m × n float matrix, populate it, call the function and print the result.

<p class="code-title">summatrix.c</p>

```c
#include <stdio.h>

float sum_matrix(int row, int col, float mat[row][col]){
    float sum = 0;

    for (int i = 0; i < row; i++){
        for (int j = 0; j < col; j++){
            sum += mat[i][j];
        }
    }

    return sum;
}

int main(){

    // Take matrix size as input
    int m, n;
    printf("Enter number of rows and columns: ");
    scanf("%d %d", &m, &n);

    // Create the matrix
    float mat[m][n];

    // Populate the matrix
    printf("Enter the matrix values: \n");
    for (int i = 0; i < m; i++){
        for (int j = 0; j < n; j++){
            scanf("%f", &mat[i][j]);
        }
    }

    // Calculate the sum using our function
    float sum = sum_matrix(m, n, mat);

    // Print the result
    printf("Sum of the matrix = %.2f \n", sum);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter number of rows and columns: <kbd>2 3</kbd>&#10;Enter the matrix values:&#10;<kbd>1.5 2.0 3.5</kbd>&#10;<kbd>4.0 5.0 6.0</kbd>&#10;Sum of the matrix = 22.00</pre></figure>

`sum_matrix` returns a float, so we store its answer: `float sum = sum_matrix(m, n, mat);`. Then we print `sum`.

## Example: Both Kinds of Call

Write a function to calculate the sum of a double array. In main: take x as input, create and populate a double array of size x, calculate the sum with the function, print "Hello World" x times, and print the sum.

We already have a function for the "Hello World" job (`print_hello` from Drilling the Recipe), so we just call it:

<p class="code-title">sumarray.c</p>

```c
#include <stdio.h>

double sum_array(int size, double arr[size]){
    double sum = 0;

    for (int i = 0; i < size; i++){
        sum += arr[i];
    }

    return sum;
}

void print_hello(int n){
    for (int i = 0; i < n; i++){
        printf("Hello World \n");
    }
}

int main(){

    // Take array size as input
    int x;
    printf("Enter array size: ");
    scanf("%d", &x);

    // Create and populate the array
    double arr[x];
    printf("Enter the values: \n");
    for (int i = 0; i < x; i++){
        scanf("%lf", &arr[i]);
    }

    // Calculate the sum of the array: returns a value, so store it
    double sum = sum_array(x, arr);

    // Print Hello World x times: void, so just call it
    print_hello(x);

    // Print the sum
    printf("Sum = %.2lf \n", sum);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter array size: <kbd>4</kbd>&#10;Enter the values:&#10;<kbd>1.5 2.5 3.0 4.0</kbd>&#10;Hello World&#10;Hello World&#10;Hello World&#10;Hello World&#10;Sum = 11.00</pre></figure>

`sum_array` returns a double, so its answer is stored. `print_hello` is void, so it is called on its own line.

## Common Mistakes

### Mistake 1: returning the answer from main instead of printing it

<p class="code-title">wrong_return.c</p>

```c
#include <stdio.h>

int calculate_bigger(int a, int b){
    if (a > b){
        return a;
    }
    else{
        return b;
    }
}

int main(){
    int x, y;
    scanf("%d %d", &x, &y);

    int res = calculate_bigger(x, y);

    return res;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre><kbd>7 12</kbd></pre></figure>

**Nothing is printed.** `return res;` inside **main** does not print anything: it ends the program. The function's answer was stored in `res`, but we never printed it. Fix: `printf("%d \n", res);`, then `return 0;`.

### Mistake 2: calculating the answer but never printing it

<p class="code-title">End of main</p>

```c
int minimum = find_min(m, n, myMat);

return 0;
```

The minimum is calculated and stored in `minimum`, but there is no printf, so the user sees nothing. Calling the function gets the answer; you still have to print it.

### Mistake 3: starting the minimum at 0

<p class="code-title">wrong_min.c</p>

```c
#include <stdio.h>

int find_min(int row, int col, int mat[row][col]){
    int min = 0;

    for (int j = 0; j < row; j++){
        for (int i = 0; i < col; i++){
            if (min > mat[j][i]){
                min = mat[j][i];
            }
        }
    }

    return min;
}

int main(){
    int m, n;
    scanf("%d %d", &m, &n);

    int mat[m][n];

    for (int j = 0; j < m; j++){
        for (int i = 0; i < n; i++){
            scanf("%d", &mat[j][i]);
        }
    }

    int minimum = find_min(m, n, mat);

    printf("The minimum value is %d \n", minimum);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre><kbd>2 2</kbd>&#10;<kbd>3 5</kbd>&#10;<kbd>2 8</kbd>&#10;The minimum value is 0</pre></figure>

The smallest value is 2, but the program prints **0**. `min` started at 0, and no element is smaller than 0, so it never changed. Just like the 1D and 2D minimum, we must assume the **first element** is the minimum: `int min = mat[0][0];`.

## Summary

| **Concept** | **One-line summary** |
|---|---|
| Function | A reusable block of code that does one job |
| Recipe step 1: Input | The variables needed to do the job (the input list) |
| Recipe step 2: Name | A name that says what the job is |
| Recipe step 3: Output | The type of the answer; `void` if it only prints |
| Arrays as input | `int size, float arr[size]`: size first |
| Matrices as input | `int row, int col, float mat[row][col]` |
| Where | Write functions above main |
| Calling (returns a value) | Store it: `int r = add(3, 4);` |
| Calling (void) | On its own line: `print_array(x, arr);` |
| Passing an array | Just its name, no `[ ]` |

## Exercises

### Exercise 1: Recipe practice
For each job, write only the recipe: the input list, a name and the return type. No code yet.

1. Calculate the average of three floats.

1. Print "AIUB" n times.

1. Find the maximum value of an int array.

1. Print an int matrix.

1. Calculate the product of all values in a double matrix.

1. Take an int and print "Even" or "Odd".

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Job** | **1. Input** | **2. Name** | **3. Output** |
|---|---|---|---|
| Average of three floats | `float a, float b, float c` | `average` | `float` |
| Print "AIUB" n times | `int n` | `print_aiub` | `void` |
| Maximum of an int array | `int size, int arr[size]` | `find_max` | `int` |
| Print an int matrix | `int row, int col, int mat[row][col]` | `print_matrix` | `void` |
| Product of a double matrix | `int row, int col, double mat[row][col]` | `product_matrix` | `double` |
| Print "Even" or "Odd" | `int n` | `print_even_odd` | `void` |

Any sensible name is fine. The last one is `void` because the job is to **print**, even though it checks a condition.

</div></details>

### Exercise 2
Write a function that calculates and returns the greater of two numbers. In main: take two integers as input from the user, calculate the bigger number using the function, and print it.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex2.c</p>

```c
#include <stdio.h>

/*
    Input: int a, int b
    Name: find_greater
    Output/Return Type: int
*/
int find_greater(int a, int b){
    if (a > b){
        return a;
    }
    else{
        return b;
    }
}

int main(){
    int p, q;
    printf("Enter two numbers: ");
    scanf("%d %d", &p, &q);

    int result = find_greater(p, q);

    printf("The greater number is %d \n", result);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter two numbers: <kbd>7 12</kbd>&#10;The greater number is 12</pre></figure>

</div></details>

### Exercise 3
Write a function that calculates the minimum value of a matrix. In main: take two integers m and n as input from the user, create a matrix of size m × n, populate it, calculate the minimum value using your function, and print it.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex3.c</p>

```c
#include <stdio.h>

/*
    Input: int row, int col, int matrix[row][col]
    Name: find_min
    Output/Return Type: int
*/
int find_min(int row, int col, int matrix[row][col]){
    int min = matrix[0][0];

    for (int j = 0; j < row; j++){
        for (int i = 0; i < col; i++){
            if (min > matrix[j][i]){
                min = matrix[j][i];
            }
        }
    }

    return min;
}

int main(){
    int m, n;
    printf("Enter number of rows and columns: ");
    scanf("%d %d", &m, &n);

    int myMat[m][n];

    printf("Enter the matrix values: \n");
    for (int j = 0; j < m; j++){
        for (int i = 0; i < n; i++){
            scanf("%d", &myMat[j][i]);
        }
    }

    int minimum = find_min(m, n, myMat);

    printf("The minimum value is %d \n", minimum);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter number of rows and columns: <kbd>2 2</kbd>&#10;Enter the matrix values:&#10;<kbd>3 5</kbd>&#10;<kbd>2 8</kbd>&#10;The minimum value is 2</pre></figure>

Compare with Mistake 3: here `min` starts at `matrix[0][0]`, so the answer is 2, not 0.

</div></details>
