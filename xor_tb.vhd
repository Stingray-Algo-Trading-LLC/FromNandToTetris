-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity xorx_tb is
end entity xorx_tb;

architecture sim of xorx_tb is
    signal ab : bit_vector (1 downto 0) := "00";
    signal c : bit;
begin
    dut : entity work.xorx
    port map ( x => ab(0)
             , y => ab (1)
             , z => c
             );
    process
    begin
        ab <= "00";
        wait for 10 ns;

        assert c = '0'
            report "Test 0 failed"
            severity error;
        
        ab <= "01";
        wait for 10 ns;

        assert c = '1'
            report "Test 1 failed"
            severity error;
        
        ab <= "10";
        wait for 10 ns;

        assert c = '1'
            report "Test 2 failed"
            severity error;
        
        ab <= "11";
        wait for 10 ns;

        assert c = '0'
            report "Test 3 failed"
            severity error;
    
    wait;
    end process;
end architecture sim;