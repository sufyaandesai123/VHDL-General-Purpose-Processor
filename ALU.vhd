library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
    port(
        Clock   : in std_logic;                     -- input clock signal
        A, B    : in unsigned(7 downto 0);          -- 8-bit inputs from latches A and B
        student_id : in unsigned(3 downto 0);       -- 4-bit student ID from FSM
        OP      : in unsigned(15 downto 0);         -- 16-bit selector for operation from decoder
        sign     : out std_logic;                    -- is the result negative? Set=ve bit output
        R1      : out unsigned(3 downto 0);         -- lower 4 bits of 8-bit result output
        R2      : out unsigned(3 downto 0)          -- higher 4 bits of 8-bit result output
    );
end ALU;

architecture calculation of ALU is
    -- temporary signal declarations
    signal Reg1, Reg2, Result : unsigned(7 downto 0) := (others => '0');
    signal Reg4 : unsigned(0 to 7);
begin

    Reg1 <= A;   -- temporarily store A in Reg1 local variable
    Reg2 <= B;   -- temporarily store B in Reg2 local variable

    process(Clock, OP)
    begin
        if (rising_edge(Clock)) then
            -- Do the calculation at positive edge of clock cycle
            case OP is

                when "0000000000000001" =>
                    -- Do Addition for Reg1 and Reg2
						Result <= Reg1 + Reg2;
						sign <= '0';
                when "0000000000000010" =>
                    -- Do Subtraction
                    -- "Neg" bit set if required.
						  
							IF Reg1 < Reg2 THEN
							Result <= Reg2 - Reg1;
							sign<= '1';
							ELSE
							Result <= Reg1 - Reg2;
							sign<= '0';
							END IF;
                when "0000000000000100" =>
                    -- Do Inverse
						Result <= NOT(Reg1);
						sign <= '0';
                when "0000000000001000" =>
                    -- Do Boolean NAND
						Result <= NOT(Reg1 AND Reg2);
						sign <= '0';
                when "0000000000010000" =>
                    -- Do Boolean NOR
						Result <= NOT(Reg1 OR Reg2);
						sign <= '0';
                when "0000000000100000" =>
                    -- Do Boolean AND
						Result <= (Reg1 AND Reg2);
						sign <= '0';

                when "0000000001000000" =>
                    -- Do Boolean OR
						Result <= (Reg1 OR Reg2);
						sign <= '0';

                when "0000000010000000" =>
                    -- Do Boolean XOR
						Result <= (Reg1 XOR Reg2);
						sign <= '0';

                when "0000000100000000" =>
                    -- Do Boolean XNOR
						Result <= NOT(Reg1 XOR Reg2);
						sign <= '0';

                when others =>
                    -- Don’t care, do nothing

            end case;
        end if;
    end process;

    -- Since the output seven segments can only show 4 bits,
    -- split the 8-bit result into two 4-bit groups
    R1 <= Result(3 downto 0);
    R2 <= Result(7 downto 4);

end calculation;
