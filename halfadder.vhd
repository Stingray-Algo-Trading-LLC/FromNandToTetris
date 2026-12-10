-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity halfadder is
    port ( x : in bit;
           y : in bit;
           s : out bit;
           co : out bit
         );
end entity halfadder;

architecture halfadder_arc of halfadder is
begin
    inv0 : entity work.xorx
    port map ( x => x
             , y => y
             , z => s
             );
    inv1 : entity work.andx
    port map ( x => x
             , y => y
             , z => co
             );

end architecture halfadder_arc;