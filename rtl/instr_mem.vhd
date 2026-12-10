library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity instr_mem is
  port (
    address_index : in std_logic_vector (7 downto 0);
    ins           : out std_logic_vector(31 downto 0)
  );
end entity;

architecture rtl of instr_mem is
  type ins_file is array (0 to 255) of std_logic_vector(31 downto 0);
  signal ins_file_s : ins_file := (
  0      => x"0080A283", --lw x5, 8(x1) @ 0x00
  1      => x"0050A623", --sw x5, 12(x1)  @0x04  
  2      => x"002081B3", --add x3, x1, x2  @0x08
  3      => x"00208863", --beq x1, x2, 16  @0x0C
  others => x"00000000"
  );
begin
  ins <= ins_file_s(to_integer(unsigned(address_index(7 downto 0))));
end architecture;