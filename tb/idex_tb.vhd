library ieee;
use ieee.std_logic_1164.all;

entity idex_tb is
end entity idex_tb;

architecture rtl of idex_tb is
  signal clk                                                                      : std_logic := '0';
  signal rst                                                                      : std_logic := '0';
  signal pcplus_4, curr_pc, R_rs1, R_rs2, Immgen                                  : std_logic_vector(31 downto 0);
  signal is_branch, is_jump, oper2_sel, wr_en, wr_mem_en                          : std_logic;
  signal wr_data_sel, alu_op                                                      : std_logic_vector(1 downto 0);
  signal idex_pcplus_4, idex_curr_pc, idex_R_rs1, idex_R_rs2, idex_Immgen         : std_logic_vector(31 downto 0);
  signal idex_is_branch, idex_is_jump, idex_oper2_sel, idex_wr_en, idex_wr_mem_en : std_logic;
  signal idex_wr_data_sel, idex_alu_op                                            : std_logic_vector(1 downto 0);
  signal rd, idex_rd                                                              : std_logic_vector(6 downto 0);
begin
  idex_inst1 : entity work.idex
    port map
    (
      clk              => clk,
      rst              => rst,
      pcplus_4         => pcplus_4,
      curr_pc          => curr_pc,
      R_rs1            => R_rs1,
      R_rs2            => R_rs2,
      Immgen           => Immgen,
      is_branch        => is_branch,
      is_jump          => is_jump,
      oper2_sel        => oper2_sel,
      wr_en            => wr_en,
      wr_mem_en        => wr_mem_en,
      wr_data_sel      => wr_data_sel,
      alu_op           => alu_op,
      idex_pcplus_4    => idex_pcplus_4,
      idex_curr_pc     => idex_curr_pc,
      idex_R_rs1       => idex_R_rs1,
      idex_R_rs2       => idex_R_rs2,
      idex_Immgen      => idex_Immgen,
      idex_is_branch   => idex_is_branch,
      idex_is_jump     => idex_is_jump,
      idex_oper2_sel   => idex_oper2_sel,
      idex_wr_en       => idex_wr_en,
      idex_wr_mem_en   => idex_wr_mem_en,
      idex_wr_data_sel => idex_wr_data_sel,
      idex_alu_op      => idex_alu_op,
      idex_rd          => idex_rd,
      rd               => rd
    );
  clk <= not clk after 10 ns;

  p1 : process
  begin
    rst         <= '1';
    pcplus_4    <= x"00001020";
    curr_pc     <= x"12345678";
    R_rs1       <= x"09876543";
    R_rs2       <= x"74063163";
    Immgen      <= x"24681632";
    is_branch   <= '1';
    is_jump     <= '0';
    oper2_sel   <= '1';
    wr_en       <= '1';
    wr_mem_en   <= '1';
    wr_data_sel <= "01";
    alu_op      <= "11";
    rd          <= "1010010";

    wait for 8 ns;
    rst <= '0';

    wait for 11 ns;
    is_branch <= '0';
    is_jump   <= '1';

    wait for 17 ns;
    rst <= '1';
    wait;
  end process;
end architecture;