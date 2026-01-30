LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY ACOMPARE IS
    PORT (
        A          : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); -- 2 BCD digits of A
        student_id : IN  STD_LOGIC_VECTOR(3 DOWNTO 0); -- FSM output
        Q          : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)  -- 'y' / 'n' flag (encoded)
    );
END ACOMPARE;

ARCHITECTURE Behavior OF ACOMPARE IS
BEGIN

    PROCESS (A, student_id)
    BEGIN
        -- Check upper or lower nibble of A against student_id
        IF (A(7 DOWNTO 4) = student_id) OR (A(3 DOWNTO 0) = student_id) THEN
            Q <= "0001";   -- 'y' : at least one digit of A matches student_id
        ELSE
            Q <= "0000";   -- 'n' : no digits match
        END IF;
    END PROCESS;

END Behavior;