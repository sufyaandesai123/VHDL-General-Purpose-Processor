LIBRARY ieee; 
USE ieee.std_logic_1164.all;

ENTITY YNsseg IS
	PORT(bcd	:IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		  sign : IN STD_LOGIC;
		 leds		:OUT STD_LOGIC_VECTOR(1 TO 7);
		 leds2 : OUT STD_LOGIC_VECTOR(1 to 7));
END YNsseg;

ARCHITECTURE Behavior OF YNsseg IS
BEGIN
	PROCESS(bcd)
	
		BEGIN CASE bcd IS	  		  -- abcdefg
			WHEN"0000" =>leds<=NOT("0110011");
			WHEN"0001" =>leds<=NOT("1110110");
			WHEN OTHERS=>leds<="-------";
		END CASE;
	
	END PROCESS;
END Behavior;	
	