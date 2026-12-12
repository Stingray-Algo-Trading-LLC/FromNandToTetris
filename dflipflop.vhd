-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity dflipflop is
    port ( d : in bit;
           clk : in bit;
           q : out bit
         );
end entity dflipflop;

architecture rtl of dflipflop is
    signal nclk, q0 : bit;
begin
    not_inst : entity work.notx
    port map ( x => clk
             , y => nclk
             );

    dlatch_inst0 : entity work.dlatch
    port map ( d => d
             , e => nclk
             , q => q0
             );
    
    dlatch_inst1 : entity work.dlatch
    port map ( d => q0
             , e => clk
             , q => q
             );
    
end architecture rtl;