#include <stdio.h>
#include "pico/stdlib.h"

int main() {
    // Initialize stdio for USB serial
    stdio_init_all();
    
    // Initialize the onboard LED pin
    const uint LED_PIN = 25;
    const uint LED_PIN_2 = 3;

    gpio_init(LED_PIN);
    gpio_init(LED_PIN_2);

    gpio_set_dir(LED_PIN, GPIO_OUT);
    gpio_set_dir(LED_PIN_2, GPIO_OUT);


    printf("Blink program started!\n");

    // Blink forever
    int count = 0;
    while (true) {
        gpio_put(LED_PIN, 1);  // Turn LED on
        gpio_put(LED_PIN_2, 0);
        printf("LED ON - Count: %d\n", count);
        sleep_ms(500);
        
        gpio_put(LED_PIN, 0);  // Turn LED off
        gpio_put(LED_PIN_2, 1);
        printf("LED OFF - Count: %d\n", count);
        sleep_ms(500);
        
        count++;
    }

    return 0;
}