library ieee;
use ieee.std_logic_1164.all;

entity instr_mem_tb is
end entity instr_mem_tb;

architecture rtl of instr_mem_tb is
  component instr_mem_tb is
    port (
      address_index : in std_logic_vector (7 downto 0);
      ins           : out std_logic_vector(31 downto 0)
    );
  end component;
  signal address_index : std_logic_vector (7 downto 0);
  signal ins           : std_logic_vector(31 downto 0);
begin
  instr_mem_inst : entity work.instr_mem
    port map
    (
      address_index => address_index,
      ins           => ins
    );

  p1 : process
  begin
    address_index <= x"00";
    wait for 20 ns;

    address_index <= x"01";
    wait for 20 ns;

    address_index <= x"02";
    wait for 20 ns;

    address_index <= x"03";
    wait for 20 ns;

    address_index <= x"04";
    wait for 20 ns;

    address_index <= x"A4";
    wait for 20 ns;
    wait;
  end process;
end architecture;