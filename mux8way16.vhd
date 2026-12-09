-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity mux8way16 is
    port ( xs000, xs001, xs010, xs011
         , xs100, xs101, xs110, xs111 : in bit_vector (15 downto 0);
           sel : in bit_vector (2 downto 0);
           ys : out bit_vector (15 downto 0)
         );
end entity mux8way16;

architecture mux8way16_arc of mux8way16 is
    signal tmp0, tmp1 : bit_vector (15 downto 0);
begin
    inv0 : entity work.mux4way16
    port map ( xs00 => xs000
             , xs01 => xs001
             , xs10 => xs010
             , xs11 => xs011
             , sel =>  sel(1 downto 0)
             , ys => tmp0
             );
    inv1 : entity work.mux4way16
    port map ( xs00 => xs100
             , xs01 => xs101
             , xs10 => xs110
             , xs11 => xs111
             , sel => sel(1 downto 0)
             , ys => tmp1
             );
    inv2 : entity work.mux16
    port map ( xs => tmp0
             , ys => tmp1
             , sel => sel(2)
             , zs => ys
             );
end architecture mux8way16_arc;