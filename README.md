# PrgmCPLD

Programing board for CPLD ATF15xx based on this 
[programing original PCB](https://github.com/hackup/ATF2FT232HQ.git) but based on my PC104 form factor 


# Board details
![Board Tear down](./img/TearDown.JPG)

# The toolchain
Follow the instructions from the [Lori Holden webpages](https://loriholden.com/posts/2023/programmable-logic-with-cplds/) for the toolchain instalation and use.
I'm working under MS-Windows, but regarding blogs it's also functional with Wine.

>I use :
>- VsCode for the PLD files editing
>- WinCupl for the cupl.exe compiler and the fitters (a.k.a linkers)
>- (useless) ProChipDesigner for the last fitters version
>- ATMIPS for PLD to SVF convertion


# Code examples
You can test those examples with the [Combo](https://github.com/Gosharad1980/PrgmCPLD/tree/Combo) programing/BreakOutBoard branch of this board or my [ATF1504BreakOutBoard](https://github.com/Gosharad1980/ATF1504BreakOutBoard.git) project.

## [test_nand](./Examples/test_nand/)

First compiling test by simulate few basic logic tables

	inva = !a;              /* a inverted */
	invb = !b;              /* b inverted */
	andgate  = a & b;       /* and gate */
	nandgate = !(a & b);    /* nand gate */
	orgate   = a # b;       /* or gate */
	norgate  = !(a # b);    /* nor gate */
	xorgate  = a $ b;       /* exclusive or gate */
	xnorgate = !(a $ b);    /* exclusive nor gate */

## [74HCT4040](./Examples/74HCT4040/)

Second compiling test using the flip-flop functionalities.

The aim is to simulate the [74HCT4040](./doc/cd74hct4040.pdf) ripple counter, based on toggle flip-flop.

>The aim is to use :
>- the flip-flop functions
>- the FIELD keyword

