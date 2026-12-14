library IEEE;
use IEEE.numeric_bit.all;

entity ram8_tb is
end entity ram8_tb;

architecture sim of ram8_tb is
    type wordarray is array (7 downto 0) of bit_vector(15 downto 0);
    signal expected : wordarray := (others => (others => '0'));
    signal d : bit_vector (15 downto 0) := (others => '0');
    signal addr : bit_vector (2 downto 0) := (others => '0');
    signal ld, clk : bit := '0';
    signal q : bit_vector (15 downto 0);
begin

    dut : entity work.ram8
    port map ( d => d
             , addr => addr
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
        variable idx : integer;
    begin
        idx := to_integer(unsigned(addr));
        if rising_edge (clk) and ld = '1' then
            expected(idx) <= d;
        end if;

    end process;

    -- Verification
    verification : process
        variable idx : integer;
    begin
        wait for 15.075 ns;

        loop
        idx := to_integer(unsigned(addr));
        assert q = expected(idx)
                    report "Test failed: d=" & to_string(d)
                        & ", addr=" & to_string(addr)
                        & ", clk=" & bit'image(clk)
                        & ", ld=" & bit'image(ld)
                        & ", q=" & to_string(q)
                        & ", expected=" & to_string(expected(idx))
                        & ", time=" & time'image(now)
                    severity error;
        wait for 1 ns;
        end loop;

    end process;

    -- Stimulus
    process
    begin
        -- Allow for first rising edge to establish state
        wait for 15.05 ns;

        for i in 0 to 10000 loop
            for j in 0 to 7 loop
                d <= bit_vector(to_unsigned((i*8+j) mod (2**16), 16));
                addr <= bit_vector(to_unsigned(j, 3));
                wait for 7.3 ns;
            end loop;
        end loop;

    report "All tests completed";
    std.env.finish;
    wait;
    end process;

end architecture sim;