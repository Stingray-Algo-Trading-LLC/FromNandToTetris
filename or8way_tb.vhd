library IEEE;
use IEEE.numeric_bit.all;

entity or8way_tb is
end entity or8way_tb;

architecture sim of or8way_tb is
    signal bs : bit_vector (7 downto 0) := (others => '0');
    signal c : bit;
begin
    dut : entity work.or8way
    port map ( xs => bs
             , y => c
             );
    process
    begin
        for i in 0 to (2**8)-1 loop
            bs <= bit_vector(to_unsigned(i, 8));

            wait for 10 ns;

            assert c = (or bs)
                report "Test failed: xs=" & to_string(bs)
                        & ", y=" & bit'image(c)
                severity error;

        end loop;
    report "All tests completed";
    wait;
    end process;
end architecture sim;