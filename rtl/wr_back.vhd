library ieee;
use ieee.std_logic_1164.all;

entity wr_back is
  port (
    alu_out, wr_data_mem, pc_plus4 : in std_logic_vector(31 downto 0);
    wr_data_sel                    : in std_logic_vector(1 downto 0);
    wr_back_out                    : out std_logic_vector(31 downto 0)
  );
end entity wr_back;

architecture rtl of wr_back is

begin
  with wr_data_sel select
    wr_back_out <= alu_out when "00",
    wr_data_mem when "01",
    pc_plus4 when "10",
    (others => '-') when others;
end architecture;