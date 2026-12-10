library ieee;
use ieee.std_logic_1164.all;

entity alu_control is
  port (
    alu_oper_sel : in std_logic_vector(1 downto 0);
    ins          : in std_logic_vector(31 downto 0);
    alu_op       : out std_logic_vector(1 downto 0)
  );
end entity alu_control;

architecture rtl of alu_control is
  signal alu_op_s : std_logic_vector (1 downto 0);
begin
  alu_op_s(0) <= ins(30) when ins(14) = '0' else
  not ins(12);
  alu_op_s(1) <= ins(14);

  with alu_oper_sel select
    alu_op <= "00" when "00",
    "01" when "01",
    alu_op_s when "10",
    "00" when others;

end architecture;