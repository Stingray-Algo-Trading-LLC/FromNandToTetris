-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity mux_tb is
end entity mux_tb;

architecture sim of mux_tb is
    signal a, b, c : bit := '0';
    signal d : bit;
begin
    dut : entity work.mux
    port map ( x => a
             , y => b
             , s => c
             , z => d
             );
    process
        variable expected : bit;
    begin

        for i in bit range '0' to '1' loop
            for j in bit range '0' to '1' loop
                for k in bit range '0' to '1' loop

                    a <= i;
                    b <= j;
                    c <= k;

                    expected := i when k = '0' else j;
                    
                    wait for 10 ns;

                    assert d = expected
                        report "Mux failed: x=" & bit'image(i)
                                & ", y=" & bit'image(j)
                                & ", sel=" & bit'image(k)
                        severity error;
                end loop;
            end loop;
        end loop;
        
    
    report "All tests completed";
    wait;
    end process;
end architecture sim;