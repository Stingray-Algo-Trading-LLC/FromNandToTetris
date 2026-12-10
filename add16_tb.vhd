library IEEE;
use IEEE.numeric_bit.all;

entity add16_tb is
end entity add16_tb;

architecture sim of add16_tb is
    signal a16 : bit_vector ( 15 downto 0 ) := (others => '0');
    signal b16 : bit_vector ( 0 to 15 ) := (others => '0');
    signal c16 : bit_vector ( 15 downto 0 );
begin
    rev : for i in 0 to 15 generate
        b16(i) <= a16(i);
    end generate;

    dut : entity work.add16
    port map ( xs => a16
             , ys => b16
             , zs => c16
             );
    
    process
    begin
        for i in 0 to (2**16)-1 loop
            a16 <= bit_vector(to_unsigned(i, 16));
            wait for 10 ns;

            assert c16 = bit_vector(unsigned(a16) + unsigned(b16))
                report "Test failed: xs=" & to_string(a16)
                        & ", ys=" & to_string(b16)
                        & ", zs=" & to_string(c16)
                severity error;
        end loop;
    report "All tests completed";
    wait;
    end process;

end architecture sim;