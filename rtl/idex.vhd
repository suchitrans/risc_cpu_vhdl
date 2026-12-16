library ieee;
use ieee.std_logic_1164.all;

entity idex is
  port (
    clk                                                                      : in std_logic;
    rst                                                                      : in std_logic;
    pcplus_4, curr_pc, R_rs1, R_rs2, Immgen                                  : in std_logic_vector(31 downto 0);
    is_branch, is_jump, oper2_sel, wr_en, wr_mem_en                          : in std_logic;
    wr_data_sel, alu_op                                                      : in std_logic_vector(1 downto 0);
    idex_pcplus_4, idex_curr_pc, idex_R_rs1, idex_R_rs2, idex_Immgen         : out std_logic_vector(31 downto 0);
    idex_is_branch, idex_is_jump, idex_oper2_sel, idex_wr_en, idex_wr_mem_en : out std_logic;
    idex_wr_data_sel, idex_alu_op                                            : out std_logic_vector(1 downto 0);
    rd                                                                       : in std_logic_vector(6 downto 0);
    idex_rd                                                                  : out std_logic_vector(6 downto 0)
  );
end entity idex;

architecture rtl of idex is

begin
  process (clk, rst)
  begin
    if rst = '1' then
      idex_pcplus_4    <= (others => '0');
      idex_curr_pc     <= (others => '0');
      idex_R_rs1       <= (others => '0');
      idex_R_rs2       <= (others => '0');
      idex_immgen      <= (others => '0');
      idex_is_branch   <= '0';
      idex_is_jump     <= '0';
      idex_oper2_sel   <= '0';
      idex_wr_en       <= '0';
      idex_wr_mem_en   <= '0';
      idex_wr_data_sel <= (others => '0');
      idex_alu_op      <= (others => '0');
      idex_rd          <= (others => '0');
    elsif rising_edge(clk) then
      idex_pcplus_4    <= pcplus_4;
      idex_curr_pc     <= curr_pc;
      idex_R_rs1       <= R_rs1;
      idex_R_rs2       <= R_rs2;
      idex_immgen      <= Immgen;
      idex_is_branch   <= is_branch;
      idex_is_jump     <= is_jump;
      idex_oper2_sel   <= oper2_sel;
      idex_wr_en       <= wr_en;
      idex_wr_mem_en   <= wr_mem_en;
      idex_wr_data_sel <= wr_data_sel;
      idex_alu_op      <= alu_op;
      idex_rd          <= rd;
    end if;
  end process;

end architecture;