library ieee;
use ieee.std_logic_1164.all;

entity data_mem_tb is
end entity data_mem_tb;

architecture rtl of data_mem_tb is
  component data_mem is
    port (
      clk, wr_mem_en : in std_logic;
      alu_out        : in std_logic_vector (9 downto 2);
      R_rs2          : in std_logic_vector(31 downto 0);
      wr_data_mem    : out std_logic_vector (31 downto 0)
    );
  end component;
  signal clk, wr_mem_en : std_logic := '0';
  signal alu_out        : std_logic_vector (9 downto 2);
  signal R_rs2          : std_logic_vector(31 downto 0);
  signal wr_data_mem    : std_logic_vector (31 downto 0);
begin
  data_mem_inst : entity work.data_mem
    port map
    (
      clk         => clk,
      wr_mem_en   => wr_mem_en,
      alu_out     => alu_out,
      R_rs2       => R_rs2,
      wr_data_mem => wr_data_mem
    );
  clk <= not clk after 10 ns;
  p1 : process
  begin
    wr_mem_en <= '0';
    R_rs2     <= x"56356356";
    alu_out   <= "00000010";
    wait for 35 ns;

    wr_mem_en <= '1';
    wait until rising_edge(clk);
    wait until rising_edge(clk);
    wait for 1 ns;
    R_rs2   <= x"23414423";
    alu_out <= "00000011";
    wait until rising_edge(clk);

    wr_mem_en <= '0';

    wait for 10 ns;
    alu_out <= "00000010";
    wait for 17 ns;
    alu_out <= "11111111";
    wait;

  end process;
end architecture;