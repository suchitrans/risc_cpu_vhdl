library ieee;
use IEEE.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
  port (
    alu_op                              : in std_logic_vector (1 downto 0);
    R_rs1, R_rs2, sign_ext_imm, curr_pc : in std_logic_vector (31 downto 0);
    op2_sel, is_branch, is_jump         : in std_logic;
    alu_out, target_address             : out std_logic_vector (31 downto 0);
    is_zero, take_target                : out std_logic
  );
end entity;

architecture rtl of alu is
  signal op2       : std_logic_vector(31 downto 0);
  signal alu_out_s : std_logic_vector (31 downto 0);
  signal is_zero_s : std_logic;
begin

  op2 <= R_rs2 when op2_sel = '0' else
    sign_ext_imm;

  with alu_op select
    alu_out_s <= std_logic_vector(unsigned(R_rs1) + unsigned(op2)) when "00",
    std_logic_vector(unsigned(R_rs1) - unsigned(op2)) when "01",
    R_rs1 and op2 when "10",
    R_rs1 or op2 when others;

  is_zero_s <= '1' when alu_out_s = x"00000000" else
    '0';
  take_target    <= (is_branch and is_zero_s) or is_jump;
  target_address <= std_logic_vector(unsigned(curr_pc) + unsigned(sign_ext_imm));

  alu_out <= alu_out_s;
  is_zero <= is_zero_s;

end architecture;