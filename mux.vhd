-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity mux is
    port ( x, y, s : in bit;
           z : out bit
         );
end entity mux;

architecture mux_arc of mux is
    signal ns, a, b : bit;
begin
    inv0 : entity work.notx
    port map ( x => s
             , y => ns
             );
    inv1 : entity work.andx
    port map ( x => x
             , y => ns
             , z => a
             );
    inv2 : entity work.andx
    port map ( x => y
             , y => s
             , z => b
             );
    inv3 : entity work.orx
    port map ( x => a
             , y => b
             , z => z
             );
end architecture mux_arc;