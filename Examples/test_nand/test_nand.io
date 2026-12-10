CHIP ".\test_nand"
BEGIN

    DEVICE = "PLCC44";
    "TDI"                                     : INPUT_PIN = 7 ;
    "a"                                       : INPUT_PIN = 6 ;
    "b"                                       : INPUT_PIN = 5 ;
    "TMS"                                     : INPUT_PIN = 13 ;
    "inva"                                    : OUTPUT_PIN = 28 ;
    "invb"                                    : OUTPUT_PIN = 29 ;
    "andgate"                                 : OUTPUT_PIN = 31 ;
    "TCK"                                     : INPUT_PIN = 32 ;
    "nandgate"                                : OUTPUT_PIN = 33 ;
    "orgate"                                  : OUTPUT_PIN = 34 ;
    "norgate"                                 : OUTPUT_PIN = 36 ;
    "xorgate"                                 : OUTPUT_PIN = 37 ;
    "TDO"                                     : INPUT_PIN = 38 ;
    "xnorgate"                                : OUTPUT_PIN = 39 ;
END;
