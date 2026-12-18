+++
title = "Memory, Addresses and Pointers"
description = "RAM as memory units, hexadecimal addresses, how arrays sit in memory, finding element addresses, and pointers."
weight = 10

[extra]
number = 10
+++

## RAM Is Made of Memory Units

When we create a variable, it is stored in **RAM**. We can imagine RAM as a huge collection of small boxes. Each box is called a **memory unit**, and in our model **one memory unit = one byte** (a byte is the smallest piece of memory that has an address).

<figure class="figure"><img src="/images/pl1-c/lecture3_memory_notes-f534fcce9c7040173b01f2e2c1e520834fd86237.png" alt="RAM as a column of memory units. Each one is 1 byte and has its own address." loading="lazy"><figcaption>RAM as a column of memory units. Each one is 1 byte and has its own address.</figcaption></figure>

Every memory unit has its own **address**. Think of the address as the house number of that box. No two memory units have the same address.

## Reading Addresses

Addresses are written in **hexadecimal**, which is why they start with `0x`. Hexadecimal digits go 0 to 9 and then A to F. So after 9, instead of going to 10, we continue with A, B, C, D, E, F. Only after F do we move to the next number: 0x49, 0x4A, ..., 0x4F, then 0x50.

<p class="code-title">Counting up from 0x48</p>

```c
0x48  0x49  0x4A  0x4B  0x4C  0x4D  0x4E  0x4F  0x50  0x51
```

<aside class="callout callout-key"><p class="callout-title">Adding to an address</p><div class="callout-body">

When you need to add a small number to an address, just **count forward** that many steps.

`0x40 + 4 = 0x44`, `0x48 + 4 = 0x4C`, `0x4C + 4 = 0x50`.

</div></aside>

## How Many Memory Units Does a Variable Take?

Different data types need different amounts of memory. We can ask C with `sizeof`:

<p class="code-title">sizes.c</p>

```c
#include <stdio.h>

int main(){

    int a = sizeof(char);
    int b = sizeof(int);
    int c = sizeof(double);

    printf("Size of char  : %d byte \n", a);
    printf("Size of int   : %d bytes \n", b);
    printf("Size of double: %d bytes \n", c);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Size of char  : 1 byte&#10;Size of int   : 4 bytes&#10;Size of double: 8 bytes</pre></figure>

So a `char` takes 1 memory unit, an `int` takes 4 and a `double` takes 8.

<figure class="figure"><img src="/images/pl1-c/lecture3_memory_notes-6cf6161fc34189d5b4287d325e96868beebf5f87.png" alt="A char takes 1 byte, an int 4 bytes and a double 8 bytes. The address of each is its first byte." loading="lazy"><figcaption>A char takes 1 byte, an int 4 bytes and a double 8 bytes. The address of each is its first byte.</figcaption></figure>

<aside class="callout callout-key"><p class="callout-title">Address of a variable</p><div class="callout-body">

A variable can take several memory units, but its address is always the address of its **first** byte.

`x` above takes 0x50 to 0x53, and its address is **0x50**.

</div></aside>

## Value and Address

Every variable has two things: a **value** and an **address**.

| **We write** | **We get** | **For int x = 10; at 0x50** |
|---|---|---|
| `x` | the value of x | 10 |
| `&x` | the address of x | 0x50 |

You have already used `&` in scanf. `scanf("%d", &x);` gives scanf the **address** of x, so it knows where in RAM to put the number you type.

To print an address, we use the placeholder `%p`:

<p class="code-title">address.c</p>

```c
#include <stdio.h>

