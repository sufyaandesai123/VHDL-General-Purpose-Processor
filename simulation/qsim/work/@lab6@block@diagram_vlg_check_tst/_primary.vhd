library verilog;
use verilog.vl_types.all;
entity Lab6BlockDiagram_vlg_check_tst is
    port(
        FSM_LEDS        : in     vl_logic_vector(0 to 6);
        LedSign         : in     vl_logic_vector(0 to 6);
        LeftLeds        : in     vl_logic_vector(0 to 6);
        RightLeds       : in     vl_logic_vector(0 to 6);
        sampler_rx      : in     vl_logic
    );
end Lab6BlockDiagram_vlg_check_tst;
