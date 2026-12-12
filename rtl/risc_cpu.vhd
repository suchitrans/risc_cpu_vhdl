library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity risc_cpu is
  port (
    clk            : in std_logic;
    rst            : in std_logic;
    PC, ALU_OUTPUT : out std_logic_vector(31 downto 0)
  );
end entity risc_cpu;

architecture rtl of risc_cpu is
  signal ins, imm_gen, pc_plus4, wr_data, R_rs1, R_rs2, alu_out, wr_data_mem : std_logic_vector (31 downto 0);
  signal curr_pc                                                             : std_logic_vector(31 downto 0);
  signal is_zero, is_branch, is_jump                                         : std_logic;
  signal wr_en, wr_mem_en, oper2_sel                                         : std_logic;
  signal ins_sel, wr_data_sel, alu_oper_sel, alu_op                          : std_logic_vector (1 downto 0);
begin
  fetch_inst : entity work.fetch
    port map
    (
      clk       => clk,
      rst       => rst,
      is_zero   => is_zero,
      is_branch => is_branch,
      is_jump   => is_jump,
      imm_gen   => imm_gen,
      curr_pc   => curr_pc,
      pc_plus4  => pc_plus4
    );

  instr_mem_inst : entity work.instr_mem
    port map
    (
      address_index => curr_pc(9 downto 2),
      ins           => ins
    );

  regfile_inst : entity work.regfile
    port map
    (
      rs1     => ins(19 downto 15),
      rs2     => ins(24 downto 20),
      rd      => ins(11 downto 7),
      wr_en   => wr_en,
      clk     => clk,
      wr_data => wr_data,
      R_rs1   => R_rs1,
      R_rs2   => R_rs2
    );

  immgen_inst : entity work.immgen
    port map
    (
      ins     => ins,
      ins_sel => ins_sel,
      imm_gen => imm_gen
    );

  main_control_inst : entity work.main_control
    port map
    (
      opcode       => ins(6 downto 0),
      wr_en        => wr_en,
      wr_mem_en    => wr_mem_en,
      oper2_sel    => oper2_sel,
      is_branch    => is_branch,
      is_jump      => is_jump,
      wr_data_sel  => wr_data_sel,
      imm_sel      => ins_sel,
      alu_oper_sel => alu_oper_sel
    );

  alu_control_inst : entity work.alu_control
    port map
    (
      alu_oper_sel => alu_oper_sel,
      ins          => ins,
      alu_op       => alu_op
    );

  alu_inst : entity work.alu
    port map
    (
      alu_op       => alu_op,
      R_rs1        => R_rs1,
      R_rs2        => R_rs2,
      sign_ext_imm => imm_gen,
      op2_sel      => oper2_sel,
      alu_out      => alu_out,
      is_zero      => is_zero
    );

  data_mem_inst : entity work.data_mem
    port map
    (
      clk         => clk,
      wr_mem_en   => wr_mem_en,
      alu_out     => alu_out(9 downto 2),
      R_rs2       => R_rs2,
      wr_data_mem => wr_data_mem
    );

  wr_back_inst : entity work.wr_back
    port map
    (
      alu_out     => alu_out,
      wr_data_mem => wr_data_mem,
      pc_plus4    => pc_plus4,
      wr_data_sel => wr_data_sel,
      wr_back_out => wr_data
    );
  PC         <= curr_pc;
  ALU_OUTPUT <= alu_out;
end architecture;
