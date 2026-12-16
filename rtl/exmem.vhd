library ieee;
use ieee.std_logic_1164.all;

entity exmem is
  port (
    clk                                        : in std_logic;
    rst                                        : in std_logic;
    pcplus_4, R_rs2, alu_out                   : in std_logic_vector(31 downto 0);
    wr_en, wr_mem_en                           : in std_logic;
    wr_data_sel                                : in std_logic_vector(1 downto 0);
    rd                                         : in std_logic_vector(6 downto 0);
    exmem_pcplus_4, exmem_R_rs2, exmem_alu_out : out std_logic_vector(31 downto 0);
    exmem_wr_en, exmem_wr_mem_en               : out std_logic;
    exmem_wr_data_sel                          : out std_logic_vector(1 downto 0);
    exmem_rd                                   : out std_logic_vector(6 downto 0)
  );
end entity exmem;

architecture rtl of exmem is

begin
  process (clk, rst)
  begin
    if rst = '1' then
      exmem_pcplus_4    <= x"00000000";
      exmem_R_rs2       <= x"00000000";
      exmem_alu_out     <= x"00000000";
      exmem_wr_en       <= '0';
      exmem_wr_mem_en   <= '0';
      exmem_wr_data_sel <= "00";
      exmem_rd          <= "0000000";
    elsif rising_edge(clk) then
      exmem_pcplus_4    <= pcplus_4;
      exmem_R_rs2       <= R_rs2;
      exmem_alu_out     <= alu_out;
      exmem_wr_en       <= wr_en;
      exmem_wr_mem_en   <= wr_mem_en;
      exmem_wr_data_sel <= wr_data_sel;
      exmem_rd          <= rd;
    end if;
  end process;
end architecture;