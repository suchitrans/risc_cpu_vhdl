library ieee;
use ieee.std_logic_1164.all;

entity risc_cpu_tb is
end entity risc_cpu_tb;

architecture rtl of risc_cpu_tb is
  signal clk, rst       : std_logic := '0';
  signal pc, alu_output : std_logic_vector (31 downto 0);
begin
  risc_cpu_inst : entity work.risc_cpu
    port map
    (
      clk        => clk,
      rst        => rst,
      pc         => pc,
      ALU_OUTPUT => alu_output
    );

  clk <= not clk after 10 ns;

  p1 : process
  begin
    wait for 10 ns;
    rst <= '1';

    wait for 50 ns;
    rst <= '0';

    wait;
  end process;
end architecture;