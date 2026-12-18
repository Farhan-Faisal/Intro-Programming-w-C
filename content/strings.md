+++
title = "Strings"
description = "Character arrays, the string termination character, capacity vs length, string input, and the string library functions."
weight = 9

[extra]
number = 9
+++

## Character Arrays

In Arrays and Matrices we made `int` and `double` arrays. We can make a `char` array in exactly the same way. Each position holds one character, in single quotes:

<p class="code-title">chars.c</p>

```c
#include <stdio.h>

int main(){

    char x[4] = {'C', 'a', 't', 's'};

    char y[4];
    y[0] = 'D';
    y[1] = 'o';
    y[2] = 'g';
    y[3] = 's';

    printf("%c \n", x[0]);
    printf("%c \n", y[2]);

    return 0;
}
```

`x` is a character array with capacity 4, initialized in one line. `y` is created first, and then each position is filled one by one, just like the int arrays. Indexes still start from 0:

| **Index** | **0** | **1** | **2** | **3** |
|---|---|---|---|---|
| **Value** | 'D' | 'o' | 'g' | 's' |

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>C&#10;g</pre></figure>

## The String Termination Character: \0

There is one special character: `'\0'`. It is called the **string termination character** (also the null character). It looks like two symbols, but it is **one** character, just like `'\n'`.

We put it at the end of the characters to mark where the text ends:

<p class="code-title">string1.c</p>

```c
#include <stdio.h>

int main(){

    char name[6] = {'H', 'e', 'l', 'l', 'o', '\0'};

    printf("%s \n", name);

    return 0;
}
```

| **Index** | **0** | **1** | **2** | **3** | **4** | **5** |
|---|---|---|---|---|---|---|
| **Value** | 'H' | 'e' | 'l' | 'l' | 'o' | '\0' |

We need capacity 6 for 5 letters, because `'\0'` also takes one position. `%s` is the placeholder for a string: it prints every character from index 0 until it reaches `'\0'`.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Hello</pre></figure>

## What Is a String?

<aside class="callout callout-key"><p class="callout-title">String</p><div class="callout-body">

A character array with **at least one** `'\0'` in it is a **string**.

Because of `'\0'`, C knows where the string ends.

</div></aside>

Writing every character with commas is tiring, so we usually write the text in **double quotes**. C adds the `'\0'` at the end for us:

<p class="code-title">Two ways to write the same string</p>

```c
char name[6] = {'H', 'e', 'l', 'l', 'o', '\0'};

// is the same as

char name[6] = "Hello";
```

If we store the characters one by one, **we** must put the `'\0'` at the end:

<p class="code-title">string2.c</p>

```c
#include <stdio.h>

int main(){

    char first[100] = "Hello";

    char second[100];
    second[0] = 'W';
    second[1] = 'o';
    second[2] = 'r';
    second[3] = 'l';
    second[4] = 'd';
    second[5] = '\0';

    printf("First string : %s \n", first);
    printf("Second string: %s \n", second);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>First string : Hello&#10;Second string: World</pre></figure>

| **Code** | **String?** | **Why** |
|---|---|---|
| `char a[3] = {'a', 'b', 'c'};` | No | No `'\0'`, so it is only a character array |
| `char b[3] = {'H', 'i', '\0'};` | Yes | It has a `'\0'` |
| `char c[100] = "Hello";` | Yes | Double quotes add the `'\0'` automatically |

<aside class="callout callout-warn"><p class="callout-title">Single vs double quotes</p><div class="callout-body">

`'A'` (single quotes) is one character. `"Hello"` (double quotes) is a string.

Never print a character array without a `'\0'` using `%s`: C does not know where to stop.

</div></aside>

## Array Capacity vs String Length

These are two different numbers:

- **Capacity** (array size): how many positions the array has. It is the number in the square brackets.

- **Length** (string size): how many characters come **before the first** `'\0'`. The `'\0'` itself is not counted.

| **Code** | **Capacity** | **Length** | **Why** |
|---|---|---|---|
| `char a[100] = "Hello";` | 100 | 5 | H e l l o, then `'\0'`. The other 94 positions are unused |
| `char b[6] = "Hello";` | 6 | 5 | 5 letters + 1 position for `'\0'` |
| `char c[10] = {'H', 'i', '\0', 'B', 'y', 'e', '\0'};` | 10 | 2 | The string ends at the **first** `'\0'` |

The last one is interesting. The array has two `'\0'`s, but the string stops at the first one. So it prints only Hi:

<p class="code-title">twozeros.c</p>

```c
#include <stdio.h>

