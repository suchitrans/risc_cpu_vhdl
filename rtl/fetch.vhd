library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fetch is
  port (
    clk, rst                    : in std_logic;
    is_zero, is_branch, is_jump : in std_logic;
    imm_gen                     : in std_logic_vector (31 downto 0);
    curr_pc                     : out std_logic_vector (31 downto 0);
    pc_plus4                    : out std_logic_vector(31 downto 0)
  );
end entity fetch;

architecture rtl of fetch is
  signal new_pc                : std_logic_vector(31 downto 0);
  signal curr_pc_s, pc_plus4_s : std_logic_vector(31 downto 0);
  signal mux_sel               : std_logic;
begin
  p1 : process (clk, rst)
  begin
    if rst = '1' then
      curr_pc_s <= (others => '0');
    else
      if rising_edge(clk) then
        curr_pc_s <= new_pc;
      end if;
    end if;
  end process;
  mux_sel <= (is_zero and is_branch) or is_jump;
  new_pc  <= std_logic_vector(unsigned (curr_pc_s) + unsigned(imm_gen)) when mux_sel = '1' else
    pc_plus4_s;

  curr_pc    <= curr_pc_s;
  pc_plus4_s <= std_logic_vector(unsigned(curr_pc_s) + 4);
  pc_plus4   <= pc_plus4_s;

end architecture;