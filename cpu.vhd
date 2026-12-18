-- library IEEE;
-- use IEEE.std_logic_1164.all;

entity cpu is
    port ( inM, instr : in bit_vector (15 downto 0);
           rst, clk : in bit;
           outM : out bit_vector (15 downto 0);
           writeM : out bit;
           addressM, pc : out bit_vector (14 downto 0)
         );
end entity cpu;

architecture rtl of cpu is
    signal muxA_out, muxAlu_out, regA_out, regD_out, alu_out, pc_out : bit_vector (15 downto 0);
    signal instr_a, instr_c_w_a, ldA, comp_eq, comp_lt, comp_neq, comp_nlt, jmp_j1, jmp_j2, jmp_j3, jmp : bit;
begin

    muxA_inst : entity work.mux16
    port map ( xs => instr
             , ys => alu_out
             , sel => instr(0)
             , zs => muxA_out
             );
    inv_a : entity work.notx 
    port map ( x => instr(0) -- Opcode - A instruction set 
             , y => instr_a
             );
    inv_c : entity work.andx
    port map ( x => instr(0) -- Opcode - C instruction set
             , y => instr(10) -- Dest A bit set
             , z => instr_c_w_a
             );
    load_a : entity work.orx
    port map ( x => instr_a
             , y => instr_c_w_a
             , z => ldA
             );
    
    regA_inst : entity work.register16
    port map ( d => muxA_out
             , ld => ldA
             , clk => clk
             , q => regA_out
             );
    
    regD_inst : entity work.register16
    port map ( d => alu_out
             , ld => instr(11) -- Dest D bit set
             , clk => clk
             , q => regD_out
             );
    muxAlu_inst : entity work.mux16
    port map ( xs => regA_out
             , ys => inM
             , sel => instr(3) -- A bit from computation bit set
             , zs => muxAlu_out
             );
    alu_inst : entity work.alu
    port map ( x => regD_out
             , y => muxAlu_out
             , zx => instr(4) -- (4 to 9) are Compution bit set
             , nx => instr(5)
             , zy => instr(6)
             , ny => instr(7)
             , f => instr(8)
             , no => instr(9)
             , zr => comp_eq
             , ng => comp_lt
             , z => alu_out
             );
    
    -- (J1 and LT) or (J2 and EQ) or (J3 and not EQ and not LT)
    not_eq : entity work.notx
    port map ( x => comp_eq
             , y => comp_neq
             );
    not_lt : entity work.notx
    port map ( x => comp_lt
             , y => comp_nlt
             );
    and_lt : entity work.andx
    port map ( x => instr(13) -- J1 bit
             , y => comp_lt
             , z => jmp_j1
             );
    and_eq : entity work.andx
    port map ( x => instr(14)
             , y => comp_eq
             , z => jmp_j2
             );
    and_gt : entity work.andnway
    generic map ( n => 3 )
    port map ( xs => (instr(15), comp_neq, comp_nlt)
             , y => jmp_j3
             );
    
    or_jmp : entity work.ornway
    generic map ( n => 3 )
    port map ( xs => (jmp_j1, jmp_j2, jmp_j3)
             , y => jmp
             );

    pc_inst : entity work.pc
    port map ( d => regA_out
             , rst => rst
             , ld => jmp
             , inc => '1' -- By PC default, inc has lowest priority b/w rst and ld, so 1 is fine here
             , clk => clk
             , q => pc
             );    
    
    outM <= alu_out;
    writeM <= instr(12); -- Dest M bit set
    addressM <= regA_out;
    pc <= pc_out(14 downto 0);
    
end architecture rtl;