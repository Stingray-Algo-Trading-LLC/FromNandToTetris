library IEEE;
use IEEE.numeric_bit.all;

entity alu_tb is
end entity alu_tb;

architecture sim of alu_tb is
    type wordarray is array (natural range <>) of bit_vector;
    signal ctls : wordarray (0 to 17) (5 downto 0) := ( "010101"
                                                      , "111111"
                                                      , "010111"
                                                      , "001100"
                                                      , "100011"
                                                      , "101100"
                                                      , "000011"
                                                      , "111100"
                                                      , "110011"
                                                      , "111110"
                                                      , "111011"
                                                      , "011100"
                                                      , "010011"
                                                      , "010000"
                                                      , "110010"
                                                      , "111000"
                                                      , "000000"
                                                      , "101010"
                                                      );
    signal x : bit_vector (15 downto 0) := (others => '0');
    signal y : bit_vector (0 to 15) := (others => '0');
    signal ctl : bit_vector (5 downto 0) := (others => '0');
    signal zx, nx, zy, ny, f, no : bit := '0';
    signal zr, ng : bit;
    signal z : bit_vector (15 downto 0);
begin
    rev : for i in 0 to 15 generate
        y(i) <= x(i);
    end generate;
    
    zx <= ctl(0);
    nx <= ctl(1);
    zy <= ctl(2);
    ny <= ctl(3);
    f <= ctl(4);
    no <= ctl(5);
    
    dut : entity work.alu
    port map ( x => x
             , y => y
             , zx => zx
             , nx => nx
             , zy => zy
             , ny => ny
             , f => f
             , no => no
             , zr => zr
             , ng => ng
             , z => z
             );
    process
        variable expected_out : bit_vector (15 downto 0);
        variable expected_zr, expected_ng : bit;
        variable expected_outs : wordarray (0 to 17) (15 downto 0);
    begin
        for i in 0 to (2**16)-1 loop
            x <= bit_vector(to_unsigned(i, 16));
            wait for 10 ns;

            expected_outs := ( 0 => bit_vector(to_signed(0, 16))
                             , 1 => bit_vector(to_signed(1, 16))
                             , 2 => bit_vector(to_signed((-1), 16))
                             , 3 => x
                             , 4 => not y
                             , 5 => not x
                             , 6 => y
                             , 7 => bit_vector(-signed(x))
                             , 8 => bit_vector(-signed(y))
                             , 9 => bit_vector(signed(x) + 1)
                             , 10 => bit_vector(signed(y) + 1)
                             , 11 => bit_vector(signed(x) - 1)
                             , 12 => bit_vector(signed(y) - 1)
                             , 13 => bit_vector(signed(x) + signed(y))
                             , 14 => bit_vector(signed(x) - signed(y))
                             , 15 => bit_vector(signed(y) - signed(x))
                             , 16 => x and y
                             , 17 => x or y
                             );


            for j in 0 to ctls'length - 1 loop

                ctl <= ctls(j);
                wait for 10 ns;

                -- if j = 0 then
                --     expected_out := bit_vector(to_signed(0, 16));
                -- elsif j = 1 then
                --     expected_out := bit_vector(to_signed(1, 16));
                -- elsif j = 2 then
                --     expected_out := bit_vector(to_signed((-1), 16));
                -- elsif j = 3 then
                --     expected_out := x;
                -- elsif j = 4 then
                --     expected_out := not y;
                -- elsif j = 5 then
                --     expected_out := not x;
                -- elsif j = 6 then
                --     expected_out := y;
                -- elsif j = 7 then
                --     expected_out := bit_vector(-signed(x));
                -- elsif j = 8 then
                --     expected_out := bit_vector(-signed(y));
                -- elsif j = 9 then
                --     expected_out := bit_vector(signed(x) + 1);
                -- elsif j = 10 then
                --     expected_out := bit_vector(signed(y) + 1);
                -- elsif j = 11 then
                --     expected_out := bit_vector(signed(x) - 1);
                -- elsif j = 12 then
                --     expected_out := bit_vector(signed(y) - 1);
                -- elsif j = 13 then
                --     expected_out := bit_vector(signed(x) + signed(y));
                -- elsif j = 14 then
                --     expected_out := bit_vector(signed(x) - signed(y));
                -- elsif j = 15 then
                --     expected_out := bit_vector(signed(y) - signed(x));
                -- elsif j = 16 then
                --     expected_out := x and y;
                -- elsif j = 17 then
                --     expected_out := x or y;
                -- end if;
                
                expected_zr := '1' when signed(expected_outs(j)) = 0 else '0';
                expected_ng := '1' when signed(expected_outs(j)) < 0 else '0';

                assert z = expected_outs(j)
                    report "Output-Test failed, x=" & to_string(x)
                            & ", y=" & to_string(y)
                            & ", z=" & to_string(z)
                            & ", expected_out=" & to_string(expected_outs(j))
                            & ", controls=" & to_string(ctl)
                    severity error;
                assert zr = expected_zr
                    report "Zero-Test failed, z=" & to_string(z)
                            & ", expected_out=" & to_string(expected_outs(j))
                            & ", zr=" & bit'image(zr)
                            & ", expected_zr=" & bit'image(expected_zr)
                    severity error;
                assert ng = expected_ng
                    report "Negative-Test failed, z=" & to_string(z)
                            & ", expected_out=" & to_string(expected_outs(j))
                            & ", ng=" & bit'image(ng)
                            & ", expected_ng=" & bit'image(expected_ng)
                    severity error;
                        

            end loop;
        end loop;
    report "All tests completed";
    wait;
    end process;

end architecture sim;