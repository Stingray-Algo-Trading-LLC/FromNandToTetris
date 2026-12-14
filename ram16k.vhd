-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity ram16k is
    port ( d : in bit_vector (15 downto 0);
           addr : in bit_vector (13 downto 0);
           ld : in bit;
           clk : in bit;
           q : out bit_vector (15 downto 0)
         );
end entity ram16k;

architecture rtl of ram16k is
    type wordarray is array (3 downto 0) of bit_vector (15 downto 0);
    signal qss : wordarray;
    signal lds : bit_vector (3 downto 0);
begin

    dmux_inst : entity work.dmux4way
    port map ( x => ld
             , sel => addr(13 downto 12)
             , y00 => lds(0)
             , y01 => lds(1)
             , y10 => lds(2)
             , y11 => lds(3)
             );
    reg4k_gen : for i in 0 to 3 generate
        ram4k_inst : entity work.ram4k
        port map ( d => d
                 , addr => addr(11 downto 0)
                 , ld => lds(i)
                 , clk => clk
                 , q => qss(i)
                 );
    end generate;

    mux_inst : entity work.mux4way16
    port map ( xs00 => qss(0)
             , xs01 => qss(1)
             , xs10 => qss(2)
             , xs11 => qss(3)
             , sel => addr(13 downto 12)
             , ys => q
             );

end architecture rtl;