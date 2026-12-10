#include <xinu.h>

int main(void);

int xmain(void)
{

    printf("\r\n=== Running MiniJava Program ===\r\n");

    // call minijava program
    main();

    printf("\r\n=== End of Program ===\r\n");

    while (1)
        ;;
}
