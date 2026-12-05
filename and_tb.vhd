-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity andx_tb is
end entity andx_tb;

architecture sim of andx_tb is
    signal a, b : bit := '0';
    signal c : bit;
begin

    dut : entity work.andx
    port map ( x => a
             , y => b
             , z => c
             );
    process
    begin
        a <= '0';
        b <= '0';
        wait for 10 ns;

        assert c = '0'
            report "Test 0 failed"
            severity error;
        
        a <= '1';
        b <= '0';
        wait for 10 ns;

        assert c = '0'
            report "Test 1 failed"
            severity error;
        
        a <= '0';
        b <= '1';

        wait for 10 ns;
        
        assert c = '0'
            report "Test 2 failed"
            severity error;
        
        a <= '1';
        b <= '1';

        wait for 10 ns;
        
        assert c = '1'
            report "Test 3 failed"
            severity error;
        wait;
    end process;
end architecture sim;