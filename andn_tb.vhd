library IEEE;
use IEEE.numeric_bit.all;

entity andn_tb is
    generic ( m : positive := 8 );
end entity andn_tb;

architecture sim of andn_tb is
    signal bs, cs : bit_vector ( m - 1 downto 0) := (others => '0');
    signal ds : bit_vector ( m - 1 downto 0 ); 
begin
    dut : entity work.andn
    generic map ( n => m )
    port map ( xs => bs
             , ys => cs
             , zs => ds
             );
    process
    begin
        for i in 0 to (2**m) - 1 loop
            for j in 0 to (2**m) - 1 loop
                bs <= bit_vector(to_unsigned(i, m));
                cs <= bit_vector(to_unsigned(j, m));

                wait for 10 ns;

                assert ds = (bs and cs)
                    report "Test failed: xs=" & to_string(bs) 
                            & ", ys=" & to_string(cs)
                            & ", zs=" & to_string(ds)
                    severity error;
                    
            end loop;
        end loop;
    
    report "All tests completed";
    wait;
    end process;
end architecture sim;