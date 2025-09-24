$path = "C:\Users\Owner\Desktop\code\32bitos2"
$ossrc = $path+'\src\os'
$bootloadersrc = $path+'\src\bootloader'
$linkerfile ='C:\Users\Owner\Desktop\code\16bitos\linker\linker.ld'
$kernelbin ="kernel.bin"
$binfilename =  "boot.bin"
#$compileoption = Read-Host "enter compile options: all, bootloader, os, games"#cd C:\Users\Owner\Desktop\code\watcom\binnt
$compileoption = 'all'
function bootloader {
    cd C:\Users\Owner\Desktop\code\nasm
    .\nasm "$bootloadersrc\bootsect.asm" -f bin -w+all `
        -o "$binfilename" -I "$bootloadersrc\"
    Write-Host "✅ Bootloader built: $binfilename"
}
function os {
    cd C:\Users\Owner\Desktop\code\mingw64\bin

    # 1. Compile kernel C code to object
    .\gcc $ossrc\main.c -o "$path\linker\main.o" `
        -m32 -std=c11 -O2 -g -Wall -Wextra -Wpedantic `
        -nostdlib -nostdinc -ffreestanding -fno-pie -fno-stack-protector

    # 2. Link with linker script
    .\ld -m elf_i386 -T "$linkerfile" -o "$path\linker\kernel.elf" "$path\linker\main.o"

    # 3. Convert ELF to flat binary
    .\objcopy -O binary "$path\linker\kernel.elf" "$kernelbin"

    Write-Host "✅ Kernel built: $kernelbin"
}
function debug
{
    cd C:\Users\Owner\Desktop\code\nasm
    .\nasm $path\src\debug\boot_debug.asm -f bin -w+all -o "$path\bin\boot_debug.bin"
    .\nasm $path\src\debug\kernel.asm -f bin -w+all -o "$path\bin\kernel.bin"
    
}
function make-img
{
cd $path 
cd bin
if (Test-Path "$binfilename") {
    if( Test-Path "kernel.bin")
    {
        
        Get-Content -Encoding Byte "$binfilename","kernel.bin" | Set-Content -Encoding Byte "os.img"
        
       
        Write-Host "✅ OS image created: os.img"
    }
    else
    {

        Write-Host "❌ ERROR: Missing kernel.bin"
    }
}
 else {
    Write-Host "❌ ERROR: Missing bootloader"
}
cd C:\Users\Owner\Desktop\code\16bitos\bin
$blocksize = 512*4
$bytes = [System.IO.File]::ReadAllBytes("C:\Users\Owner\Desktop\code\32bitos\bin\os.img")
$pad = $blocksize - ($bytes.Length % $blocksize)
if ($pad -ne $blocksize) {
    $bytes += (0..($pad-1) | ForEach-Object { 0 })
    [System.IO.File]::WriteAllBytes("C:\Users\Owner\Desktop\code\32bitos\bin\os.img", $bytes)
}
    
}
if($compileoption -eq 'all')
{
    
    bootloader
    os
}
if($compileoption -eq 'os')
{
    os
}
if($compileoption -eq 'bootloader')
{
    bootloader
}
if($compileoption -eq 'debug')
{
    debug
    make-img

    pause
    exit
}
make-img


pause