library IEEE;
-- use IEEE.std_logic_1164.all;
use IEEE.numeric_bit.all;

entity not4_tb is
end entity not4_tb;

architecture sim of not4_tb is
    signal bs : bit_vector (3 downto 0) := "0000";
    signal cs : bit_vector (3 downto 0);
begin
    dut : entity work.not4
    port map ( xs => bs
             , ys => cs
             );
    process
    begin
        for i in 0 to 15 loop
            bs <= bit_vector(to_unsigned(i, 4));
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