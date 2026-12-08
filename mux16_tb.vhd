library IEEE;
use IEEE.numeric_bit.all;

entity mux16_tb is
end entity mux16_tb;

architecture sim of mux16_tb is
    signal bs : bit_vector (15 downto 0) := (others => '0');
    signal cs : bit_vector (0 to 15) := (others => '0');
    signal s : bit := '0';
    signal ds : bit_vector (15 downto 0);
begin

    rev : for i in bs'range generate
        cs(i) <= bs(i);
    end generate;

    dut : entity work.mux16
    port map ( xs => bs
             , ys => cs
             , sel => s
             , zs => ds
             );
    

    process 
        variable expected : bit_vector (15 downto 0) := (others => '0');
    begin
        for i in 0 to (2**16)-1 loop
            for j in bit range '0' to '1' loop
                bs <= bit_vector(to_unsigned(i, 16));
                s <= j;

                wait for 10 ns;

                expected := bs when s = '0' else cs;

                assert ds = expected
                    report "Test failed, xs=" & to_string(bs)
                            & ", ys=" & to_string(cs)
                            & ", sel=" & bit'image(s)
                            & ", zs=" & to_string(ds)
                    severity error;

            end loop;
            
        end loop;

    report "All tests complete";
    wait;
    end process;
end architecture sim;