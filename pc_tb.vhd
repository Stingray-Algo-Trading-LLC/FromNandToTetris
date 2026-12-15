library IEEE;
use IEEE.numeric_bit.all;

entity pc_tb is
end entity pc_tb;

architecture sim of pc_tb is
    signal expected :  bit_vector(15 downto 0) := (others => '0');
    signal d : bit_vector (15 downto 0) := (others => '0');
    signal ctls : bit_vector(2 downto 0) := (others => '0');
    signal ld, rst, inc, clk : bit := '0';
    signal q : bit_vector (15 downto 0);
begin
    rst <= ctls(0);
    ld <= ctls(1);
    inc <= ctls(2);

    dut : entity work.pc
    port map ( d => d
             , ld => ld
             , rst => rst
             , inc => inc
             , clk => clk
             , q => q
             );
    
    -- Clock generator
    clk <= not clk after 10 ns;


    -- Reference model
    process (clk)
    begin
        if rising_edge (clk) and rst = '1' then
            expected <= (others => '0'); 
        elsif rising_edge (clk) and ld = '1' then
            expected <= d;
        elsif rising_edge (clk) and inc = '1' then
            expected <= bit_vector(signed(expected)+1);
        end if;

    end process;


    -- Stimulus
    stimulus : process
    begin
        wait for 15.5 ns;

        for i in 0 to (2**16)-1 loop

            for j in 0 to 7 loop

                wait until falling_edge(clk);

                d <= bit_vector(to_unsigned(i, 16));
                ctls <= bit_vector(to_unsigned(j, 3));
                wait until rising_edge(clk);
                wait for 1 ns;

                assert q = expected
                    report "Test failed, d=" & integer'image(to_integer(signed(d)))
                            & ", rst=" & bit'image(ctls(0))
                            & ", ld=" & bit'image(ctls(1))
                            & ", inc=" & bit'image(ctls(2))
                            & ", q=" & integer'image(to_integer(signed(q)))
                            & ", expected=" & integer'image(to_integer(signed(expected)))
                    severity error;
                
            end loop;

        end loop;

    report "All tests completed";
    std.env.finish;
    wait;
    end process;

end architecture sim;