int main(){

    int x = 10;

    printf("Value of x  : %d \n", x);
    printf("Address of x: %p \n", &x);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output: the same program run twice</span></figcaption><pre>Value of x  : 10&#10;Address of x: 0x7ffe62a4fdb4&#10;&#10;Value of x  : 10&#10;Address of x: 0x7ffe5acc8ef4</pre></figure>

Notice the address is different each time. **We do not choose where a variable goes in RAM. The operating system (OS) decides**, every time the program runs. Real addresses are also very long, so in these notes we use short made-up addresses like 0x40 to keep things simple.

## Arrays Are Stored Side by Side

The elements of an array are stored **contiguously**, which means side by side: one after another in RAM, with no gaps. The OS decides where the **first** element goes, and the rest follow right after it.

<p class="code-title">The array</p>

```c
int numbers[5] = {10, 20, 30, 40, 50};
```

Each `int` needs 4 bytes, so 5 elements need 5 × 4 = **20 bytes**. If `numbers[0]` starts at 0x40:

<figure class="figure"><img src="/images/pl1-c/lecture3_memory_notes-51098dcdb5121822fa2335ba40451d3b02a722dc.png" alt="An int array in RAM. Each element is a block of 4 memory units." loading="lazy"><figcaption>An int array in RAM. Each element is a block of 4 memory units.</figcaption></figure>

| **Element** | **Value** | **Occupies** | **Address (first byte)** |
|---|---|---|---|
| `numbers[0]` | 10 | 0x40 to 0x43 | **0x40** |
| `numbers[1]` | 20 | 0x44 to 0x47 | **0x44** |
| `numbers[2]` | 30 | 0x48 to 0x4B | **0x48** |
| `numbers[3]` | 40 | 0x4C to 0x4F | **0x4C** |
| `numbers[4]` | 50 | 0x50 to 0x53 | **0x50** |

<aside class="callout callout-warn"><p class="callout-title">Common mistake</p><div class="callout-body">

The memory **units** are consecutive, but each **element** is a block of 4 of them.

So for an int array, `&numbers[1]` is **0x44**, not 0x41. The addresses go up by the size of the type.

</div></aside>

## Finding the Address of an Element

Since the elements are back to back, we can work out the address of any element from the address of the first one:

<aside class="callout callout-key"><p class="callout-title">Formula</p><div class="callout-body">

**Address of array[i] = address of array[0] + (i × size of one element)**

</div></aside>

### Example 1

`&numbers[0]` is 0x40. Find the address of the **third** element.

Be careful: the third element is `numbers[2]`, because indexes start from 0. So we move 2 integers forward:

<p class="code-title">Rough work</p>

```c
&numbers[2] = 0x40 + (2 × 4)
            = 0x40 + 8
            = 0x48
```

### Example 2

Find `&numbers[3]`:

<p class="code-title">Rough work</p>

```c
&numbers[3] = 0x40 + (3 × 4)
            = 0x40 + 12
            = 0x4C
```

Counting forward 12 steps from 0x40: 41, 42, ..., 49, 4A, 4B, **4C**.

### Other types

The same formula works for any array. Only the size changes:

| **Array (first element at 0x40)** | **Size of one element** | **Address of element [3]** |
|---|---|---|
| `char a[5];` | 1 | 0x40 + 3 × 1 = **0x43** |
| `int b[5];` | 4 | 0x40 + 3 × 4 = **0x4C** |
| `double c[5];` | 8 | 0x40 + 3 × 8 = **0x58** |

## Seeing It in C

We can print the address of every element with a loop. `&numbers[i]` is the address of element i:

<p class="code-title">arr_addr.c</p>

```c
#include <stdio.h>

int main(){

    int numbers[5] = {10, 20, 30, 40, 50};

    for (int i = 0; i < 5; i++){
        printf("numbers[%d] = %d, address: %p \n", i, numbers[i], &numbers[i]);
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>numbers[0] = 10, address: 0x7ffcb7cf1340&#10;numbers[1] = 20, address: 0x7ffcb7cf1344&#10;numbers[2] = 30, address: 0x7ffcb7cf1348&#10;numbers[3] = 40, address: 0x7ffcb7cf134c&#10;numbers[4] = 50, address: 0x7ffcb7cf1350</pre></figure>

Look at the last two digits of each address: 40, 44, 48, 4c, 50. They go up by exactly **4**, the size of an int. (C prints hexadecimal letters in lowercase, so 0c is the same as 0C.) The full address will be different on your computer, because the OS decides where the array goes, but the gap of 4 is always the same.

## Pointers and Dereferencing

We have seen that `&x` gives the address of `x`. We can also store that address in a variable. A variable that stores an address is called a **pointer**.

<p class="code-title">Creating a pointer</p>

```c
int *p;
```

`int *p;` creates a pointer named `p`. The `int *` means **p can store the address of an int only**. It cannot store a normal number like 10, and it cannot store the address of a double or a char.

Now store the address of `x` inside `p`:

<p class="code-title">Storing an address in a pointer</p>

```c
int x = 10;
int *p;
p = &x;
```

`p = &x;` means: store the address of x inside p. We say **p points to x**. Remember, `p` is also a variable, so it is stored somewhere in RAM and has its **own** address. Suppose `x` is at 0x40 and `p` is at 0x90:

<figure class="figure"><img src="/images/pl1-c/lecture3_memory_notes-927a604f6446c04d2d924b7cf4256b5c16effcee.png" alt="p is stored at 0x90 and holds 0x40, the address of x." loading="lazy"><figcaption>p is stored at 0x90 and holds 0x40, the address of x.</figcaption></figure>

To get the value that `p` points to, we put `*` in front of it. `*p` means: **go to the address stored in p, and get the value there**. This is called **dereferencing**.

| **Expression** | **Meaning** | **Value** |
|---|---|---|
| `x` | The value of x | 10 |
| `&x` | The address of x | 0x40 |
| `p` | The value stored in p, which is the address of x | 0x40 |
| `&p` | The address of p itself | 0x90 |
| `*p` | Go to the address in p (0x40) and get the value there | 10 |
| `*x` | Not allowed: x holds 10, which is not an address | **Error** |

Now in C. We use `%d` for values and `%p` for addresses:

<p class="code-title">pointer.c</p>

```c
#include <stdio.h>

int main(){

    int x = 10;

    int *p;   // p can store the address of an int
    p = &x;   // store the address of x inside p

    printf("x  = %d \n", x);
    printf("&x = %p \n", &x);
    printf("p  = %p \n", p);
    printf("&p = %p \n", &p);
    printf("*p = %d \n", *p);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>x  = 10&#10;&amp;x = 0x7fff5d4f331c&#10;p  = 0x7fff5d4f331c&#10;&amp;p = 0x7fff5d4f3320&#10;*p = 10</pre></figure>

Notice that `x` and `*p` print the same value, and `&x` and `p` print the same address. `&p` is a different address, because `p` is a separate variable with its own place in RAM.

`*x` does not work, because `*` only works on a pointer. `x` is a normal int, so the program does not even compile:

<p class="code-title">Trying *x</p>

```c
int x = 10;
printf("*x = %d \n", *x);
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Compiler error</span></figcaption><pre>error: invalid type argument of unary '*' (have 'int')</pre></figure>

<aside class="callout callout-key"><p class="callout-title">Easy way to remember</p><div class="callout-body">

`&` means **address of**.

`*` (on a pointer) means **value at the address**.

</div></aside>

## Summary

| **Concept** | **One-line summary** |
|---|---|
| Memory unit | 1 byte of RAM; every unit has its own address |
| `0x...` | Addresses are hexadecimal: 0 to 9, then A to F |
| `sizeof` | char = 1, int = 4, double = 8 bytes |
| `x` / `&x` | Value of x / address of x |
| `%p` | Placeholder to print an address |
| Who picks the address? | The OS, every time the program runs |
| Address of a variable | The address of its first byte |
| Arrays | Stored contiguously, one element after another |
| Formula | `&a[i]` = `&a[0]` + i × size of one element |
| `int *p;` | A pointer: can store the address of an int only |
| `p = &x;` | Store the address of x in p (p points to x) |
| `*p` | Dereferencing: the value at the address stored in p |
| `*x` | Error: `*` only works on a pointer |

## Exercises

Show all rough work.

### Exercise 1
`int a[6];` starts at address 0x20. What is the address of `a[3]`?

### Exercise 2
For `int arr[8];`, `&arr[0]` is 0x100. What is the address of the **fifth** element?

### Exercise 3
`char name[10];` starts at 0x50. What is the address of `name[7]`?

### Exercise 4
`double d[4];` starts at 0x80. Write the address of every element.

### Exercise 5
For `int x[5];`, `&x[2]` is 0x48. What is `&x[0]`?

### Exercise 6
`int arr[10];` starts at 0x30. (a) How many bytes does the whole array take? (b) What is the address of the **last** element?

### Exercise 7
`int a[5];` starts at 0x40. Which element starts at address 0x4C?

### Exercise 8
True or false: in an int array, if `&a[0]` is 0x40, then `&a[1]` is 0x41.

### Exercise 9
Write a program that creates `double d[4] = {1.5, 2.5, 3.5, 4.5};` and prints the value and address of each element using a loop. By how much does the address go up each time? Then do the same for `char name[5] = "AIUB";`.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex_double.c</p>

```c
#include <stdio.h>

int main(){

    double d[4] = {1.5, 2.5, 3.5, 4.5};

    for (int i = 0; i < 4; i++){
        printf("d[%d] = %.1f, address: %p \n", i, d[i], &d[i]);
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>d[0] = 1.5, address: 0x7ffcc69f5d60&#10;d[1] = 2.5, address: 0x7ffcc69f5d68&#10;d[2] = 3.5, address: 0x7ffcc69f5d70&#10;d[3] = 4.5, address: 0x7ffcc69f5d78</pre></figure>

The last digits go 60, 68, 70, 78: up by **8** each time, the size of a double. (After 68 comes 69, 6a, ..., 6f, 70, which is 8 steps.)

<p class="code-title">ex_char.c</p>

```c
#include <stdio.h>

int main(){

    char name[5] = "AIUB";

    for (int i = 0; i < 5; i++){
        printf("name[%d] address: %p \n", i, &name[i]);
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>name[0] address: 0x7ffcb9763243&#10;name[1] address: 0x7ffcb9763244&#10;name[2] address: 0x7ffcb9763245&#10;name[3] address: 0x7ffcb9763246&#10;name[4] address: 0x7ffcb9763247</pre></figure>

For the char array the address goes up by **1** each time, the size of a char. Remember the 5th position holds `'\0'`.

</div></details>

### Exercise 10

<p class="code-title">Code</p>

```c
int a = 25;
int *q;
q = &a;
```

Suppose `a` is stored at 0x60 and `q` at 0xA0. Write the value of `a`, `&a`, `q`, `&q` and `*q`.

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **Expression** | **Value** | **Why** |
|---|---|---|
| `a` | **25** | The value of a |
| `&a` | **0x60** | The address of a |
| `q` | **0x60** | q stores the address of a |
| `&q` | **0xA0** | The address of q itself |
| `*q` | **25** | Go to 0x60 and get the value there |

</div></details>

### Exercise 11

<p class="code-title">Code</p>

```c
int y = 7;
int *r;
r = &y;
printf("%d \n", *r);
printf("%d \n", *y);
```

One of these lines causes an error. Which one, and why? What does the other printf print?

<details class="solution"><summary>Solution</summary><div class="solution-body">

`printf("%d \n", *y);` causes the error. `y` is a normal int holding 7, not an address, so `*` cannot be used on it. Without that line, `printf("%d \n", *r);` prints **7**, because r points to y.

</div></details>
