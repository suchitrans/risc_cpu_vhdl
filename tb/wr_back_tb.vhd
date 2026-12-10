library ieee;
use ieee.std_logic_1164.all;

entity wr_back_tb is
end entity wr_back_tb;

architecture rtl of wr_back_tb is
  component wr_back_tb is
    port (
      alu_out, wr_data_mem, pc_plus4 : in std_logic_vector(31 downto 0);
      wr_data_sel                    : in std_logic_vector(1 downto 0);
      wr_back_out                    : out std_logic_vector(31 downto 0)
    );
  end component;
  signal alu_out, wr_data_mem, pc_plus4 : std_logic_vector(31 downto 0);
  signal wr_data_sel                    : std_logic_vector(1 downto 0);
  signal wr_back_out                    : std_logic_vector(31 downto 0);
begin
  wr_back_inst : entity work.wr_back
    port map
    (
      alu_out     => alu_out,
      wr_data_mem => wr_data_mem,
      pc_plus4    => pc_plus4,
      wr_data_sel => wr_data_sel,
      wr_back_out => wr_back_out
    );
  p1 : process
  begin
    alu_out     <= x"00000001";
    wr_data_mem <= x"00000002";
    pc_plus4    <= x"00000004";
    wr_data_sel <= "00";
    wait for 20 ns;
    wr_data_sel <= "01";
    wait for 20 ns;
    wr_data_sel <= "10";
    wait for 20 ns;
    wr_data_sel <= "11";
    wait for 20 ns;

    wait;
  end process;
end architecture;