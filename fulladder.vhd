-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity fulladder is
    port ( x : in bit;
           y : in bit;
           ci : in bit;
           s : out bit;
           co : out bit
         );
end entity fulladder;

architecture fulladder_arc of fulladder is
    signal nx, ny, nci : bit;
    signal ands0, ands1, ands2, ands3 : bit;
    signal andc0, andc1, andc2 : bit;

begin
    not0 : entity work.notx
    port map ( x => x
             , y => nx
             );
    not1 : entity work.notx
    port map ( x => y
             , y => ny
             );
    not2 : entity work.notx
    port map ( x => ci
             , y => nci
             );
            
    and30 : entity work.andnway
    generic map ( n => 3 )
    port map ( xs(0) => nx
             , xs(1) => ny
             , xs(2) => ci
             , y => ands0
             );
    and31 : entity work.andnway
    generic map ( n => 3 )
    port map ( xs(0) => nx
             , xs(1) => y
             , xs(2) => nci
             , y => ands1
             );
    and32 : entity work.andnway
    generic map ( n => 3 )
    port map ( xs(0) => x
             , xs(1) => ny
             , xs(2) => nci
             , y => ands2
             );
    and33 : entity work.andnway
    generic map ( n => 3 )
    port map ( xs(0) => x
             , xs(1) => y
             , xs(2) => ci
             , y => ands3
             );
    sum : entity work.ornway
    generic map ( n => 4 )
    port map ( xs(0) => ands0
             , xs(1) => ands1
             , xs(2) => ands2
             , xs(3) => ands3
             , y => s
             );
    and20 : entity work.andx
    port map ( x => y
             , y => ci
             , z => andc0
             );
    and21 : entity work.andx
    port map ( x => x
             , y => ci
             , z => andc1
             );
    and22 : entity work.andx
    port map ( x => x
             , y => y
             , z => andc2
             );
    carry : entity work.ornway
    generic map ( n => 3 )
    port map ( xs(0) => andc0
             , xs(1) => andc1
             , xs(2) => andc2
             , y => co
             );
end architecture fulladder_arc;