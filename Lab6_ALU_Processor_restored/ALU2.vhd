library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU2 is
    port(
        Clock      : in  std_logic;             -- input clock signal
        A, B       : in  unsigned(7 downto 0);  -- 8-bit inputs from latches A and B
        student_id : in  unsigned(3 downto 0);  -- 4-bit student id from FSM
        OP         : in  unsigned(15 downto 0); -- 16-bit selector for Operation from Decoder
        Neg        : out std_logic;             -- is the result negative? Set -ve bit output
        R1         : out unsigned(3 downto 0);  -- lower 4-bits of 8-bit Result Output
        R2         : out unsigned(3 downto 0)   -- higher 4-bits of 8-bit Result Output
    );
end ALU2;

architecture calculation of ALU2 is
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
                    -- Shift A to right by two bits, input bit = 1 (SHR)
						  Result <= "11" & Reg1(7 DOWNTO 2); --makes the first two bits of Reg1 to 11 and shifts the bits of Reg1 from 7 to 2 to be the 5 to 0th bits
						  Neg    <= '0';

                when "0000000000000010" =>
                    -- Produce the difference of A and B and then increment by 4
                    if (Reg1 < Reg2) then
                        Result <= (Reg2 - Reg1) + 4;
                        Neg    <= '1';
                    else
                        Result <= (Reg1 - Reg2) + 4;
                        Neg    <= '0';
                    end if;

                when "0000000000000100" =>
                    -- Find the greater value of A and B and produce the results ( Max(A,B) )
                    Result <= not Reg1;
                    Neg    <= '0';
						  
						  if (Reg1 < Reg2) then
                        Result <= Reg2;
                        Neg    <= '0';
                    else
                        Result <= Reg1;
                        Neg    <= '0';
                    end if;

                when "0000000000001000" =>
                    -- Swap the upper 4 bits of A by the lower 4 bits of B
                    Result <= Reg2(3 DOWNTO 0) & Reg1(3 DOWNTO 0);
                    Neg    <= '0';
						  
                when "0000000000010000" =>
                    -- Increment A by 1
                    Result <= Reg1 + 1;
                    Neg    <= '0';

                when "0000000000100000" =>
                    -- Produce the result of ANDing A and B
                    Result <= Reg1 and Reg2;
                    Neg    <= '0';

                when "0000000001000000" =>
                    -- Invert the upper four bits of A
                    Result <= (not Reg1(7 DOWNTO 4)) & Reg1(3 DOWNTO 0);
                    Neg    <= '0';

                when "0000000010000000" =>
                    -- Rotate B to left by 3 bits (ROL)
                    Result <= Reg2(4 DOWNTO 0) & Reg2(7 DOWNTO 5);
                    Neg    <= '0';

                when "0000000100000000" =>
                    -- Show null on the output
                    Result <= (others => '0');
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