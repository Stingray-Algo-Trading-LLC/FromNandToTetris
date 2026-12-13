-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity register16 is
    port ( d : in bit_vector (15 downto 0);
           ld : in bit;
           clk : in bit;
           q : out bit_vector (15 downto 0)
         );
end entity register16;

architecture rtl of register16 is
begin
    reg_gen : for i in 0 to 15 generate
        reg_inst : entity work.register1
        port map ( d0 => d(i)
                 , ld => ld
                 , clk => clk
                 , q0 => q(i)
                 );
    end generate;

end architecture rtl;