#!/bin/bash

# Flexible Build, Flash, and Monitor script for Pico projects
# Usage: bfm [build] [flash] [monitor]
# Examples: bfm build
#           bfm flash
#           bfm monitor
#           bfm build flash
#           bfm flash monitor
#           bfm build flash monitor (or just: bfm)

# If no arguments, do everything
if [ $# -eq 0 ]; then
    DO_BUILD=true
    DO_FLASH=true
    DO_MONITOR=true
else
    DO_BUILD=false
    DO_FLASH=false
    DO_MONITOR=false
    
    # Parse arguments
    for arg in "$@"; do
        case $arg in
            build)
                DO_BUILD=true
                ;;
            flash)
                DO_FLASH=true
                ;;
            monitor)
                DO_MONITOR=true
                ;;
            *)
                echo "Unknown argument: $arg"
                echo "Usage: bfm [build] [flash] [monitor]"
                exit 1
                ;;
        esac
    done
fi

# BUILD
if [ "$DO_BUILD" = true ]; then
    echo "🔨 Building project..."
    
    # Create build directory if it doesn't exist
    if [ ! -d "/project/build" ]; then
        echo "Creating build directory..."
        mkdir /project/build
    fi
    
    cd /project/build
    
    # Run cmake if Makefile doesn't exist
    if [ ! -f "Makefile" ]; then
        echo "Running cmake configuration..."
        cmake ..
        if [ $? -ne 0 ]; then
            echo "CMake configuration failed!"
            exit 1
        fi
    fi
    
    make
    
    if [ $? -ne 0 ]; then
        echo "Build failed!"
        exit 1
    fi
    
    echo "Build successful!"
    echo ""
fi

# FLASH
if [ "$DO_FLASH" = true ]; then
    echo "Put Pico in bootloader mode (hold BOOTSEL + plug USB)"
    read -p "Press Enter when ready..."
    
    echo "⚡ Flashing..."
    cd /project/build
    picotool load *.uf2
    
    if [ $? -ne 0 ]; then
        echo "Flash failed! Make sure Pico is in bootloader mode."
        exit 1
    fi
    
    echo "Flash successful!"
    
    echo "Rebooting Pico..."
    picotool reboot
    
    # If monitoring, give it time to reboot
    if [ "$DO_MONITOR" = true ]; then
        sleep 2
    fi
    echo ""
fi

# MONITOR
if [ "$DO_MONITOR" = true ]; then
    echo "Starting serial monitor..."
    echo "   Press Ctrl+C to exit"
    echo "----------------------------------------"
    sleep 1
    
    # Check if device exists
    if [ ! -e "/dev/ttyACM0" ]; then
        echo "Waiting for serial device..."
        for i in {1..10}; do
            sleep 0.5
            if [ -e "/dev/ttyACM0" ]; then
                break
            fi
        done
        
        if [ ! -e "/dev/ttyACM0" ]; then
            echo "Serial device /dev/ttyACM0 not found!"
            echo "Make sure Pico is connected and not in bootloader mode."
            exit 1
        fi
    fi
    
    cat /dev/ttyACM0
fi