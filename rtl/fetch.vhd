library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fetch is
  port (
    clk, rst       : in std_logic;
    take_target    : in std_logic;
    target_address : in std_logic_vector (31 downto 0);
    curr_pc        : out std_logic_vector (31 downto 0);
    pc_plus4       : out std_logic_vector(31 downto 0)
  );
end entity fetch;

architecture rtl of fetch is
  signal pc_register           : std_logic_vector(31 downto 0);
  signal curr_pc_s, pc_plus4_s : std_logic_vector(31 downto 0);
  signal mux_sel               : std_logic;
begin
  p1 : process (clk, rst)
  begin
    if rst = '1' then
      pc_register <= (others => '0');
    elsif rising_edge(clk) then
      pc_register <= pc_plus4_s;
    end if;
  end process;

  curr_pc_s <= target_address when take_target = '1' else
    pc_register;

  curr_pc    <= curr_pc_s;
  pc_plus4_s <= std_logic_vector(unsigned(curr_pc_s) + 4);
  pc_plus4   <= pc_plus4_s;

end architecture;