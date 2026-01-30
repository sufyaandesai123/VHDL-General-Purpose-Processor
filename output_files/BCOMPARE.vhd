LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY BCOMPARE IS
    PORT (
        B      : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); -- 8-bit B input
		  State  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        Q      : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)  -- 8-bit output

    );
END BCOMPARE;
ARCHITECTURE Behavior OF BCOMPARE IS

BEGIN

    PROCESS (B, State)
    BEGIN

		IF B(7 downto 4) = State  THEN
			Q <= "0000";
		ELSIF B(3 downto 0) = State THEN
			Q <= "0000";
		ELSE
			Q <= "0001";
		END IF;
	 
    END PROCESS;
END Behavior;
