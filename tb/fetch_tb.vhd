library ieee;
use ieee.std_logic_1164.all;

entity fetch_tb is
end entity fetch_tb;

architecture rtl of fetch_tb is
  signal clk, rst       : std_logic := '0';
  signal take_target    : std_logic;
  signal target_address : std_logic_vector (31 downto 0);
  signal curr_pc        : std_logic_vector (31 downto 0);
  signal pc_plus4       : std_logic_vector(31 downto 0);
  constant clock_period : time := 20 ns;

begin

  fetch_inst : entity work.fetch
    port map
    (
      clk            => clk,
      rst            => rst,
      take_target    => take_target,
      target_address => target_address,
      curr_pc        => curr_pc,
      pc_plus4       => pc_plus4
    );
  clk <= not clk after 10 ns;
  p1 : process
  begin
    rst            <= '1';
    take_target    <= '0';
    target_address <= x"00000040";
    wait for 3 ns;
    rst <= '0';
    wait for 5 * clock_period;
    wait for 15 ns;

    rst <= '1';

    wait for 2 * clock_period;
    rst <= '0';

    wait for 3 * clock_period;
    take_target <= '1';
    wait for 1 * clock_period;

    take_target <= '0';
    wait for 2 * clock_period;

    wait for 5 ns;
    rst            <= '1';
    target_address <= x"FFFFFFF8";
    take_target    <= '1';
    wait for 1 * clock_period;
    rst <= '0';

    wait;

  end process;
end architecture;