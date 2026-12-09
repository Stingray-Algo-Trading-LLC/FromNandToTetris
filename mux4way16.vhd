-- library IEEE;
-- use IEEE.std_logic_1164.all

entity mux4way16 is
    port ( xs00, xs01, xs10, xs11 : in bit_vector (15 downto 0);
           sel : in bit_vector (1 downto 0);
           ys : out bit_vector (15 downto 0)
         );
end entity mux4way16;

architecture mux4way16_arc of mux4way16 is
    signal tmp0, tmp1 : bit_vector (15 downto 0) := (others => '0');
begin
    inv0 : entity work.mux16
    port map ( xs => xs00
             , ys => xs01
             , sel => sel(0)
             , zs => tmp0
             );
    inv1 : entity work.mux16
    port map ( xs => xs10
             , ys => xs11
             , sel => sel(0)
             , zs => tmp1
             );
    inv2 : entity work.mux16
    port map ( xs => tmp0
             , ys => tmp1
             , sel => sel(1)
             , zs => ys
             );

end architecture mux4way16_arc;