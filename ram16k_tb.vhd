library IEEE;
use IEEE.numeric_bit.all;

entity ram16k_tb is
end entity ram16k_tb;

architecture sim of ram16k_tb is
    type wordarray is array (16383 downto 0) of bit_vector(15 downto 0);
    signal expected : wordarray := (others => (others => '0'));
    signal d : bit_vector (15 downto 0) := (others => '0');
    signal addr : bit_vector (13 downto 0) := (others => '0');
    signal ld, clk : bit := '0';
    signal q : bit_vector (15 downto 0);
begin

    dut : entity work.ram16k
    port map ( d => d
             , addr => addr
             , ld => ld
             , clk => clk
             , q => q
             );
    
    -- Clock generator
    clk <= not clk after 10 ns;


    -- Reference model
    process (clk)
        variable idx : integer;
    begin
        idx := to_integer(unsigned(addr));
        if rising_edge (clk) and ld = '1' then
            expected(idx) <= d;
        end if;

    end process;


    -- Stimulus
    stimulus : process
        constant depth : positive := 2**addr'length;
        constant bank_size : positive := depth / 4;
    begin
        for p in 0 to 2 loop

            -- Write Test
            ld <= '1';

            for j in 0 to 3 loop
                for k in 0 to 1 loop

                    wait until falling_edge(clk);

                    addr <= bit_vector(to_unsigned(j*bank_size+k*(bank_size-1), addr'length));

                    case p is
                        when 0 => 
                            d <= bit_vector(to_unsigned(j, 16));
                        when 1 =>
                            d <= not bit_vector(to_unsigned(j, 16));
                        when 2 =>
                            d <= X"AAAA";
                        when others =>
                            null;
                    end case;

                    wait until rising_edge(clk);
                    wait for 1 ns;

                    assert q = expected(to_integer(unsigned(addr)))
                    report "Write test failed: addr="
                            & to_string(addr)
                    severity error;
                end loop;
            end loop;

            --  Read Test
            ld <= '0';

            for j in 0 to 3 loop
                for k in 0 to 1 loop
                    wait until falling_edge(clk);

                    addr <= bit_vector(to_unsigned(j*bank_size+k*(bank_size-1), addr'length));

                    d <= not expected(j);

                    wait for 1 ns;

                    assert q = expected(to_integer(unsigned(addr)))
                    report "Read test failed: addr="
                            & to_string(addr)
                    severity error;

                    wait until rising_edge(clk);
                    wait for 1 ns;

                    assert q = expected(to_integer(unsigned(addr)))
                        report "Retention test failed: addr="
                                & to_string(addr)
                        severity error;
                end loop;
            end loop;

        end loop;

    report "All tests completed";
    std.env.finish;
    wait;
    end process;

end architecture sim;