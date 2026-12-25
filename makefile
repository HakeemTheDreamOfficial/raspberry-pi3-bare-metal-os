objs = src/boot.o src/kernel.o
all: kernel.img
#.c files to .o files
%.o : %.c
	aarch64-none-elf-gcc -ffreestanding -mcpu=cortex-a53 -g -Wall -Wextra -c $< -o $@
#.s files to .o files
%.o : %.S
	aarch64-none-elf-gcc -mcpu=cortex-a53 -g -c $< -o $@
#link them to make kernel .elf
kernel.elf: $(objs)
	aarch64-none-elf-ld -T linker.ld -o kernel.elf $(objs)
#kernel.elf to usable OS for machine in kernel.img form
kernel.img: kernel.elf
	aarch64-none-elf-objcopy -O binary kernel.elf kernel.img
clean: 
	rm -f *.o *.elf *.img
run: kernel.img
	qemu-system-aarch64 -M raspi3b -kernel kernel.img -serial stdio