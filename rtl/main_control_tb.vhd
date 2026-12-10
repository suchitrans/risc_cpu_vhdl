library ieee;
use ieee.std_logic_1164.all;

entity main_control_tb is
end entity main_control_tb;

architecture rtl of main_control_tb is
  component main_control is
    port (
      opcode                                          : in std_logic_vector(6 downto 0);
      wr_en, wr_mem_en, oper2_sel, is_branch, is_jump : out std_logic;
      wr_data_sel, imm_sel, alu_oper_sel              : out std_logic_vector(1 downto 0)
    );
  end component;
  signal opcode                                          : std_logic_vector(6 downto 0);
  signal wr_en, wr_mem_en, oper2_sel, is_branch, is_jump : std_logic;
  signal wr_data_sel, imm_sel, alu_oper_sel              : std_logic_vector(1 downto 0);

begin

  main_control_inst : entity work.main_control
    port map
    (
      opcode       => opcode,
      wr_data_sel  => wr_data_sel,
      wr_en        => wr_en,
      wr_mem_en    => wr_mem_en,
      oper2_sel    => oper2_sel,
      is_branch    => is_branch,
      is_jump      => is_jump,
      imm_sel      => imm_sel,
      alu_oper_sel => alu_oper_sel
    );

  p1 : process
  begin
    opcode <= "0110011";
    wait for 20 ns;

    opcode <= "0000011";
    wait for 20 ns;

    opcode <= "0100011";
    wait for 20 ns;

    opcode <= "1100011";
    wait for 20 ns;

    opcode <= "1101111";
    wait for 20 ns;
    wait;
  end process;
end architecture;