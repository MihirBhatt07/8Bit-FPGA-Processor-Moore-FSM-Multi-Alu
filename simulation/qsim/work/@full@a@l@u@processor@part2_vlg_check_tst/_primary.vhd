library verilog;
use verilog.vl_types.all;
entity FullALUProcessorPart2_vlg_check_tst is
    port(
        R1              : in     vl_logic_vector(0 to 6);
        R2              : in     vl_logic_vector(0 to 6);
        R2neg           : in     vl_logic_vector(0 to 6);
        studentID       : in     vl_logic_vector(0 to 6);
        sampler_rx      : in     vl_logic
    );
end FullALUProcessorPart2_vlg_check_tst;
