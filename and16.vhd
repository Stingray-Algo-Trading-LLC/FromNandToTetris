-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity and16 is
    port ( xs : in bit_vector ( 15 downto 0 );
           ys : in bit_vector ( 15 downto 0 );
           zs : out bit_vector ( 15 downto 0 )
         );
end entity and16;

architecture and16_arc of and16 is
begin
    inv : entity work.andn
    generic map ( n => 16 )
    port map ( xs => xs
             , ys => ys
             , zs => zs
             );
end architecture and16_arc;