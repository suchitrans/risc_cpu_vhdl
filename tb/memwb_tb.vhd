library ieee;
use ieee.std_logic_1164.all;

entity memwb_tb is
end entity memwb_tb;

architecture rtl of memwb_tb is
  signal clk                                              : std_logic := '0';
  signal rst                                              : std_logic := '0';
  signal pcplus_4, alu_out, wr_data_mem                   : std_logic_vector(31 downto 0);
  signal wr_en                                            : std_logic;
  signal wr_data_sel                                      : std_logic_vector(1 downto 0);
  signal rd                                               : std_logic_vector(6 downto 0);
  signal memwb_pcplus_4, memwb_alu_out, memwb_wr_data_mem : std_logic_vector(31 downto 0);
  signal memwb_wr_en                                      : std_logic;
  signal memwb_wr_data_sel                                : std_logic_vector(1 downto 0);
  signal memwb_rd                                         : std_logic_vector(6 downto 0);
begin
  memwb_inst : entity work.memwb
    port map
    (
      clk               => clk,
      rst               => rst,
      pcplus_4          => pcplus_4,
      alu_out           => alu_out,
      wr_data_mem       => wr_data_mem,
      wr_en             => wr_en,
      wr_data_sel       => wr_data_sel,
      rd                => rd,
      memwb_pcplus_4    => memwb_pcplus_4,
      memwb_alu_out     => memwb_alu_out,
      memwb_wr_data_mem => memwb_wr_data_mem,
      memwb_wr_en       => memwb_wr_en,
      memwb_wr_data_sel => memwb_wr_data_sel,
      memwb_rd          => memwb_rd
    );

  clk <= not clk after 10 ns;

  process
  begin
    rst         <= '1';
    pcplus_4    <= x"00001020";
    wr_data_mem <= x"74063163";
    wr_en       <= '1';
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