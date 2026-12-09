library IEEE;
use IEEE.numeric_bit.all;

entity dmux4way_tb is
end entity dmux4way_tb;

architecture sim of dmux4way_tb is
    signal a : bit := '0';
    signal sel : bit_vector (1 downto 0) := "00";
    signal ys : bit_vector (3 downto 0);
begin
    dut : entity work.dmux4way
    port map ( x => a
             , sel => sel
             , y00 => ys(0)
             , y01 => ys(1)
             , y10 => ys(2)
             , y11 => ys(3)
             );
    
    process
        variable expected : bit_vector (3 downto 0);
    begin
        for i in bit range '0' to '1' loop
            for j in 0 to 3 loop
                a <= i;
                sel <= bit_vector(to_unsigned(j, 2));
                wait for 10 ns;

                expected := (others => '0');
                expected(j) := i;

                assert ys = expected
                    report "Test failed, x=" & bit'image(a)
                            & ", sel=" & to_string(sel)
                            & ", ys=" & to_string(ys)
                    severity error;

            end loop;
        end loop;
    report "All tests completed";
    wait;
    end process;

end architecture sim;