-- library IEEE;
-- use IEEE.std_logic_1164;

entity xorx is
    port ( x, y : in bit;
           z : out bit
         );
end entity xorx;

architecture xorx_arc of xorx is
    signal nx, ny, a, b  : bit;
begin
    inv0 : entity work.notx
    port map ( x => x
             , y => nx
             );
    inv1 : entity work.notx
    port map ( x => y
             , y => ny
             );
    inv2 : entity work.andx
    port map ( x => nx
             , y => y
             , z => a
             );
    inv3 : entity work.andx
    port map ( x => x
             , y => ny
             , z => b
             );
    inv4 : entity work.orx
    port map ( x => a
             , y => b
             , z => z
             );
end architecture xorx_arc;