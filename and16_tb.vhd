library IEEE;
use IEEE.numeric_bit.all;

entity and16_tb is
end entity and16_tb;

architecture sim of and16_tb is
    signal bs : bit_vector ( 15 downto 0 ) := (others => '0');
    signal cs : bit_vector ( 0 to 15 ) := (others => '0');
    signal ds : bit_vector ( 15 downto 0 );
begin
    rev : for i in bs'range generate
        cs(i) <= bs(i);
    end generate;

    dut : entity work.and16
    port map ( xs => bs
             , ys => cs
             , zs => ds
             );
    
    process
    begin
        -- Non-exhuastive test
        for i in 0 to (2**16) - 1 loop
            bs <= bit_vector(to_unsigned(i, 16));
            
            wait for 10 ns;

            assert ds = (bs and cs)

                report "Test failed: xs=" & to_string(bs)
                        & ", ys=" & to_string(cs)
                        & ", zs=" & to_string(ds)
                severity error;
        end loop;
    report "All tests completed";
    wait;
    end process;

end architecture sim;