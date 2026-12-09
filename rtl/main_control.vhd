library ieee;
use ieee.std_logic_1164.all;

entity main_control is
  port (
    opcode                                          : in std_logic_vector(6 downto 0);
    wr_en, wr_mem_en, oper2_sel, is_branch, is_jump : out std_logic;
    wr_data_sel, imm_sel, alu_oper_sel              : out std_logic_vector(1 downto 0)
  );
end entity;

architecture rtl of main_control is
  signal is_r, is_i, is_s, is_b, is_j : std_logic;

begin

  is_r <= '1' when opcode = "0110011" else
    '0';
  is_i <= '1' when opcode = "0000011" else
    '0';
  is_s <= '1' when opcode = "0100011" else
    '0';
  is_b <= '1' when opcode = "1100011" else
    '0';
  is_j <= '1' when opcode = "1101111" else
    '0';

  wr_en           <= is_r or is_i or is_j;
  wr_mem_en       <= is_s;
  oper2_sel       <= is_i or is_s;
  is_branch       <= is_b;
  is_jump         <= is_j;
  wr_data_sel(1)  <= is_j;
  wr_data_sel(0)  <= is_i;
  imm_sel(1)      <= is_b or is_j;
  imm_sel(0)      <= is_s or is_j;
  alu_oper_sel(1) <= is_r;
  alu_oper_sel(0) <= is_b;

end architecture;