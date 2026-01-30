LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY latch1 IS
    PORT (
        A      : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); -- 8-bit A input
        Resetn : IN  STD_LOGIC;                    -- active-low reset
        Clock  : IN  STD_LOGIC;                    -- clock
        Q      : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)  -- 8-bit output
    );
END latch1;

ARCHITECTURE Behavior OF latch1 IS
BEGIN
    PROCESS (Resetn, Clock)
    BEGIN
        IF Resetn = '1' THEN                -- asynchronous active-low reset
            Q <= "00000000";
        ELSIF Clock'EVENT AND Clock = '1' THEN   -- latch behavior
            Q <= A;
        END IF;
		  
    END PROCESS;
END Behavior;
