
#include <stdint.h>

#define SVN_SEG_ADDR  0x60000110
#define SW_ADDR     0x60000200

uint32_t read_values(uint32_t address);
uint32_t add(uint32_t x, uint32_t y);
uint32_t subtract(uint32_t x, uint32_t y);
uint32_t multiply(uint32_t x, uint32_t y);
uint32_t divide(uint32_t x, uint32_t y);

void printResult(uint32_t result);
void printError(void);

int main(void)
{
    uint32_t result;
    uint32_t x;
    uint32_t y;

    typedef uint32_t (*calc_fn)(uint32_t, uint32_t);
    static const calc_fn operations[] = { add, subtract, multiply, divide };

    while (1) {
        uint32_t sw = read_values(SW_ADDR);

        x = sw & 0xFF;                          
        y = (sw >> 8) & 0xFF;                   
        uint32_t operator = (sw >> 16) & 0x3;

        if (operator == 3 && y == 0) {
            printError();
        } else {
            result = operations[operator](x, y);
            printResult(result);
        }
    }
}

