library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity regfile is
  port (
    rs1, rs2, rd : in std_logic_vector(4 downto 0);
    wr_en, clk   : in std_logic;
    wr_data      : in std_logic_vector(31 downto 0);
    R_rs1, R_rs2 : out std_logic_vector (31 downto 0)
  );
end entity;

architecture rtl of regfile is
  type reg_file is array (0 to 31) of std_logic_vector(31 downto 0);
  signal reg_file_s : reg_file := (others => (others => '0')); -- or reg_file := (others => x"00000000");
  signal R_rd_s     : std_logic_vector(31 downto 0);
begin

  R_rs1 <= reg_file_s(to_integer(unsigned(rs1)));
  R_rs2 <= reg_file_s(to_integer(unsigned(rs2)));

  p1 : process (clk)
  begin
    if ((rising_edge(clk)) and (wr_en = '1') and (rd /= "00000")) then
      reg_file_s(to_integer(unsigned(rd))) <= wr_data;
    end if;

  end process;

end architecture;