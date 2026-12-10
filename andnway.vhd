-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity andnway is
    generic ( n : positive := 4 );
    port ( xs : in bit_vector ( n - 1 downto 0 );
           y : out bit
         );
end entity andnway;

architecture andnway_arc of andnway is
    signal tmps : bit_vector ( n - 1 downto 0 ) := (others => '0');
begin

    tmps(0) <= xs(0);

    inv_gen : for i in 1 to (n - 1) generate
        inv : entity work.andx
        port map ( x => xs(i)
                 , y => tmps(i - 1)
                 , z => tmps(i)
                 );
    end generate;
    y <= tmps(n - 1);
end architecture andnway_arc;