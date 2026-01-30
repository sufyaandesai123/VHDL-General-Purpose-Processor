library verilog;
use verilog.vl_types.all;
entity Lab6BlockDiagram is
    port(
        FSM_LEDS        : out    vl_logic_vector(0 to 6);
        clock           : in     vl_logic;
        data_in         : in     vl_logic;
        resetFSM        : in     vl_logic;
        LedSign         : out    vl_logic_vector(0 to 6);
        resetLatches    : in     vl_logic;
        A               : in     vl_logic_vector(7 downto 0);
        B               : in     vl_logic_vector(7 downto 0);
        Enable          : in     vl_logic;
        LeftLeds        : out    vl_logic_vector(0 to 6);
        RightLeds       : out    vl_logic_vector(0 to 6)
    );
end Lab6BlockDiagram;
