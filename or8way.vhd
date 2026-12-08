-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity or8way is
    port ( xs : in bit_vector (7 downto 0);
           y : out bit
         );
end entity or8way;

architecture or8way_arc of or8way is
    signal zs : bit_vector (7 downto 0) := (others => '0');
begin
    zs(0) <= xs(0);
    inv_gen : for i in 1 to 7 generate
        inv : entity work.orx
        port map ( x => xs(i)
                 , y => zs(i - 1)
                 , z => zs(i)
                 );
    end generate;
    y <= zs(7);
end architecture or8way_arc;