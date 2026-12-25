ENTRY(_start)
SECTIONS
{
    /* Pi 3 loads 64 bit kernel8.img at address 0x80000*/
    . = 0x80000;
    
    /*Makes sure _start is the assembly runs first*/
    .text : {
        KEEP(*(.text.boot))
        *(.text*)
    }
    
    /*Read-only values first*/
    .rodata : {
        *(.rodata*)
    }

    /*Writeable variables after*/
    .data : {
        *(.data*)
    }
    
    /*ALIGN(8) bumps cursor to a clean multiple of 8*/
    . = ALIGN(8);
    .bss (NOLOAD) : {
        /*Marks where empty zone begins*/
        __bss_start = .;
        /*Reserves the space and pushes cursor forward*/
        *(.bss*)
        *(COMMON)
        /*ALIGN(8) bumps cursor to a clean multiple of 8*/
        . = ALIGN(8);
        /*Marks where the zone ends*/
        __bss_end = .;
    }
}