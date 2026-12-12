-- library IEEE;
-- use IEEE.numeric_bit.all;

entity dflipflop_tb is
end entity dflipflop_tb;

architecture sim of dflipflop_tb is
    signal d, clk, expected : bit := '0';
    signal q : bit;
begin

    dut : entity work.dflipflop
    port map ( d => d
             , clk => clk
             , q => q
             );
    -- Clock generator
    clk <= not clk after 10 ns;

    -- Reference model
    process (clk)
    begin
        if rising_edge (clk) then
            expected <= d;
        end if;
    end process;

    -- Stimulus and verification
    process
    begin
        -- Allow first rising edge to establish state
        wait for 12 ns;

        for i in 0 to 1000 loop
            d <= not d;
            wait for 7 ns;

            assert q = expected
                report "Test failed: d=" & bit'image(d)
                     & ", clk=" & bit'image(clk)
                     & ", q=" & bit'image(q)
                     & ", expected=" & bit'image(expected)
                     & ", time=" & time'image(now)
                severity error;
        end loop;
    
    report "All tests completed";
    std.env.finish;
    wait;
    end process;
   
end architecture sim;