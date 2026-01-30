library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU2 is
    port(
        Clock      : in  std_logic;                 -- input clock signal
        A, B       : in  unsigned(7 downto 0);      -- 8-bit inputs from latches A and B
        student_id : in  unsigned(3 downto 0);      -- 4-bit student ID from FSM (unused here)
        OP         : in  unsigned(15 downto 0);     -- 16-bit selector for operation from decoder
        sign       : out std_logic;                 -- is the result negative? (always 0 here)
        R1         : out unsigned(3 downto 0);      -- lower 4 bits of 8-bit result output
        R2         : out unsigned(3 downto 0)       -- higher 4 bits of 8-bit result output
    );
end ALU2;

architecture calculation of ALU2 is
    -- temporary signal declarations
    signal Reg1, Reg2, Result : unsigned(7 downto 0) := (others => '0');
    signal Reg4 : unsigned(0 to 7);  -- (unused, can be removed)
begin

    Reg1 <= A;   -- temporarily store A in Reg1 local variable
    Reg2 <= B;   -- temporarily store B in Reg2 local variable

    process(Clock)
    begin
        if rising_edge(Clock) then
            case OP is

                -- 1) Invert the bit-significance order of A
                --    A(7 downto 0) -> Result(0 downto 7)
                when "0000000000000001" =>
                    Result <= Reg1(0) & Reg1(1) & Reg1(2) & Reg1(3) &
                              Reg1(4) & Reg1(5) & Reg1(6) & Reg1(7);
                    sign <= '0';

                -- 2) Shift A left by 4 bits, input bit = 1 (fill LSBs with '1')
                --    Result = A(3 downto 0) & "1111"
                when "0000000000000010" =>
                    Result <= Reg1(3 downto 0) & "1111";
                    sign   <= '0';

                -- 3) Invert upper four bits of B
                --    Result(7 downto 4) = NOT B(7 downto 4), lower nibble unchanged
                when "0000000000000100" =>
                    Result <= (NOT Reg2(7 downto 4)) & Reg2(3 downto 0);
                    sign   <= '0';

                -- 4) Find Min(A,B)
                when "0000000000001000" =>
                    if Reg1 < Reg2 then
                        Result <= Reg1;
                    else
                        Result <= Reg2;
                    end if;
                    sign <= '0';

                -- 5) (A + B) + 4
                when "0000000000010000" =>
                    Result <= Reg1 + Reg2 + to_unsigned(4, 8);
                    sign   <= '0';

                -- 6) Increment A by 3
                when "0000000000100000" =>
                    Result <= Reg1 + to_unsigned(3, 8);
                    sign   <= '0';

                -- 7) Replace even bits of A with even bits of B
                --    Even bit positions: 0,2,4,6
                --    Result(7 downto 0) = A7 B6 A5 B4 A3 B2 A1 B0
                when "0000000001000000" =>
                    Result <= Reg1(7) & Reg2(6) &
                              Reg1(5) & Reg2(4) &
                              Reg1(3) & Reg2(2) &
                              Reg1(1) & Reg2(0);
                    sign   <= '0';

                -- 8) XNOR A and B
                when "0000000010000000" =>
                    Result <= NOT (Reg1 XOR Reg2);
                    sign   <= '0';

                -- 9) Rotate B to the right by 3 bits (ROR3)
                --    B(7 downto 0) = [a b c d e f g h]
                --    Result        = [f g h a b c d e]
                --    = B(2 downto 0) & B(7 downto 3)
                when "0000000100000000" =>
                    Result <= Reg2(2 downto 0) & Reg2(7 downto 3);
                    sign   <= '0';

                when others =>
                    -- Don’t care, keep previous result
                    Result <= Result;
                    sign   <= '0';
            end case;
        end if;
    end process;

    -- Split 8-bit result into two 4-bit groups for the 7-segment display
    R1 <= Result(3 downto 0);
    R2 <= Result(7 downto 4);

end calculation;
