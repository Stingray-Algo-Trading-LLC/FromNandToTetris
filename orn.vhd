-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity orn is
    generic ( n : positive := 8 );
    port ( xs : in bit_vector ( n - 1 downto 0 );
           ys : in bit_vector ( n - 1 downto 0 );
           zs : out bit_vector ( n - 1 downto 0)
         );
end entity orn;

architecture orn_arc of orn is
begin

    inv_gen : for i in xs'range generate
        inv : entity work.orx
        port map ( x => xs(i)
                 , y => ys(i)
                 , z => zs(i)
                 );
    end generate;
        
end architecture orn_arc;