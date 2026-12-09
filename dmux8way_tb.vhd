library IEEE;
use IEEE.numeric_bit.all;

entity dmux8way_tb is
end entity dmux8way_tb;

architecture sim of dmux8way_tb is
    signal a : bit := '0';
    signal sel : bit_vector (2 downto 0) := "000";
    signal ys : bit_vector (7 downto 0);
begin
    dut : entity work.dmux8way
    port map ( x => a
             , sel => sel
             , y000 => ys(0)
             , y001 => ys(1)
             , y010 => ys(2)
             , y011 => ys(3)
             , y100 => ys(4)
             , y101 => ys(5)
             , y110 => ys(6)
             , y111 => ys(7)
             );
    
    process
        variable expected : bit_vector (7 downto 0);
    begin
        for i in bit range '0' to '1' loop
            for j in 0 to 7 loop
                a <= i;
                sel <= bit_vector(to_unsigned(j, 3));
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