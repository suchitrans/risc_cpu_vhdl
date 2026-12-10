library ieee;
use ieee.std_logic_1164.all;

entity alu_tb is
end entity alu_tb;

architecture sim of alu_tb is

  component alu
    port (
      alu_op                     : in std_logic_vector (1 downto 0);
      R_rs1, R_rs2, sign_ext_imm : in std_logic_vector (31 downto 0);
      op2_sel                    : in std_logic;
      alu_out                    : out std_logic_vector (31 downto 0);
      is_zero                    : out std_logic
    );
  end component;

  signal alu_op                     : std_logic_vector (1 downto 0);
  signal R_rs1, R_rs2, sign_ext_imm : std_logic_vector (31 downto 0);
  signal op2_sel                    : std_logic;
  signal alu_out                    : std_logic_vector (31 downto 0);
  signal is_zero                    : std_logic;

begin
  dut : entity work.alu
    port map
    (
      alu_op       => alu_op,
      R_rs1        => R_rs1,
      R_rs2        => R_rs2,
      sign_ext_imm => sign_ext_imm,
      op2_sel      => op2_sel,
      alu_out      => alu_out,
      is_zero      => is_zero
    );

  stimuli : process
  begin
    R_rs1        <= x"00100101";
    sign_ext_imm <= x"00000011";
    R_rs2        <= x"01010101";

    op2_sel <= '0';
    alu_op  <= "00";
    wait for 20 ns;
    alu_op <= "01";
    wait for 20 ns;
    alu_op <= "10";
    wait for 20 ns;
    alu_op <= "11";
    wait for 20 ns;

    R_rs2  <= x"00100101";
    alu_op <= "01";
    wait for 20 ns; -- to test the zero flag

    op2_sel <= '1';
    alu_op  <= "00";
    wait for 20 ns;
    alu_op <= "01";
    wait for 20 ns;
    alu_op <= "10";
    wait for 20 ns;
    alu_op <= "11";
    wait for 20 ns;

    wait;
  end process;
end architecture sim;
