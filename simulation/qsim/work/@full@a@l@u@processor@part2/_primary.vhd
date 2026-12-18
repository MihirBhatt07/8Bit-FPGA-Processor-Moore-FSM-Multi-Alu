library verilog;
use verilog.vl_types.all;
entity FullALUProcessorPart2 is
    port(
        R1              : out    vl_logic_vector(0 to 6);
        Clock           : in     vl_logic;
        Reset_A         : in     vl_logic;
        A               : in     vl_logic_vector(7 downto 0);
        Reset_B         : in     vl_logic;
        B               : in     vl_logic_vector(7 downto 0);
        Enable_Decod    : in     vl_logic;
        data_in         : in     vl_logic;
        FSM_reset       : in     vl_logic;
        R2              : out    vl_logic_vector(0 to 6);
        R2neg           : out    vl_logic_vector(0 to 6);
        studentID       : out    vl_logic_vector(0 to 6)
    );
end FullALUProcessorPart2;
