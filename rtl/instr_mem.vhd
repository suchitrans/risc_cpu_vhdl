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
  0      => x"00002083", -- lw  x1, 0(x0)
  1      => x"00402103", -- lw  x2, 4(x0)
  2      => x"00802183", -- lw  x3, 8(x0)
  3      => x"00310233", -- add x4, x2, x3
  4      => x"402082B3", -- sub x5, x1, x2
  5      => x"00317333", -- and x6, x2, x3
  6      => x"003163B3", -- or  x7, x2, x3
  7      => x"00502823", -- sw  x5, 16(x0)
  8      => x"01002403", -- lw  x8, 16(x0)
  9      => x"00208463", -- beq x1, x2, 8
  10     => x"00540463", -- beq x8, x5, 8
  11     => x"001084B3", -- add x9, x1, x1
  12     => x"0080056F", -- jal x10, 8
  13     => x"001085B3", -- add x11, x1, x1
  14     => x"0000006F", -- jal x0, 0
  others => x"00000000"
  );
begin
  ins <= ins_file_s(to_integer(unsigned(address_index(7 downto 0))));
end architecture;