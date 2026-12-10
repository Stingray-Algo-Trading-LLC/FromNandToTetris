-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity add16 is
    port ( xs, ys : in bit_vector (15 downto 0);
           zs : out bit_vector (15 downto 0)
         );
end entity add16;

architecture add16_arc of add16 is
    signal couts : bit_vector ( 16 downto 0) := (others => '0');
begin
    inv_gen : for i in 0 to 15 generate
        inv : entity work.fulladder
        port map ( x => xs(i)
                 , y => ys(i)
                 , ci => couts(i)
                 , s => zs(i)
                 , co => couts(i + 1)
                 );
    end generate;
    
end architecture add16_arc;