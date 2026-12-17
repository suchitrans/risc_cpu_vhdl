library ieee;
use ieee.std_logic_1164.all;

entity memwb is
  port (
    clk                                              : in std_logic;
    rst                                              : in std_logic;
    pcplus_4, alu_out, wr_data_mem                   : in std_logic_vector(31 downto 0);
    wr_en                                            : in std_logic;
    wr_data_sel                                      : in std_logic_vector(1 downto 0);
    rd                                               : in std_logic_vector(6 downto 0);
    memwb_pcplus_4, memwb_alu_out, memwb_wr_data_mem : out std_logic_vector(31 downto 0);
    memwb_wr_en                                      : out std_logic;
    memwb_wr_data_sel                                : out std_logic_vector(1 downto 0);
    memwb_rd                                         : out std_logic_vector(6 downto 0)
  );
end entity memwb;

architecture rtl of memwb is

begin
  process (clk, rst)
  begin
    if (rst = '1') then
      memwb_pcplus_4    <= (others => '0');
      memwb_alu_out     <= (others => '0');
      memwb_wr_data_mem <= (others => '0');
      memwb_wr_en       <= '0';
      memwb_wr_data_sel <= (others => '0');
      memwb_rd          <= (others => '0');
    elsif rising_edge(clk) then
      memwb_pcplus_4    <= pcplus_4;
      memwb_alu_out     <= alu_out;
      memwb_wr_data_mem <= wr_data_mem;
      memwb_wr_en       <= wr_en;
      memwb_wr_data_sel <= wr_data_sel;
      memwb_rd          <= rd;
    end if;

  end process;

end architecture;