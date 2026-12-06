-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity not16 is
    port ( xs : in bit_vector (15 downto 0);
           ys : out bit_vector (15 downto 0)
         );
end entity not16;

architecture not16_arc of not16 is
begin
    inv16 : entity work.notn
    generic map ( n => 16)
    port map ( xs => xs
             , ys => ys
             );
end architecture not16_arc;