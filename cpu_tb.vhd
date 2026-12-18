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
end architecture sim;