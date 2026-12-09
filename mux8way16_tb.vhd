library IEEE;
use IEEE.numeric_bit.all;

entity mux8way16_tb is
end entity mux8way16_tb;

architecture sim of mux8way16_tb is
    signal b000, b001, b010, b011 : bit_vector (15 downto 0) := (others => '0');
    signal b100, b101, b110, b111 : bit_vector (0 to 15) := (others => '0');
    signal sel : bit_vector (2 downto 0);
    signal cs : bit_vector (15 downto 0);
begin
    rev : for i in 0 to 15 generate
        b100(i) <= b000(i);
        b101(i) <= b001(i);
        b110(i) <= b010(i);
        b111(i) <= b011(i);
    end generate;
    
    b001 <= not b000;
    b010(7 downto 0) <= not b000 (7 downto 0);
    b011(15 downto 8) <= not b000 (15 downto 8);

    dut : entity work.mux8way16
    port map ( xs000 => b000
             , xs001 => b001
             , xs010 => b010
             , xs011 => b011
             , xs100 => b100
             , xs101 => b101
             , xs110 => b110
             , xs111 => b111
             , sel => sel
             , ys => cs
             );
    
    process
       variable expected : bit_vector ( 15 downto 0 );
    begin
        for i in 0 to (2**16)-1 loop
            for j in 0 to 7 loop
                b000 <= bit_vector(to_unsigned(i, 16));
                sel <= bit_vector(to_unsigned(j, 3));
                wait for 10 ns;

                expected := b000 when sel="000" else
                            b001 when sel="001" else
                            b010 when sel="010" else
                            b011 when sel="011" else
                            b100 when sel="100" else
                            b101 when sel="101" else
                            b110 when sel="110" else
                            b111;

                assert cs = expected
                    report "Test failed, xs000=" & to_string(b000)
                            & ", xs001=" & to_string(b001)
                            & ", xs010=" & to_string(b010)
                            & ", xs011=" & to_string(b011)
                            & ", xs100=" & to_string(b100)
                            & ", xs101=" & to_string(b101)
                            & ", xs110=" & to_string(b110)
                            & ", xs111=" & to_string(b111)
                            & ", sel=" & to_string(sel)
                            & ", ys=" & to_string(cs)
                    severity error;
            end loop;
        end loop;
    report "All tests completed";
    wait;
    end process;

end architecture sim;