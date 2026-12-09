library IEEE;
use IEEE.std_logic_1164.all;

entity dmux4way is
    port ( x : in bit;
           sel : in bit_vector (1 downto 0);
           y00, y01, y10, y11 : out bit
         );
end entity dmux4way;

architecture dmux4way_arc of dmux4way is
    signal tmp0, tmp1 : bit;
begin

    inv0 : entity work.dmux
    port map ( x => x
             , s => sel(0)
             , y => tmp0
             , z => tmp1
             );
    inv1 : entity work.dmux
    port map ( x => tmp0
             , s => sel(1)
             , y => y00
             , z => y10
             );
    inv2 : entity work.dmux
    port map ( x => tmp1
             , s => sel(1)
             , y => y01
             , z => y11
             );

end architecture dmux4way_arc;