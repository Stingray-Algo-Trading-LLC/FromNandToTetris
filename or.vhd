-- library IEEE;
-- use IEEE.std_logic_1164;

entity orx is
    port ( x, y : in bit;
           z : out bit
         );
end entity orx;

architecture orx_arc of orx is
    signal a, b : bit;
begin
    inv0 : entity work.notx
    port map ( x => x
             , y => a 
             );
    inv1 : entity work.notx
    port map ( x => y
             , y => b);
    z <= a nand b;
end architecture orx_arc;