library IEEE;
use IEEE.numeric_bit.all;

entity inc16_tb is
end entity inc16_tb;

architecture sim of inc16_tb is
    signal a16 : bit_vector ( 15 downto 0 ) := (others => '0');
    signal b16 : bit_vector ( 15 downto 0 );
begin
    dut : entity work.inc16
    port map ( xs => a16
             , ys => b16
             );
        
    process
    begin
        -- Exhuastive
        for i in 0 to (2**16)-1 loop
            a16 <= bit_vector(to_unsigned(i, 16));
            wait for 10 ns;

            assert b16 = bit_vector(unsigned(a16) + 1)
                report "Test failed, xs=" & to_string(a16)
                        & ", ys=" & to_string(b16)
                severity error;
        end loop;
    
    report "All tests completed";
    wait;
    end process;

end architecture sim;