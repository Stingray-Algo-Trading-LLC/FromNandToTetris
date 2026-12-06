library IEEE;
use IEEE.numeric_bit.all;

entity not16_tb is
end entity not16_tb;

architecture sim0 of not16_tb is
    signal bs : bit_vector (15 downto 0) := (others => '0');
    signal cs : bit_vector (15 downto 0);
begin
    dut : entity work.not16
    port map ( xs => bs
             , ys => cs
             );
    process
    begin
        for i in 0 to (2**16)-1 loop
            bs <= bit_vector(to_unsigned(i, 16));

            wait for 10 ns;

            assert cs = not bs
                report "Test failed: xs=" & to_string(bs)
                        & ", ys=" & to_string(cs)
                severity error;
        end loop;
    
    report "All tests completed";
    wait;
    end process;
end architecture sim0;

architecture sim1 of not16_tb is
begin
    tb : entity work.notn_tb
    generic map ( m => 16);
end architecture sim1;