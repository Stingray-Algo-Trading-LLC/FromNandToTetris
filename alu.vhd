-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity alu is
    port ( x  : in bit_vector (15 downto 0);
           y  : in bit_vector (15 downto 0);
           zx : in bit;
           nx : in bit;
           zy : in bit;
           ny : in bit;
           f  : in bit;
           no : in bit;
           zr : out bit;
           ng : out bit;
           z  : out bit_vector (15 downto 0)
         );
end entity alu;

architecture alu_arc of alu is
    signal notx, noty, xout, yout, addxy, andxy, fout, nfout, output : bit_vector (15 downto 0);
    signal nzrout : bit;
begin
    x_negate : entity work.not16
    port map ( xs => x
             , ys => notx
             );
    x_setup : entity work.mux4way16
    port map ( xs00 => x
             , xs01 => (others => '0')
             , xs10 => notx
             , xs11 => (others => '1')
             , sel(0) => zx
             , sel(1) => nx
             , ys => xout
             );
    y_negate : entity work.not16
    port map ( xs => y
             , ys => noty
             );
    y_setup : entity work.mux4way16
    port map ( xs00 => y
             , xs01 => (others => '0')
             , xs10 => noty
             , xs11 => (others => '1')
             , sel(0) => zy
             , sel(1) => ny
             , ys => yout
             );
    
    f_add : entity work.add16
    port map ( xs => xout
             , ys => yout
             , zs => addxy
             );
    f_and : entity work.and16
    port map ( xs => xout
             , ys => yout
             , zs => andxy
             );
    f_out : entity work.mux16
    port map ( xs => andxy
             , ys => addxy
             , sel => f
             , zs => fout
             );
    f_negate : entity work.not16
    port map ( xs => fout
             , ys => nfout
             );
    final : entity work.mux16
    port map ( xs => fout
             , ys => nfout
             , sel => no
             , zs => output
             );
    nzr_out : entity work.ornway
    generic map ( n => 16 )
    port map ( xs => output
             , y => nzrout 
             );
    zr_out : entity work.notx
    port map ( x => nzrout
             , y => zr
             );

    ng <= output(15);
    z <= output;

end architecture alu_arc;