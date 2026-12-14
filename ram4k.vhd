-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity ram4k is
    port ( d : in bit_vector (15 downto 0);
           addr : in bit_vector (11 downto 0);
           ld : in bit;
           clk : in bit;
           q : out bit_vector (15 downto 0)
         );
end entity ram4k;

architecture rtl of ram4k is
    type wordarray is array (7 downto 0) of bit_vector (15 downto 0);
    signal qss : wordarray;
    signal lds : bit_vector (7 downto 0);
begin

    dmux_inst : entity work.dmux8way
    port map ( x => ld
             , sel => addr(11 downto 9)
             , y000 => lds(0)
             , y001 => lds(1)
             , y010 => lds(2)
             , y011 => lds(3)
             , y100 => lds(4)
             , y101 => lds(5)
             , y110 => lds(6)
             , y111 => lds(7)
             );
    reg512_gen : for i in 0 to 7 generate
        ram512_inst : entity work.ram512
        port map ( d => d
                 , addr => addr(8 downto 0)
                 , ld => lds(i)
                 , clk => clk
                 , q => qss(i)
                 );
    end generate;

    mux_inst : entity work.mux8way16
    port map ( xs000 => qss(0)
             , xs001 => qss(1)
             , xs010 => qss(2)
             , xs011 => qss(3)
             , xs100 => qss(4)
             , xs101 => qss(5)
             , xs110 => qss(6)
             , xs111 => qss(7)
             , sel => addr(11 downto 9)
             , ys => q
             );

end architecture rtl;