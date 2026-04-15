project_new example1 -overwrite

set_global_assignment -name FAMILY MAX10
set_global_assignment -name DEVICE 10M50DAF484C7G 

set_global_assignment -name BDF_FILE example1.bdf
set_global_assignment -name VERILOG_FILE ../verilog/cronometru.v
set_global_assignment -name VERILOG_FILE ../verilog/cronos.v
set_global_assignment -name VERILOG_FILE ../verilog/timer.v
set_global_assignment -name VERILOG_FILE ../verilog/sevenseg.v
set_global_assignment -name VERILOG_FILE ../verilog/bintodec.v
set_global_assignment -name SDC_FILE example1.sdc

set_global_assignment -name TOP_LEVEL_ENTITY cronometru
set_location_assignment -to clk PIN_AH10

set_location_assignment PIN_B8 -to rst_n ;
set_location_assignment PIN_C10 -to command[0] ;
set_location_assignment PIN_C11 -to command[1] ;
set_location_assignment PIN_D12 -to command[2] ;
set_location_assignment PIN_C14 -to out_s[0] ;
set_location_assignment PIN_E15 -to out_s[1] ;
set_location_assignment PIN_C15 -to out_s[2] ;
set_location_assignment PIN_C16 -to out_s[3] ;
set_location_assignment PIN_E16 -to out_s[4] ;
set_location_assignment PIN_D17 -to out_s[5] ;
set_location_assignment PIN_C17 -to out_s[6] ;
set_location_assignment PIN_C18 -to out_s[7] ;
set_location_assignment PIN_D18 -to out_s[8] ;
set_location_assignment PIN_E18 -to out_s[9] ;
set_location_assignment PIN_B16 -to out_s[10] ;
set_location_assignment PIN_A17 -to out_s[11] ;
set_location_assignment PIN_A18 -to out_s[12] ;
set_location_assignment PIN_B17 -to out_s[13] ;
set_location_assignment PIN_A19 -to dot ;
set_location_assignment PIN_B20 -to out_m[0] ;
set_location_assignment PIN_A20 -to out_m[1] ;
set_location_assignment PIN_B19 -to out_m[2] ;
set_location_assignment PIN_A21 -to out_m[3] ;
set_location_assignment PIN_B21 -to out_m[4] ;
set_location_assignment PIN_C22 -to out_m[5] ;
set_location_assignment PIN_B22 -to out_m[6] ;
set_location_assignment PIN_F21 -to out_m[7] ;
set_location_assignment PIN_E22 -to out_m[8] ;
set_location_assignment PIN_E21 -to out_m[9] ;
set_location_assignment PIN_C19 -to out_m[10] ;
set_location_assignment PIN_C20 -to out_m[11] ;
set_location_assignment PIN_D19 -to out_m[12] ;
set_location_assignment PIN_E17 -to out_m[13] ;
set_location_assignment PIN_P11 -to clk ;
load_package flow
execute_flow -compile

project_close
