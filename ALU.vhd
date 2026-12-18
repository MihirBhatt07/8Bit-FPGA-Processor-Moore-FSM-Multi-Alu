library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
    port(
        Clock      : in  std_logic;             -- input clock signal
        A, B       : in  unsigned(7 downto 0);  -- 8-bit inputs from latches A and B
        student_id : in  unsigned(3 downto 0);  -- 4-bit student id from FSM
        OP         : in  unsigned(15 downto 0); -- 16-bit selector for Operation from Decoder
        Neg        : out std_logic;             -- is the result negative? Set -ve bit output
        R1         : out unsigned(3 downto 0);  -- lower 4-bits of 8-bit Result Output
        R2         : out unsigned(3 downto 0)   -- higher 4-bits of 8-bit Result Output
    );
end ALU;

architecture calculation of ALU is
    -- temporary signal declarations
    signal Reg1, Reg2, Result : unsigned(7 downto 0) := (others => '0');
begin
    Reg1 <= A; -- temporarily store A in Reg1 local variable
    Reg2 <= B; -- temporarily store B in Reg2 local variable

    process(Clock, OP)
    begin
        if (rising_edge(Clock)) then -- Do the calculation @ positive edge of clock cycle
            case OP is
                when "0000000000000001" =>
                    -- Do Addition for Reg1 and Reg2
                    Result <= Reg1 + Reg2;
                    Neg    <= '0';

                when "0000000000000010" =>
                    -- Do Subtraction; set "Neg" bit if Reg1 < Reg2
                    if (Reg1 < Reg2) then
                        Result <= Reg2 - Reg1;
                        Neg    <= '1';
                    else
                        Result <= Reg1 - Reg2;
                        Neg    <= '0';
                    end if;

                when "0000000000000100" =>
                    -- Do Inverse of A
                    Result <= not Reg1;
                    Neg    <= '0';

                when "0000000000001000" =>
                    -- Do Boolean NAND
                    Result <= Reg1 nand Reg2;
                    Neg    <= '0';

                when "0000000000010000" =>
                    -- Do Boolean NOR
                    Result <= Reg1 nor Reg2;
                    Neg    <= '0';

                when "0000000000100000" =>
                    -- Do Boolean AND
                    Result <= Reg1 and Reg2;
                    Neg    <= '0';

                when "0000000001000000" =>
                    -- Do Boolean OR
                    Result <= Reg1 or Reg2;
                    Neg    <= '0';

                when "0000000010000000" =>
                    -- Do Boolean XOR
                    Result <= Reg1 xor Reg2;
                    Neg    <= '0';

                when "0000000100000000" =>
                    -- Do Boolean XNOR
                    Result <= Reg1 xnor Reg2;
                    Neg    <= '0';

                when others =>
                    -- Don't care, do nothing
                    Result <= "--------";
                    Neg    <= '0';
            end case;
        end if;
    end process;

    -- Split the 8-bit Result into two 4-bit outputs for the 7-segment displays
    R1 <= Result(3 downto 0);
    R2 <= Result(7 downto 4);
end calculation;