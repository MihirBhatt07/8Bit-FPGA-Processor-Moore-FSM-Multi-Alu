library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU3 is
    port(
        Clock      : in  std_logic;             -- input clock signal
        A, B       : in  unsigned(7 downto 0);  -- 8-bit inputs from latches A and B
        student_id : in  unsigned(3 downto 0);  -- 4-bit student id from FSM
        OP         : in  unsigned(15 downto 0); -- 16-bit selector for Operation from Decoder
        Result     : out unsigned(3 downto 0)   -- higher 4-bits of 8-bit Result Output
    );
end ALU3;

architecture calculation of ALU3 is
    -- temporary signal declarations
    signal Reg1 : unsigned(7 downto 0) := (others => '0');
begin
    Reg1 <= A; -- temporarily store A in Reg1 local variable

    process(Clock, OP)
    begin
        if (rising_edge(Clock)) then -- Do the calculation @ positive edge of clock cycle
            case OP is
                when "0000000000000001" =>
                     -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                   if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                    else
                        Result <= "0000";
                    end if;

                when "0000000000000010" =>
                     -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                    if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                    else
                        Result <= "0000";
                    end if;
						  
                when "0000000000000100" =>
                     -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                    if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                    else
                        Result <= "0000";
                    end if;
						  
                when "0000000000001000" =>
                    -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                   if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                   else
                        Result <= "0000";
                   end if;

                when "0000000000010000" =>
                    -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                   if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                   else
                        Result <= "0000";
                   end if;

                when "0000000000100000" =>
                     -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                   if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                   else
                        Result <= "0000";
                   end if;

                when "0000000001000000" =>
                     -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                   if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                   else
                        Result <= "0000";
                   end if;

                when "0000000010000000" =>
                     -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                   if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                   else
                        Result <= "0000";
                   end if;

                when "0000000100000000" =>
                    -- For each microcode instruction, 'y' if one of the 2 digits of A are less than FSM output(student_id) and 'n' otherwise. 
                   if ((Reg1(7 DOWNTO 4) < student_id) or (Reg1(3 DOWNTO 0) < student_id)) then
                        Result <= "0001";
                   else
                        Result <= "0000";
                   end if;

                when others =>
                    -- Don't care, do nothing
                    Result <= "1111";
            end case;
        end if;
    end process;

end calculation;