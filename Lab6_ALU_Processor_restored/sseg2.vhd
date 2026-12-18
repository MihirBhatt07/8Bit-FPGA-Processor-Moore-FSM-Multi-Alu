LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY sseg2 IS
PORT (
    bcd         : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    leds        : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
);
END sseg2;

ARCHITECTURE Behavior OF sseg2 IS
BEGIN
    -- Independent Process for the main digit display (Mapped to HEX0)
    PROCESS(bcd)
    BEGIN
        CASE bcd IS
            WHEN "0001" => leds <= "1000100"; -- y
            WHEN "0000" => leds <= "1101010"; -- n
            WHEN OTHERS => leds <= "1111111"; -- All OFF
        END CASE;
    END PROCESS;
END Behavior;