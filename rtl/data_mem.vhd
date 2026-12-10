library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity data_mem is
  port (
    clk, wr_mem_en : in std_logic;
    alu_out        : in std_logic_vector (9 downto 2);
    R_rs2          : in std_logic_vector(31 downto 0);
    wr_data_mem    : out std_logic_vector (31 downto 0)
  );
end entity data_mem;

architecture rtl of data_mem is
  type data_mem_file is array (0 to 255) of std_logic_vector(31 downto 0);
  signal data_mem_file_s : data_mem_file := (
  0      => x"00000010",
  1      => x"12345678",
  2      => x"74063163",
  255    => x"09876543",
  others => x"00000000"
  );
begin
  p1 : process (clk)
  begin
    if (wr_mem_en = '1') and (rising_Edge(clk)) then
      data_mem_file_s(to_integer(unsigned(alu_out))) <= R_rs2;
    end if;
  end process;
  wr_data_mem <= data_mem_file_s(to_integer(unsigned(alu_out)));

end architecture;