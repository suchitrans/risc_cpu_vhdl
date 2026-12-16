library ieee;
use ieee.std_logic_1164.all;

entity ifid is
  port (
    clk                                    : in std_logic;
    rst                                    : in std_logic;
    pcplus_4, curr_pc, inst                : in std_logic_vector(31 downto 0);
    ifid_pcplus_4, ifid_curr_pc, ifid_inst : out std_logic_vector (31 downto 0)
  );
end entity ifid;

architecture rtl of ifid is
begin
  process (clk, rst)
  begin
    if rst = '1' then
      ifid_pcplus_4 <= x"00000000";
      ifid_curr_pc  <= x"00000000";
      ifid_inst     <= x"00000000";
    else
      if rising_edge(clk) then
        ifid_pcplus_4 <= pcplus_4;
        ifid_curr_pc  <= curr_pc;
        ifid_inst     <= inst;
      end if;
    end if;
  end process;

end architecture;