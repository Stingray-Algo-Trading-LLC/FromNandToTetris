-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity notx is
    
    port ( x : in bit;
           y : out bit
         );
end entity notx ;

architecture notx_arc of notx is

begin

    y <= x nand x;

end architecture notx_arc;