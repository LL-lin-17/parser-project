#include "parser.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void parse(const char *str) {
    printf("解析内容: %s\n", str);
}

int count_lines(const char *filename) {
    FILE *fp = fopen(filename, "r");
    if (!fp) return -1;
    int lines = 0;
    char buf[1024];
    while (fgets(buf, sizeof(buf), fp)) lines++;
    fclose(fp);
    return lines;
}
