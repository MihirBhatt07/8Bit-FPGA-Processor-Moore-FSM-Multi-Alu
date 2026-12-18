library verilog;
use verilog.vl_types.all;
entity \4decod16\ is
    port(
        Y               : out    vl_logic_vector(15 downto 0);
        s               : in     vl_logic_vector(3 downto 0);
        En              : in     vl_logic
    );
end \4decod16\;
