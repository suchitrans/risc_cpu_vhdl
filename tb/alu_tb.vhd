library ieee;
use ieee.std_logic_1164.all;

entity alu_tb is
end entity alu_tb;

architecture sim of alu_tb is
  signal alu_op                              : std_logic_vector (1 downto 0);
  signal R_rs1, R_rs2, sign_ext_imm, curr_pc : std_logic_vector (31 downto 0);
  signal op2_sel, is_branch, is_jump         : std_logic;
  signal alu_out, target_address             : std_logic_vector (31 downto 0);
  signal is_zero, take_target                : std_logic;

begin
  alu_inst : entity work.alu
    port map
    (
      alu_op         => alu_op,
      R_rs1          => R_rs1,
      R_rs2          => R_rs2,
      sign_ext_imm   => sign_ext_imm,
      curr_pc        => curr_pc,
      op2_sel        => op2_sel,
      is_branch      => is_branch,
      is_jump        => is_jump,
      alu_out        => alu_out,
      target_address => target_address,
      is_zero        => is_zero,
      take_target    => take_target
    );

  stimuli : process
  begin
    R_rs1        <= x"00100101";
    sign_ext_imm <= x"00000011";
    R_rs2        <= x"01010101";
    curr_pc      <= x"00000040";
    is_branch    <= '0';
    is_jump      <= '0';

    op2_sel <= '0';
    alu_op  <= "00";
    wait for 20 ns;
    alu_op <= "01";
    wait for 20 ns;
    alu_op <= "10";
    wait for 20 ns;
    alu_op <= "11";
    wait for 20 ns;

    R_rs2  <= x"00100101";
    alu_op <= "01";
    wait for 20 ns; -- to test the zero flag

    op2_sel <= '1';
    alu_op  <= "00";
    wait for 20 ns;
    alu_op <= "01";
    wait for 20 ns;
    alu_op <= "10";
    wait for 20 ns;
    alu_op <= "11";
    wait for 20 ns;

    R_rs2  <= x"00000101";
    alu_op <= "01";
    wait for 20 ns;

    op2_sel   <= '0';
    R_rs2     <= x"00100101";
    alu_op    <= "01";
    is_branch <= '1';
    wait for 40 ns; -- to test the zero flag
    R_rs1 <= x"00000101";
    wait for 20 ns;
    is_branch <= '0';
    wait for 40 ns;
    is_jump <= '1';
    wait;
  end process;
end architecture sim;
