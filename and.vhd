-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity andx is
    port ( x, y : in bit;
           z : out bit 
         );
end entity andx;

architecture andx_arc of andx is
begin 
    inv : entity work.notx
    port map ( x => x nand y
             , y => z
             );
end architecture andx_arc;