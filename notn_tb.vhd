library IEEE;
use IEEE.numeric_bit.all;

entity notn_tb is
    generic ( m : in positive := 16);
end entity notn_tb;

architecture sim of notn_tb is
    signal bs : bit_vector ( m - 1 downto 0) := (others => '0');
    signal cs : bit_vector ( m - 1 downto 0);
begin
    dut : entity work.notn
    generic map ( n => m)
    port map ( xs => bs
             , ys => cs
             );
    
    process
    begin
        for i in 0 to (2**m) - 1 loop
            bs <= bit_vector(to_unsigned(i, m));

            wait for 10 ns;

            assert cs = not bs
                report "Test failed: xs=" & to_string(bs)
                        & ", ys=" & to_string(cs)
                severity error;
        end loop;
    
    report "All tests completed";
    wait;
    end process;

end architecture sim;