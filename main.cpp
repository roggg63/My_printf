#include <stdio.h>

extern "C" void my_printf(const char* string, ...);

int main() {
    printf("opa\n");
    my_printf("opaopaopaopa\n");
    my_printf("number is %x and string is %s \nchar is %c \ntesting \nbinary is %b \noct is %o normal %d \ntesting \b \nvadik popa %% \neda = %x\neda = %x\n\neda = %x eda = %x\n", 3802, "hello", 'A', 7, 10, 10, 3802, 3802, 3802, 3802);

    my_printf("--- %%c ---\n");
    my_printf("%c\n", 'A');
    printf("%c\n", 'A');
    my_printf("%c%c%c\n", '1', '2', '3');
    printf("%c%c%c\n", '1', '2', '3');
    printf("\n");

    printf("--- %%d ---\n");
    my_printf("%d\n", 123);
    printf("%d\n", 123);
    my_printf("%d\n", -456);
    printf("%d\n", -456);
    my_printf("%d %d %d\n", 0, 100, -100);
    printf("%d %d %d\n", 0, 100, -100);
    printf("\n");

    printf("--- %%s ---\n");
    my_printf("%s", "Hello, world!\n");
    printf("%s", "Hello, world!\n");
    my_printf("%s %s", "foo", "bar\n");
    printf("%s %s", "foo", "bar\n");
    printf("\n");

    printf("--- %%o ---\n");
    my_printf("%o\n", 255);
    printf("%o\n", 255);
    my_printf("%o %o\n", 0, 1);
    printf("%o %o\n", 0, 1);
    printf("\n");

    printf("--- %%x ---\n");
    my_printf("%x\n", 0xdeadbeef);
    printf("%x\n", 0xdeadbeef);
    printf("\n");

    printf("--- %%b ---\n");
    my_printf("%b\n", 10);
    printf("1010\n");
    my_printf("%b %b\n", 0, 1);
    printf("0 1\n");
    printf("\n");

    printf("\n");

    printf("--- Many agruments ---\n");
    my_printf("%d %d %d %d %d %d %d %d\n", 1,2,3,4,5,6,7,8);
    printf("%d %d %d %d %d %d %d %d\n", 1,2,3,4,5,6,7,8);
    my_printf("%s %d %c \n%s %d %c \n%s %d%c \n%s %d%c \n%d %d %d %d %d %d %d\n %d %s %x %d %% %c %b \n", "jopa", 100, '%',"jopa", 100, '%',"jopa", 100, '%',"jopa", 100, '%',1,2,3,4,5,6,8, -1, "love", 3802, 100, 33, 126);
    printf("%d %d %d %d %d %d %d\n %d %s %x %d %c \n", 1,2,3,4,5,6,8, -1, "love", 3802, 100, 37);

    printf("===== End Of Tests =====\n");

    return 0;
}
