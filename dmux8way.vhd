-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity dmux8way is
    port ( x : in bit;
           sel : in bit_vector (2 downto 0);
           y000, y001, y010, y011
         , y100, y101, y110, y111 : out bit
         );
end entity dmux8way;

architecture dmux8way_arc of dmux8way is
    signal tmp0, tmp1, tmp2, tmp3 : bit;
begin
    inv0 : entity work.dmux4way
    port map ( x => x
             , sel => sel(1 downto 0)
             , y00 => tmp0
             , y01 => tmp1
             , y10 => tmp2
             , y11 => tmp3
             );
    inv1 : entity work.dmux
    port map ( x => tmp0
             , s => sel(2)
             , y => y000
             , z => y100
             );
    inv2 : entity work.dmux
    port map ( x => tmp1
             , s => sel(2)
             , y => y001
             , z => y101
             );
    inv3 : entity work.dmux
    port map ( x => tmp2
             , s => sel(2)
             , y => y010
             , z => y110
             );
    inv4 : entity work.dmux
    port map ( x => tmp3
             , s => sel(2)
             , y => y011
             , z => y111
             );
end architecture dmux8way_arc;