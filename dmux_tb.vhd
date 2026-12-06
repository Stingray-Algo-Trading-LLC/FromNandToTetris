-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity dmux_tb is
end entity dmux_tb;

architecture sim of dmux_tb is
    signal a, b : bit := '0';
    signal c, d : bit;
begin
    dut : entity work.dmux
    port map ( x => a
             , s => b
             , y => c
             , z => d
             );
    
    process
        variable expected_y, expected_z : bit;
    begin

        for i in bit range '0' to '1' loop
            for j in bit range '0' to '1' loop
                a <= i;
                b <= j;

                expected_y := i when j = '0' else '0';
                expected_z := i when j = '1' else '0';
                
                wait for 10 ns;

                assert c = expected_y and d = expected_z
                    report "DMux failed: x=" & bit'image(i)
                            & ", sel=" & bit'image(j)
                    severity error;
            end loop;
        end loop;
    
    report "All tests completed";
    wait;
    end process;

end architecture sim;