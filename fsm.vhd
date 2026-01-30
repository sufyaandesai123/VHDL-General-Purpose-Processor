library ieee;
use ieee.std_logic_1164.all;

entity fsm is
    port(
        clk           : in  std_logic;
        data_in       : in  std_logic;
        reset         : in  std_logic;
        student_id    : out std_logic_vector(3 downto 0);
        current_state : out std_logic_vector(3 downto 0)
    );
end entity;

architecture Behavior of fsm is

    -- 9 states: s0..s8
    type state_type is (s0, s1, s2, s3, s4, s5, s6, s7, s8);
    signal y : state_type;

begin

    --------------------------------------------------------------------
    -- State register and next-state logic
    -- Goes s0 → s1 → s2 → ... → s8 → s0 when data_in = '1'
    -- Holds state when data_in = '0'
    --------------------------------------------------------------------
    process(clk, reset)
    begin
        if reset = '0' then
            y <= s0;
        elsif (clk'EVENT AND clk = '1') then
            if data_in = '1' then
                case y is
                    when s0 => y <= s1;
                    when s1 => y <= s2;
                    when s2 => y <= s3;
                    when s3 => y <= s4;
                    when s4 => y <= s5;
                    when s5 => y <= s6;
                    when s6 => y <= s7;
                    when s7 => y <= s8;
                    when s8 => y <= s0;
                end case;
            else
                -- data_in = '0' → stay in same state
                y <= y;
            end if;
        end if;
    end process;

    --------------------------------------------------------------------
    -- Output logic (Moore)
    -- Map states to digits of 501306993:
    --
    -- s0 → 5
    -- s1 → 0
    -- s2 → 1
    -- s3 → 3
    -- s4 → 0
    -- s5 → 6
    -- s6 → 9
    -- s7 → 9
    -- s8 → 3
    --------------------------------------------------------------------
    process(y)
    begin
        case y is

            when s0 =>
                current_state <= "0000";   -- 0
                student_id    <= "0101";   -- 5

            when s1 =>
                current_state <= "0001";   -- 1
                student_id    <= "0000";   -- 0

            when s2 =>
                current_state <= "0010";   -- 2
                student_id    <= "0001";   -- 1

            when s3 =>
                current_state <= "0011";   -- 3
                student_id    <= "0011";   -- 3

            when s4 =>
                current_state <= "0100";   -- 4
                student_id    <= "0000";   -- 0

            when s5 =>
                current_state <= "0101";   -- 5
                student_id    <= "0110";   -- 6

            when s6 =>
                current_state <= "0110";   -- 6
                student_id    <= "1001";   -- 9

            when s7 =>
                current_state <= "0111";   -- 7
                student_id    <= "1001";   -- 9

            when s8 =>
                current_state <= "1000";   -- 8
                student_id    <= "0011";   -- 3

        end case;
    end process;

end Behavior;
