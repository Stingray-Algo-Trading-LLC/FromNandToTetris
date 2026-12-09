library IEEE;
use IEEE.numeric_bit.all;

entity  mux4way16_tb is
end entity mux4way16_tb;

architecture sim of mux4way16_tb is
    signal b00, b10 : bit_vector (15 downto 0) := (others => '0');
    signal b01, b11 : bit_vector (0 to 15) := (others => '0');
    signal sel : bit_vector (1 downto 0) := "00";
    signal cs : bit_vector (15 downto 0);

begin
    rev : for i in 0 to 15 generate
        b01(i) <= b00(i);
        b11(i) <= b10(i);
    end generate;

    dut : entity work.mux4way16
    port map ( xs00 => b00
             , xs01 => b01
             , xs10 => b10
             , xs11 => b11
             , sel => sel
             , ys => cs
             );
    process
        variable expected : bit_vector (15 downto 0);
    begin
        for i in 0 to (2**16)-1 loop
            for j in 0 to 3 loop

                b00 <= bit_vector(to_unsigned(i, 16));
                b10 <= not bit_vector(to_unsigned(i, 16));
                sel <= bit_vector(to_unsigned(j, 2));

                wait for 10 ns;

                expected := b00 when sel = "00" else
                            b01 when sel = "01" else
                            b10 when sel = "10" else
                            b11;

                assert cs = expected
                    report "Test failed, xs00=" & to_string(b00)
                            & ", xs01=" & to_string(b01)
                            & ", xs10=" & to_string(b10)
                            & ", xs11=" & to_string(b11)
                            & ", sel=" & to_string(sel)
                            & ", ys=" & to_string(cs)
                    severity error;
            
            end loop;
        end loop;
    report "All tests completed";
    wait;
    end process;

end architecture sim;