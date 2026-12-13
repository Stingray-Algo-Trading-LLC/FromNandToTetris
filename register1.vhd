-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity register1 is
    port ( d0 : in bit;
           ld : in bit;
           clk : in bit;
           q0 : out bit
         );
end entity register1;
    
architecture rtl of register1 is
    signal y : bit;
begin

    mux_inst : entity work.mux
    port map ( x => q0
             , y => d0
             , s => ld
             , z => y
             );
    
    dff_inst : entity work.dflipflop
    port map ( d => y
             , clk => clk
             , q => q0
             );
end architecture rtl;