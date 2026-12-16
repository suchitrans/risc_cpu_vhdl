library ieee;
use ieee.std_logic_1164.all;

entity exmem_tb is
end entity exmem_tb;

architecture rtl of exmem_tb is
  signal clk                                        : std_logic := '0';
  signal rst                                        : std_logic := '0';
  signal pcplus_4, R_rs2, alu_out                   : std_logic_vector(31 downto 0);
  signal wr_en, wr_mem_en                           : std_logic;
  signal wr_data_sel                                : std_logic_vector(1 downto 0);
  signal rd                                         : std_logic_vector(6 downto 0);
  signal exmem_pcplus_4, exmem_R_rs2, exmem_alu_out : std_logic_vector(31 downto 0);
  signal exmem_wr_en, exmem_wr_mem_en               : std_logic;
  signal exmem_wr_data_sel                          : std_logic_vector(1 downto 0);
  signal exmem_rd                                   : std_logic_vector(6 downto 0);
begin
  exmem_inst : entity work.exmem
    port map
    (
      clk               => clk,
      rst               => rst,
      pcplus_4          => pcplus_4,
      R_rs2             => R_rs2,
      alu_out           => alu_out,
      wr_en             => wr_en,
      wr_mem_en         => wr_mem_en,
      wr_data_sel       => wr_data_sel,
      rd                => rd,
      exmem_pcplus_4    => exmem_pcplus_4,
      exmem_R_rs2       => exmem_R_rs2,
      exmem_alu_out     => exmem_alu_out,
      exmem_wr_en       => exmem_wr_en,
      exmem_wr_mem_en   => exmem_wr_mem_en,
      exmem_wr_data_sel => exmem_wr_data_sel,
      exmem_rd          => exmem_rd
    );

  clk <= not clk after 10 ns;

  p1 : process
  begin
    rst         <= '1';
    pcplus_4    <= x"00001020";
    R_rs2       <= x"74063163";
    wr_en       <= '1';
    wr_mem_en   <= '1';
    wr_data_sel <= "01";
    rd          <= "1010010";
    alu_out     <= x"12345678";
    wait for 8 ns;
    rst <= '0';

    wait for 11 ns;
    wr_data_sel <= "11";
    rd          <= "0000111";
    wait for 17 ns;
    rst <= '1';
    wait;
  end process;
end architecture;