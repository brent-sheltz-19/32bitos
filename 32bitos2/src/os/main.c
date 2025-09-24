int main();
void memset(void* dest,int size,unsigned char val)
{  
    unsigned char* ptr = (unsigned char*)dest;
    for (int i = 0; i < size; i++)
    {
        ptr[i] = val;
    }

}
/*
extern "C" void _start() {
    int a = 0;
    char* vidmem = (char*)0xB8000;
    vidmem[0] = 'H';
    vidmem[1] = 0x07;
    vidmem[2] = 'i';
    vidmem[3] = 0x07;
    
    // Loop forever to avoid returning
    while (1) {
        a++;
    }
}
*/
void _main()
{
    char* vidmem = (char*)0xB8000;
    vidmem[0] = 'H';
    vidmem[1] = 0x07;
    vidmem[2] = 'i';
    vidmem[3] = 0x07;
    while(1);


}


