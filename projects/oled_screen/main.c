#include <string.h>
#include <stdio.h>
#include "pico/stdlib.h"
#include "hardware/i2c.h"
#include "ssd1306.h"

#define I2C_PORT i2c0
#define SDA_PIN 4
#define SCL_PIN 5

int main() {
    stdio_init_all();
    printf("Starting SSD1306 test...\n");

    i2c_init(I2C_PORT, 400 * 1000);
    gpio_set_function(SDA_PIN, GPIO_FUNC_I2C);
    gpio_set_function(SCL_PIN, GPIO_FUNC_I2C);
    gpio_pull_up(SDA_PIN);
    gpio_pull_up(SCL_PIN);

    sleep_ms(250); // Longer delay for display power-up

    printf("Initializing display...\n");
    ssd1306_init(I2C_PORT);
    
    printf("Clearing display...\n");
    ssd1306_clear();
    
    printf("Drawing text...\n");
    ssd1306_draw_text(0, 0, "Hello World!");
    ssd1306_draw_text(0, 10, "SSD1309 Test");
    ssd1306_draw_text(0, 20, "Raspberry Pi");
    ssd1306_draw_text(0, 30, "Pico");
    
    printf("Updating display...\n");
    ssd1306_show(I2C_PORT);
    
    printf("Display update complete!\n");

    while (1) {
        tight_loop_contents();
    }
}