library ieee;
use ieee.std_logic_1164.all;

entity alu_control_tb is
end entity alu_control_tb;

architecture rtl of alu_control_tb is
  component alu_control is
    port (
      alu_oper_sel : in std_logic_vector(1 downto 0);
      ins          : in std_logic_vector(31 downto 0);
      alu_op       : out std_logic_vector(1 downto 0)
    );
  end component;

  signal alu_oper_sel : std_logic_vector(1 downto 0);
  signal ins          : std_logic_vector(31 downto 0);
  signal alu_op       : std_logic_vector(1 downto 0);

begin
  alu_control_inst : entity work.alu_control
    port map
    (
      alu_oper_sel => alu_oper_sel,
      ins          => ins,
      alu_op       => alu_op
    );

  p1 : process
  begin
    -- r type
    alu_oper_sel <= "10";
    ins          <= x"002081B3"; -- add x3, x1, x2 expected 00
    wait for 20 ns;

    alu_oper_sel <= "10";
    ins          <= x"402081B3"; -- sub x3, x1, x2 expected 01
    wait for 20 ns;

    alu_oper_sel <= "10";
    ins          <= x"0020F1B3"; -- and x3, x1, x2 expected 10
    wait for 20 ns;

    alu_oper_sel <= "10";
    ins          <= x"0020E1B3"; -- or x3, x1, x2 expected 11
    wait for 20 ns;

    -- i, s type
    alu_oper_sel <= "00";
    ins          <= x"0080A283"; -- lw x5, 8(x1) expected 00
    wait for 20 ns;

    alu_oper_sel <= "00";
    ins          <= x"0050A623"; -- sw x5, 12(x1) expected 00
    wait for 20 ns;

    alu_oper_sel <= "00";
    ins          <= x"FFC0A283"; -- lw x5, -4(x1) expected 00
    wait for 20 ns;

    -- b type
    alu_oper_sel <= "01";
    ins          <= x"00208863"; -- beq x1, x2, 16 expected 01
    wait for 20 ns;

    alu_oper_sel <= "01";
    ins          <= x"FE208CE3"; -- beq x1, x2, -8 expected 01
    wait for 20 ns;

    wait;

  end process;
end architecture;