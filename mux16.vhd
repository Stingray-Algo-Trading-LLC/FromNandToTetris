-- library IEEE;
-- use IEEE.numeric_bit.all;

entity mux16 is
    port ( xs : in bit_vector (15 downto 0);
           ys : in bit_vector (15 downto 0);
           sel : in bit;
           zs : out bit_vector (15 downto 0)
         );
end entity mux16;

architecture mux16_arc of mux16 is
begin
    inv_gen : for i in xs'range generate
        inv : entity work.mux
        port map ( x => xs(i)
                 , y => ys(i)
                 , s => sel
                 , z => zs(i)
                 );
    end generate;

end architecture mux16_arc;