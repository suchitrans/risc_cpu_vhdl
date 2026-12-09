library ieee;
use ieee.std_logic_1164.all;

entity immgen_tb is
end entity;

architecture rtl of immgen_tb is
  component immgen is
    port (
      ins     : in std_logic_vector(31 downto 0);
      ins_sel : in std_logic_vector(1 downto 0);
      imm_gen : out std_logic_vector(31 downto 0)
    );
  end component;

  signal ins     : std_logic_vector(31 downto 0);
  signal ins_sel : std_logic_vector(1 downto 0);
  signal imm_gen : std_logic_vector(31 downto 0);

begin
  immgen_inst : entity work.immgen
    port map
    (
      ins     => ins,
      ins_sel => ins_sel,
      imm_gen => imm_gen
    );

  p1 : process
  begin
    -- lw instruction
    ins_sel <= "00";
    ins     <= x"0080A283"; -- lw x5, 8(x1), expected output x"00000008"
    wait for 20 ns;
    ins <= x"FFC0A283"; -- lw x5, -4(x1), expected output x"FFFFFFFC"
    wait for 20 ns;
    ins <= x"7FF0A283"; -- lw x5, 2047(x1), expected output x"000007FF"
    wait for 20 ns;

    ins_sel <= "01";
    ins     <= x"0050A623"; -- sw x5, 12(x1), expected output x"0000000C"
    wait for 20 ns;
    ins <= x"FE50AC23"; -- sw x5, -8(x1), expected output x"FFFFFFF8"
    wait for 20 ns;

    ins_sel <= "10";
    ins     <= x"00208863"; -- beq x1, x2, 16, expected output x"00000010"
    wait for 20 ns;
    ins <= x"FE208CE3"; -- beq x1, x2, -8, expected output x"FFFFFFF8"
    wait for 20 ns;
    ins <= x"002080E3"; -- beq x1, x2, 2048, expected output x"00000800"
    wait for 20 ns;

    ins_sel <= "11";
    ins     <= x"0100006F"; -- jal x0, 16, expected output x"00000010"
    wait for 20 ns;
    ins <= x"FF1FF0EF"; -- jal x1, -16, expected output x"FFFFFFF0"
    wait for 20 ns;
    ins <= x"0010006F"; -- jal x0, 2048, expected output x"00000800"
    wait for 20 ns;
    ins <= x"0000106F"; -- jal x0, 4096, expected output x"00001000"
    wait for 20 ns;

    wait;

  end process;

end architecture;