#include "parser.h"
#include <stdio.h>

int main() {
    parse("测试解析内容");
    int lines = count_lines("tmpfile");
    printf("tmpfile行数: %d\n", lines);
    return 0;
}
