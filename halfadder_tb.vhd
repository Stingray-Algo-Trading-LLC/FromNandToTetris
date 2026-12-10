library IEEE;
use IEEE.numeric_bit.all;

entity halfadder_tb is
end entity halfadder_tb;

architecture sim of halfadder_tb is
    signal a, b : bit := '0';
    signal output : bit_vector (1 downto 0);
begin
    dut : entity work.halfadder
    port map ( x => a
             , y => b
             , s => output(0)
             , co => output(1)
             );
    
    process
    begin

        for i in 0 to 1 loop
            for j in 0 to 1 loop
                a <= bit'val(i);
                b <= bit'val(j);
                wait for 10 ns;

                assert output = bit_vector(to_unsigned(i, 2) + to_unsigned(j, 2))
                    report "Test failed, x=" & bit'image(a)
                            & ", y=" & bit'image(b)
                            & ", sum=" & bit'image(output(0))
                            & ", carry=" & bit'image(output(1))
                    severity error;
            end loop;    
        end loop;


    report "All tests completed";
    wait;
    end process;
end architecture sim;
