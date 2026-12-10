-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity inc16 is
    port ( xs : in bit_vector;
           ys : out bit_vector
         );
end entity inc16;

architecture inc16_arc of inc16 is
    constant one : bit_vector ( 15 downto 0 ) := (0 => '1', others => '0');
begin
    inv0 : entity work.add16
    port map ( xs => xs
             , ys => one
             , zs => ys
             );
end architecture inc16_arc;