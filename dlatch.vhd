-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity dlatch is
    port ( d : in bit;
           e : in bit;
           q : out bit
         );
end entity dlatch;

architecture dlatch_arc of dlatch is
    signal nd, nde, nend, nq : bit := '1';
begin
    not_inst : entity work.notx
    port map ( x => d
             , y => nd
             );
    
    nend <= e nand nd;

    nde <= e nand d;

    nq <= q nand nend;

    q <= nde nand nq;

end architecture dlatch_arc;