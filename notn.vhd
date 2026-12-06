library IEEE;
-- use IEEE.std_logic_1164;
use IEEE.numeric_bit.all;

entity notn is
    generic ( n : positive := 16);
    port ( xs : in bit_vector (n - 1 downto 0);
           ys : out bit_vector (n - 1 downto 0)
         );
end entity notn;

architecture notn_arc of notn is
begin
    inv_gen: for i in xs'range generate
        inv: entity work.notx
        port map ( x => xs(i)
                 , y => ys(i)
                 );
    end generate;
end architecture notn_arc;