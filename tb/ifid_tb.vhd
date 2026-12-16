library ieee;
use ieee.std_logic_1164.all;

entity ifid_tb is
end entity ifid_tb;

architecture rtl of ifid_tb is
  signal clk, rst                               : std_logic := '0';
  signal pcplus_4, curr_pc, inst                : std_logic_vector(31 downto 0);
  signal ifid_pcplus_4, ifid_curr_pc, ifid_inst : std_logic_vector(31 downto 0);
begin
  ifid_inst1 : entity work.ifid
    port map
    (
      clk           => clk,
      rst           => rst,
      pcplus_4      => pcplus_4,
      curr_pc       => curr_pc,
      inst          => inst,
      ifid_pcplus_4 => ifid_pcplus_4,
      ifid_curr_pc  => ifid_curr_pc,
      ifid_inst     => ifid_inst
    );

  clk <= not clk after 10 ns;

  p1 : process
  begin
    rst      <= '1';
    pcplus_4 <= x"0000001c";
    curr_pc  <= x"00000018";
    inst     <= x"02391238";

    wait until falling_edge(clk);
    rst <= '0';

    wait for 45 ns;
    pcplus_4 <= x"1100001c";
    curr_pc  <= x"11000018";
    inst     <= x"11111238";
    
    wait for 13 ns;
    rst <= '1';
    wait;
    
  end process;

end architecture;