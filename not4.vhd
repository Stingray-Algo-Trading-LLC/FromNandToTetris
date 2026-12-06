-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity not4 is
    port ( xs : in bit_vector (3 downto 0);
           ys : out bit_vector (3 downto 0)
         );
end entity not4;

architecture not4_arc of not4 is
begin
    inv0 : entity work.notx
    port map ( x => xs(0)
             , y => ys(0)
             );
    inv1 : entity work.notx
    port map ( x => xs(1)
             , y => ys(1)
             );
    inv2 : entity work.notx
    port map ( x => xs(2)
             , y => ys(2)
             );
    inv3 : entity work.notx
    port map ( x => xs(3)
             , y => ys(3)
             );

end architecture not4_arc;