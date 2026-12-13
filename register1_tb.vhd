library IEEE;
use IEEE.numeric_bit.all;

entity register1_tb is
end entity register1_tb;

architecture sim of register1_tb is
    signal d, ld, clk, expected : bit := '0';
    signal q : bit;
begin

    dut : entity work.register1
    port map ( d0 => d
             , ld => ld
             , clk => clk
             , q0 => q
             );
    
    -- Clock generator
    clk <= not clk after 10 ns;

    -- Load generator
    ld <= not ld after 25.5 ns;

    -- Data generator
    d <= not d after 7.3 ns;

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
        wait for 15 ns;

        for i in 0 to 1000 loop

            assert q = expected
                report "Test failed: d=" & bit'image(d)
                     & ", clk=" & bit'image(clk)
                     & ", ld=" & bit'image(ld)
                     & ", q=" & bit'image(q)
                     & ", expected=" & bit'image(expected)
                     & ", time=" & time'image(now)
                severity error;
            wait for 1 ns;
        end loop;

    report "All tests completed";
    std.env.finish;
    wait;
    end process;

end architecture sim;