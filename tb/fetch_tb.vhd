library ieee;
use ieee.std_logic_1164.all;

entity fetch_tb is
end entity fetch_tb;

architecture rtl of fetch_tb is
  component fetch is
    port (
      clk, rst                    : in std_logic;
      is_zero, is_branch, is_jump : in std_logic;
      imm_gen                     : in std_logic_vector (31 downto 0);
      curr_pc                     : out std_logic_vector (31 downto 0);
      pc_plus4                    : out std_logic_vector(31 downto 0)
    );
  end component;

  signal clk, rst                    : std_logic := '0';
  signal is_zero, is_branch, is_jump : std_logic;
  signal imm_gen                     : std_logic_vector (31 downto 0);
  signal curr_pc                     : std_logic_vector (31 downto 0);
  signal pc_plus4                    : std_logic_vector(31 downto 0);
  constant clock_period              : time := 20 ns;

begin

  fetch_inst : entity work.fetch
    port map
    (
      clk       => clk,
      rst       => rst,
      is_zero   => is_zero,
      is_branch => is_branch,
      is_jump   => is_jump,
      imm_gen   => imm_gen,
      curr_pc   => curr_pc,
      pc_plus4  => pc_plus4
    );
  clk <= not clk after 10 ns;
  p1 : process
  begin
    rst <= '1';
    wait for 3 ns;
    rst       <= '0';
    is_zero   <= '0';
    is_branch <= '0';
    is_jump   <= '0';
    imm_gen   <= x"00001111";
    wait for 10 * clock_period;
    wait for 15 ns;

    rst <= '1';

    wait for 2 * clock_period;
    rst <= '0';

    wait for 5 * clock_period;
    is_zero   <= '1';
    is_branch <= '1';

    wait until rising_edge(clk);
    wait for 5 ns;
    is_zero <= '0';

    wait until rising_edge(clk);
    wait for 5 ns;
    is_jump   <= '1';
    is_branch <= '0';

    wait for 2 * clock_period;
    imm_gen <= x"FFFFFFF8";

    wait until rising_edge(clk);
    is_jump <= '0';

    wait;

  end process;
end architecture;