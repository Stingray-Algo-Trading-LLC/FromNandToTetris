library IEEE;
use IEEE.numeric_bit.all;

entity andnway_tb is
    generic ( m : positive := 4 );
end entity andnway_tb;

architecture sim of andnway_tb is
    signal bs : bit_vector ( m - 1 downto 0 ) := (others => '0');
    signal c : bit;
begin
    dut : entity work.andnway
    generic map ( n => m )
    port map ( xs => bs
             , y => c
             );
    process
    begin
        for i in 0 to (2**m)-1 loop
            bs <= bit_vector(to_unsigned(i, m));
            wait for 10 ns;

            assert c = and bs
                report "Test failed: xs=" & to_string(bs)
                        & ", y=" & bit'image(c)
                severity error;
        end loop;
    report "All tests completed";
    wait;
    end process;
end architecture sim;