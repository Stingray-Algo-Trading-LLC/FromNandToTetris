library IEEE;
use IEEE.numeric_bit.all;

entity fulladder_tb is
end entity fulladder_tb;

architecture sim of fulladder_tb is
    signal a, b, c : bit := '0';
    signal output : bit_vector (1 downto 0);
begin
    dut : entity work.fulladder
    port map ( x => a
             , y => b
             , ci => c
             , s => output(0)
             , co => output(1)
             );
    
    process
    begin

        for i in 0 to 1 loop
            for j in 0 to 1 loop
                for k in 0 to 1 loop
                    a <= bit'val(i);
                    b <= bit'val(j);
                    c <= bit'val(k);
                    wait for 10 ns;

                    assert output = bit_vector(to_unsigned(i+j+k, 2))
                        report "Test failed, x=" & bit'image(a)
                                & ", y=" & bit'image(b)
                                & ", cin=" & bit'image(c)
                                & ", sum=" & bit'image(output(0))
                                & ", cout=" & bit'image(output(1))
                        severity error;
                end loop;
            end loop;    
        end loop;


    report "All tests completed";
    wait;
    end process;
end architecture sim;