int main(){

    char a[10] = {'H', 'i', '\0', 'B', 'y', 'e', '\0'};

    printf("%s \n", a);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Hi</pre></figure>

<aside class="callout callout-key"><p class="callout-title">Rule</p><div class="callout-body">

Capacity must be at least **length + 1**, to leave room for `'\0'`.

</div></aside>

## Taking String Input

We take a string as input with `%s`. Unlike every other scanf so far, **there is no `&`** before the string name:

<p class="code-title">input.c</p>

```c
#include <stdio.h>

int main(){

    char name[100];

    printf("Enter your name: ");
    scanf("%s", name);

    printf("Hello %s! \n", name);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter your name: <kbd>Farhan</kbd>&#10;Hello Farhan!</pre></figure>

scanf with `%s` stops reading at a space. If you type Farhan Faisal, only Farhan is stored.

## Strings Are Special Arrays

Strings are special arrays. When dealing with them, **we do not need loops**. To print an int array we needed a loop, but a string prints with one printf:

<p class="code-title">intprint.c</p>

```c
#include <stdio.h>

int main(){

    int x[5] = {4, 5, 3, 2, 9};
    char name[100] = "Farhan";

    // an int array needs a loop to print
    for (int i = 0; i < 5; i++){
        printf("%d ", x[i]);
    }
    printf("\n");

    // a string prints with one printf
    printf("%s \n", name);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>4 5 3 2 9&#10;Farhan</pre></figure>

The same goes for finding the length, joining, copying and comparing. C gives us **special functions** for these in the string library. To use them, add this line at the top, under `#include <stdio.h>`:

<p class="code-title">The string library</p>

```c
#include <string.h>
```

## strlen: Length of a String

`strlen(string)` gives the **length** of the string: the number of characters before `'\0'`. The `'\0'` is **not** counted.

<p class="code-title">f_strlen.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char a[100] = "Hello";

    int length = strlen(a);

    printf("String: %s \n", a);
    printf("Length: %d \n", length);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>String: Hello&#10;Length: 5</pre></figure>

"Hello" is H e l l o, then `'\0'`, so the length is 5. Notice that strlen gives the length, not the capacity: `a` has capacity 100.

## strcat: Joining Two Strings

`strcat(destination, source)` joins (**concatenates**) two strings. The **destination** is the first string in the brackets: it is where the result goes. The **source** is the second string: it gets added to the **end** of destination, and it does not change.

<p class="code-title">f_strcat.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char c[100] = "Hello";
    char d[100] = "World";

    strcat(c, d);

    printf("c = %s \n", c);
    printf("d = %s \n", d);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>c = HelloWorld&#10;d = World</pre></figure>

|  | **c** | **d** |
|---|---|---|
| Before | Hello | World |
| After `strcat(c, d);` | HelloWorld | World |

Notice there is no space between Hello and World: strcat joins exactly what is there. The destination must have enough capacity for the joined string.

## strncat: Joining the First n Characters

`strncat(destination, source, n)` adds only the **first n characters** of source to the end of destination.

<p class="code-title">f_strncat.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char e[100] = "Hello";
    char f[100] = "World";

    strncat(e, f, 3);

    printf("e = %s \n", e);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>e = HelloWor</pre></figure>

The first 3 characters of "World" are "Wor", so `e` becomes "HelloWor".

## strcpy: Copying a String

`strcpy(destination, source)` copies the **whole** source string into destination. Whatever was in destination before is **overwritten**.

<p class="code-title">f_strcpy.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char p[100] = "Hello";
    char q[100] = "World";

    printf("Before strcpy: p = %s, q = %s \n", p, q);

    strcpy(p, q);

    printf("After strcpy : p = %s, q = %s \n", p, q);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Before strcpy: p = Hello, q = World&#10;After strcpy : p = World, q = World</pre></figure>

|  | **p** | **q** |
|---|---|---|
| Before | Hello | World |
| After `strcpy(p, q);` | World | World |

Just like strcat, the result goes into the **first** string in the brackets.

## strncpy: Copying the First n Characters

`strncpy(destination, source, n)` copies only the **first n characters** of source. They overwrite the first n positions of destination. The rest of destination stays as it was.

<p class="code-title">f_strncpy.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char r[100] = "Hello";
    char s[100] = "World";

    strncpy(r, s, 3);

    printf("r = %s \n", r);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>r = Worlo</pre></figure>

| **Index** | **0** | **1** | **2** | **3** | **4** | **5** |
|---|---|---|---|---|---|---|
| **r before** | H | e | l | l | o | \0 |
| **first 3 of s** | W | o | r |  |  |  |
| **r after** | W | o | r | l | o | \0 |

<aside class="callout callout-warn"><p class="callout-title">Careful with strncpy</p><div class="callout-body">

strncpy may **not** add `'\0'` automatically. Above, `r` still had its old `'\0'` at index 5, so it worked.

If you need the copied part to be the whole string, add the `'\0'` yourself, for example `second[5] = '\0';` after copying 5 characters. Exercise 3 does this.

</div></aside>

## strcmp: Comparing Two Strings

We should **not** compare strings with `==`. Instead, we use `strcmp(string1, string2)`. It compares the two strings character by character. If they are exactly equal, it gives **0**.

<p class="code-title">f_strcmp.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char g[100] = "Hello";
    char h[100] = "Hello";

    int result = strcmp(g, h);

    printf("strcmp result = %d \n", result);

    if (result == 0){
        printf("The strings are equal \n");
    }
    else{
        printf("The strings are not equal \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>strcmp result = 0&#10;The strings are equal</pre></figure>

strcmp does not just give true or false. It can give:

| **strcmp(a, b) gives** | **Meaning** |
|---|---|
| 0 | a and b are equal |
| less than 0 | a comes before b |
| greater than 0 | a comes after b |

The most important rule for us: `strcmp(a, b) == 0` means a and b are equal.

<p class="code-title">f_strcmp2.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char name1[100] = "Farhan";
    char name2[100] = "Finn";

    if (strcmp(name1, name2) == 0){
        printf("Same name \n");
    }
    else{
        printf("Different names \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Different names</pre></figure>

## Self-Study

There are more functions in the string library. Study these on your own:

| **Function** | **What it does** |
|---|---|
| `strncmp(a, b, n)` | Compares only the first n characters of a and b |
| `strlwr(string)` | Converts all letters to lowercase |
| `strupr(string)` | Converts all letters to uppercase |
| `strrev(string)` | Reverses the string |

**Note:** strlwr, strupr and strrev are not part of standard C. They work in some compilers but not in others, so they may not work on your computer.

## Summary

| **Concept** | **One-line summary** |
|---|---|
| Character array | `char x[4] = {'C', 'a', 't', 's'};` one character per position |
| `'\0'` | String termination character; marks where the string ends |
| String | A character array with at least one `'\0'` |
| `"Hello"` | Double quotes add the `'\0'` automatically |
| Capacity vs length | Capacity = positions in the array; length = characters before the first `'\0'` |
| `%s` | Prints a string; with scanf, no `&` |
| `strlen(a)` | Length of a, `'\0'` not counted |
| `strcat(a, b)` / `strncat(a, b, n)` | Adds all of b / the first n characters of b to the end of a |
| `strcpy(a, b)` / `strncpy(a, b, n)` | Copies all of b / the first n characters of b into a |
| `strcmp(a, b)` | 0 means equal; never use `==` for strings |

## Sample Program

Putting strcat and strlen together:

<p class="code-title">combined.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char first[100] = "Hello";
    char second[100] = "World";

    strcat(first, " ");     // first = "Hello "
    strcat(first, second);  // first = "Hello World"

    int length = strlen(first);

    printf("Combined string: %s \n", first);
    printf("Length: %d \n", length);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Combined string: Hello World&#10;Length: 11</pre></figure>

The first strcat adds a space, so the second one gives "Hello World". The space counts as a character, so the length is 11.

## Exercises

### Exercise 1: String length check
1. Create a string variable and assign your name as its value.

1. Calculate the length of the string.

1. Print "BIG" if the length is greater than 10. Otherwise, print "SMALL".

Example: for "Farhan" the length is 6, which is not greater than 10, so the output is SMALL.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex1.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    char name[100] = "Farhan";

    int length = strlen(name);

    printf("Name: %s \n", name);
    printf("Length: %d \n", length);

    if (length > 10){
        printf("BIG \n");
    }
    else{
        printf("SMALL \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Name: Farhan&#10;Length: 6&#10;SMALL</pre></figure>

</div></details>

### Exercise 2: String concatenation and length
1. Make a string variable of size 100. Assign the value as your name.

1. Make another string variable. Assign the value "World".

1. Concatenate the two strings.

1. Calculate the length of the concatenated string.

1. If the length is greater than 100, print "Big". Otherwise, print "Small".

Example: "Farhan" and "World" give "FarhanWorld", length 11, so the output is Small.

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex2.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    // Step 1: Create a string variable of size 100
    char name[100] = "Farhan";

    // Step 2: Create another string variable
    char word[100] = "World";

    // Step 3: Concatenate the two strings
    strcat(name, word);

    // Step 4: Calculate the length of the concatenated string
    int length = strlen(name);

    printf("Concatenated string: %s \n", name);
    printf("Length: %d \n", length);

    // Step 5: Check whether the length is greater than 100
    if (length > 100){
        printf("Big \n");
    }
    else{
        printf("Small \n");
    }

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>Concatenated string: FarhanWorld&#10;Length: 11&#10;Small</pre></figure>

</div></details>

### Exercise 3: String copy, length, slice and concatenation
1. Create two character arrays of size 100.

1. Take a string as input from the user and store it in the first array.

1. Copy the string from the first array to the second array.

1. Calculate the length of the second string, and print it.

1. If the length is greater than 10, print "BIG". Otherwise, print "SMALL".

1. Copy a slice of size 5 (the first 5 characters) from the first array to the second array.

1. Concatenate the two arrays, and print the concatenated string.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Example</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter a string: <kbd>Programming</kbd>&#10;First string: Programming&#10;Second string after copy: Programming&#10;Length of second string: 11&#10;BIG&#10;Second string after copying first 5 characters: Progr&#10;Concatenated string: ProgrammingProgr</pre></figure>

<details class="solution"><summary>Solution</summary><div class="solution-body">

<p class="code-title">ex3.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    // Step 1: Create two character arrays of size 100
    char first[100];
    char second[100];

    // Step 2: Take string input and store it in first
    printf("Enter a string: ");
    scanf("%s", first);

    // Step 3: Copy first into second
    strcpy(second, first);

    printf("First string: %s \n", first);
    printf("Second string after copy: %s \n", second);

    // Step 4: Calculate the length of second
    int length = strlen(second);

    // Step 5: Print the length of second
    printf("Length of second string: %d \n", length);

    // Step 6: Print BIG or SMALL
    if (length > 10){
        printf("BIG \n");
    }
    else{
        printf("SMALL \n");
    }

    // Step 7: Copy a slice of size 5 from first to second
    strncpy(second, first, 5);
    second[5] = '\0'; // strncpy does not add '\0' here, so we add it

    printf("Second string after copying first 5 characters: %s \n", second);

    // Step 8: Concatenate the two arrays
    strcat(first, second);

    // Step 9: Print the concatenated string
    printf("Concatenated string: %s \n", first);

    return 0;
}
```

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal</span><span class="terminal-legend">highlighted = typed by the user</span></figcaption><pre>Enter a string: <kbd>Programming</kbd>&#10;First string: Programming&#10;Second string after copy: Programming&#10;Length of second string: 11&#10;BIG&#10;Second string after copying first 5 characters: Progr&#10;Concatenated string: ProgrammingProgr</pre></figure>

Why `second[5] = '\0';`? Before Step 7, `second` holds "Programming". strncpy overwrites only the first 5 positions, with P r o g r, and adds no `'\0'`. Without that line, `second` would still read "Programming". Putting `'\0'` at index 5 ends the string after "Progr".

</div></details>

### Exercise 4: Output tracing with a matrix and strings
Trace the program and write the exact output. Your answer must include the line printed after each row of the matrix is processed, the final value of `name`, and the final length of `name`.

<p class="code-title">trace.c</p>

```c
#include <stdio.h>
#include <string.h>

int main(){

    int marks[2][3] = {
        {5, 8, 2},
        {4, 7, 6}
    };

    char name[20] = "AIUB";
    char status[20] = "OK";
    int total = 0;

    for (int i = 0; i < 2; i++){
        int rowSum = 0;

        for (int j = 0; j < 3; j++){
            rowSum += marks[i][j];
        }

        total += rowSum;

        if (rowSum > 12){
            strcat(name, "+");
        }
        else{
            strcpy(status, "LOW");
        }
        printf("%s %s %d %d \n", name, status, rowSum, total);
    }

    if (strcmp(status, "OK") == 0){
        strcat(name, "PASS");
    }
    else{
        strcat(name, "CHECK");
    }

    int length = strlen(name);

    printf("%s \n", name);
    printf("%d \n", length);

    return 0;
}
```

<details class="solution"><summary>Solution</summary><div class="solution-body">

| **i** | **rowSum** | **total** | **rowSum > 12 ?** | **name** | **status** | **Printed** |
|---|---|---|---|---|---|---|
| 0 | 5 + 8 + 2 = 15 | 15 | T: strcat "+" | AIUB+ | OK | AIUB+ OK 15 15 |
| 1 | 4 + 7 + 6 = 17 | 32 | T: strcat "+" | AIUB++ | OK | AIUB++ OK 17 32 |

`status` is still "OK", so `strcmp(status, "OK")` is 0 and "PASS" is joined to `name`. AIUB++PASS has 10 characters.

<figure class="terminal"><figcaption class="terminal-bar"><span class="terminal-dots" aria-hidden="true"><i></i><i></i><i></i></span><span>Terminal output</span></figcaption><pre>AIUB+ OK 15 15&#10;AIUB++ OK 17 32&#10;AIUB++PASS&#10;10</pre></figure>

</div></details>
