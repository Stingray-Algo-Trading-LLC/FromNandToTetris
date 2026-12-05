-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity notx_tb is
end entity notx_tb;

architecture sim of notx_tb is
    signal a : bit := '0';
    signal z : bit;

begin
    dut : entity work.notx
        port map ( x => a
                 , y => z
                 );
    process
    begin
        a <= '0';
        wait for 10 ns;

        assert z = '1'
            report "Test 1 failed"
            severity error;

        a <= '1';
        wait for 10 ns;

        assert z = '0'
            report "Test 2 failed"
            severity error;

        wait;
    end process;

end architecture sim;