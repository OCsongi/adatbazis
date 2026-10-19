#include <stdio.h>
#include <stdlib.h>

int main(void) {
    FILE *fp;
    int i;
    char buffer[256];

    
    fp = fopen("mentes.txt", "w");
    if (fp == NULL) {
        perror("Hiba a fájl megnyitásakor írásra");
        return 1;
    }

    
    for (i = 0; i < 10; i++) {
        fprintf(fp, "Hello World%d\n", i);
    }

    
    fclose(fp);
    printf("Adatok sikeresen elmentve a 'mentes.txt' fajlba.\n\n");

    
    fp = fopen("mentes.txt", "r");
    if (fp == NULL) {
        perror("Hiba a fájl megnyitásakor olvasásra");
        return 1;
    }

    printf("A fajl tartalma visszaolvasva:\n");
    while (fgets(buffer, sizeof(buffer), fp) != NULL) {
        printf("%s", buffer);
    }

    fclose(fp);

    return 0;
}