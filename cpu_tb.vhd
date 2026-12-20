library IEEE;
use IEEE.numeric_bit.all;

entity cpu_tb is
end entity cpu_tb;

architecture sim of cpu_tb is
    signal inM, instr, outM : bit_vector (15 downto 0);
    signal rst, clk, writeM : bit;
    signal addressM, pc : bit_vector (14 downto 0);
begin
    dut : entity work.cpu
    port map ( inM => inM
             , instr => instr
             , rst => rst
             , clk => clk
             , writeM => writeM
             , outM => outM
             , addressM => addressM
             , pc => pc
             );
    
    clk <= not clk after 10 ns;

    process
        variable expected_outM : bit_vector (15 downto 0);
        variable expected_writeM : bit;
        variable expected_addressM, expected_pc : bit_vector (14 downto 0);
    begin
        wait for 15.05 ns;
        -- CPU starts at instruction address 0
        wait until falling_edge(clk);

        rst <= '1';
        expected_pc := (others => '0');
        expected_writeM := '0';
        wait for 1 ns;

        assert pc /= expected_pc
            report "Failed Reset Test 0, rst=" & bit'image(rst)
                    & ", pc=" & to_string(pc)
                    & ", expected_pc=" & to_string(expected_pc)
            severity error;

        wait until rising_edge(clk);
        wait for 1 ns;

        assert pc = expected_pc and writeM = expected_writeM
            report "Failed Reset Test 1, rst=" & bit'image(rst)
                    & ", pc=" & to_string(pc)
                    & ", expected_pc=" & to_string(expected_pc)
                    & ", writeM=" & bit'image(writeM)
                    & ", expected_writeM=" & bit'image(expected_writeM)
            severity error;

        -- A-Instruction
        wait until falling_edge(clk);

        rst <= '0';
        instr <= "0000000000001011"; -- @11
        expected_pc := bit_vector(to_unsigned(1, 15));
        expected_addressM := bit_vector(to_unsigned(11, 15));
        expected_writeM := '0';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert pc = expected_pc and addressM = expected_addressM and writeM = expected_writeM
            report "Failed A-instruction Test 0, instruction=" & to_string(instr) 
                    & ", pc=" & to_string(pc)
                    & ", expected_pc=" & to_string(expected_pc)
                    & ", addressM=" & to_string(addressM)
                    & ", expected_addressM=" & to_string(expected_addressM)
                    & ", writeM=" & bit'image(writeM)
                    & ", expected_writeM=" & bit'image(expected_writeM)
            severity error;
        
        -- C-Instruction
        wait until falling_edge(clk);

        rst <= '0';
        instr <= "1110110111100000"; -- A=A+1
        expected_pc := bit_vector(to_unsigned(2, 15));
        expected_addressM := bit_vector(to_unsigned(12, 15));
        expected_writeM := '0';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert pc = expected_pc and addressM = expected_addressM and writeM = expected_writeM
            report "Failed C-instruction Test 0, instruction=" & to_string(instr) 
                    & ", pc=" & to_string(pc)
                    & ", expected_pc=" & to_string(expected_pc)
                    & ", addressM=" & to_string(addressM)
                    & ", expected_addressM=" & to_string(expected_addressM)
                    & ", writeM=" & bit'image(writeM)
                    & ", expected_writeM=" & bit'image(expected_writeM)
            severity error;

        wait until falling_edge(clk);

        rst <= '0';
        instr <= "1110110111100001"; -- A=A+1;JGT
        expected_pc := bit_vector(to_unsigned(12, 15));
        expected_addressM := bit_vector(to_unsigned(13, 15));
        expected_writeM := '0';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert pc = expected_pc and addressM = expected_addressM and writeM = expected_writeM
            report "Failed C-instruction Test 1, instruction=" & to_string(instr) 
                    & ", pc=" & to_string(pc)
                    & ", expected_pc=" & to_string(expected_pc)
                    & ", addressM=" & to_string(addressM)
                    & ", expected_addressM=" & to_string(expected_addressM)
                    & ", writeM=" & bit'image(writeM)
                    & ", expected_writeM=" & bit'image(expected_writeM)
            severity error;

        wait until falling_edge(clk);

        rst <= '0';
        instr <= "1110110010100001"; -- A=A-1;JEQ
        expected_pc := bit_vector(to_unsigned(13, 15));
        expected_addressM := bit_vector(to_unsigned(12, 15));
        expected_writeM := '0';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert pc = expected_pc and addressM = expected_addressM and writeM = expected_writeM
            report "Failed C-instruction Test 2, instruction=" & to_string(instr) 
                    & ", pc=" & to_string(pc)
                    & ", expected_pc=" & to_string(expected_pc)
                    & ", addressM=" & to_string(addressM)
                    & ", expected_addressM=" & to_string(expected_addressM)
                    & ", writeM=" & bit'image(writeM)
                    & ", expected_writeM=" & bit'image(expected_writeM)
            severity error;
    
    report "All tests completed";
    std.env.finish;
    wait;   
    end process;
end architecture sim;