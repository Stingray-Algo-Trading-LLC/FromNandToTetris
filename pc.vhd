-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity pc is
    port ( d : in bit_vector (15 downto 0);
           ld : in bit;
           inc : in bit;
           rst : in bit;
           clk : in bit;
           q : out bit_vector (15 downto 0)
         );
end entity pc;

architecture rtl of pc is
    constant zero : bit_vector (15 downto 0) := (others => '0');
    signal qpls1, y : bit_vector (15 downto 0); 
begin
    inc_inst : entity work.inc16
    port map ( xs => q
             , ys => qpls1
             );
    
    mux_inst : entity work.mux8way16
    port map ( xs000 => q
             , xs001 => zero
             , xs010 => d
             , xs011 => zero
             , xs100 => qpls1
             , xs101 => zero
             , xs110 => d
             , xs111 => zero
             , sel(0) => rst
             , sel(1) => ld
             , sel(2) => inc
             , ys => y 
             );
    reg_inst : entity work.register16
    port map ( d => y
             , ld => '1'
             , clk => clk
             , q => q
             );

end architecture rtl;