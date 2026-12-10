cupl -m1lxnfjnabe -u "D:\Logiciels\Wincupl\Shared\Atmel.dl" "d:\00 - Dev & Calculs\DevCUPL\test_nand\test_nand.pld"
fit1504 .\test_nand.tt2

Vpp 12V : erase
---------------
openocd.exe -f D:\Logiciels\openocd\openocd\scripts\interface\ftdi\um232h_6010.cfg -c "adapter speed 96" -c "transport select jtag" -c "jtag newtap ATF1504AS tap -irlen 3 -expected-id 0x0150403f" -c init -c "svf erase_1504AS.svf" -c "sleep 200" -c shutdown

Vcc 5V : prgm
-------------
openocd.exe -f D:\Logiciels\openocd\openocd\scripts\interface\ftdi\um232h_6010.cfg -c "adapter speed 400" -c "transport select jtag" -c "jtag newtap ATF1504AS tap -irlen 3 -expected-id 0x0150403f" -c init -c "svf test_nand.svf" -c "sleep 200" -c shutdown

