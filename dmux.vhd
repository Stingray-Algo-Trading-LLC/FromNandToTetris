-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity dmux is
    port ( x, s : in bit;
           y, z : out bit
         );
end entity dmux;

architecture dmux_arc of dmux is
    signal ns : bit;
begin
    inv0 : entity work.notx
    port map ( x => s
             , y => ns
             );
    inv1 : entity work.andx
    port map ( x => x
             , y => ns
             , z => y
             );
    inv2 : entity work.andx
    port map ( x => x
             , y => s
             , z => z
             );
end architecture dmux_arc;