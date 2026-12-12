-- library IEEE;
-- use IEEE.numeric_bit.all;

entity dlatch_tb is
end entity dlatch_tb;

architecture sim of dlatch_tb is
    signal d, e : bit := '0';
    signal q : bit;
begin
    dut : entity work.dlatch
    port map ( d => d
             , e => e
             , q => q
             );
    
    process
    begin
        -- Initialize q to 1
        d <= '1';
        e <= '1';
        wait for 10 ns;

        assert q = '1'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=1"
            severity error;

        d <= '1';
        e <= '0';
        wait for 10 ns;

        assert q = '1'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=1"
            severity error;

        d <= '0';
        e <= '1';
        wait for 10 ns;
        
        assert q = '0'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=0"
            severity error;
        
        d <= '0';
        e <= '0';
        wait for 10 ns;
        
        assert q = '0'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=0"
            severity error;

    
        d <= '1';
        e <= '0';
        wait for 10 ns;
        
        assert q = '0'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=0"
            severity error;

        d <= '1';
        e <= '1';
        wait for 10 ns;
        
        assert q = '1'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=1"
            severity error;

        d <= '0';
        e <= '0';
        wait for 10 ns;
        
        assert q = '1'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=1"
            severity error;

        d <= '1';
        e <= '0';
        wait for 10 ns;
        
        assert q = '1'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=1"
            severity error;
        
        
        d <= '1';
        e <= '1';
        wait for 10 ns;
        
        assert q = '1'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=1"
            severity error;
        
        d <= '0';
        e <= '0';
        wait for 10 ns;
        
        assert q = '1'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=1"
            severity error;

        d <= '0';
        e <= '1';
        wait for 10 ns;
        
        assert q = '0'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=0"
            severity error;

        d <= '0';
        e <= '0';
        wait for 10 ns;
        
        assert q = '0'
            report "Test failed, d=" & bit'image(d)
                    & ", e=" & bit'image(e)
                    & ", q=" & bit'image(q)
                    & ", expected_q=0"
            severity error;

    report "All tests completed";
    wait;
    end process;
    
end architecture sim;