library IEEE;
use IEEE.numeric_bit.all;

entity register16_tb is
end entity register16_tb;

architecture sim of register16_tb is
    signal d, expected : bit_vector (15 downto 0) := (others => '0');
    signal ld, clk : bit := '0';
    signal q : bit_vector (15 downto 0);
begin

    dut : entity work.register16
    port map ( d => d
             , ld => ld
             , clk => clk
             , q => q
             );
    
    -- Clock generator
    clk <= not clk after 10 ns;

    -- Load generator
    load_gen : process
    begin
        wait for 0.25 ns;
        
        loop
            ld <= not ld;
            wait for 25.5 ns;
        end loop;
    end process;


    -- Reference model
    process (clk)
    begin
        if rising_edge (clk) and ld = '1' then 
            expected <= d;
        end if;
    end process;

    -- Stimulus and verification
    process
    begin
        -- Allow for first rising edge to establish state
        wait for 15.05 ns;

        for i in 0 to 10000 loop

            d <= bit_vector(to_unsigned(i, 16));
            wait for 7.3 ns;

            assert q = expected
                report "Test failed: d=" & to_string(d)
                     & ", clk=" & bit'image(clk)
                     & ", ld=" & bit'image(ld)
                     & ", q=" & to_string(q)
                     & ", expected=" & to_string(expected)
                     & ", time=" & time'image(now)
                severity error;
        end loop;

    report "All tests completed";
    std.env.finish;
    wait;
    end process;

end architecture sim;