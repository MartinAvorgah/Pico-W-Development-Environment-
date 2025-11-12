cmake_minimum_required(VERSION 3.13)

# Import the Pico SDK
include($ENV{PICO_SDK_PATH}/external/pico_sdk_import.cmake)

# Project name (change this to your project name)
project(oled_screen C CXX ASM)

# Set C/C++ standards
set(CMAKE_C_STANDARD 11)
set(CMAKE_CXX_STANDARD 17)

# Initialize the Pico SDK
pico_sdk_init()

# Create executable (change name and source files as needed)
add_executable(oled_screen
    main.c
    # Add more .c files here as needed
)

# Generate extra output files (.uf2, etc.)
pico_add_extra_outputs(oled_screen)

# Link against Pico standard library
target_link_libraries(oled_screen
    pico_stdlib
    # Add more libraries here as needed:
    # pico_cyw43_arch_none        # For WiFi (basic)
    # pico_cyw43_arch_lwip_poll   # For WiFi with networking
    hardware_i2c                # For I2C
    # hardware_spi                # For SPI
    # hardware_adc                # For ADC
    # hardware_pwm                # For PWM
)

# Enable USB serial output (for printf)
pico_enable_stdio_usb(oled_screen 1)
pico_enable_stdio_uart(oled_screen 0)
