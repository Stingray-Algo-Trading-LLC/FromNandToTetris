library IEEE;
use IEEE.std_logic_1164.all;

entity or16 is
    port ( xs : in bit_vector (15 downto 0);
           ys : in bit_vector (15 downto 0);
           zs : out bit_vector (15 downto 0)
         );
end entity or16;

architecture or16_arc of or16 is
begin
    inv : entity work.orn
    generic map ( n => 16 )
    port map ( xs => xs
             , ys => ys
             , zs => zs
             );

end architecture or16_arc;