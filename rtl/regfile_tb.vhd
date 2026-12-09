library ieee;
use ieee.std_logic_1164.all;

entity regfile_tb is
end entity;

architecture sim of regfile_tb is
  component regfile is
    port (
      rs1, rs2, rd : in std_logic_vector(4 downto 0);
      wr_en, clk   : in std_logic;
      wr_data      : in std_logic_vector(31 downto 0);
      R_rs1, R_rs2 : out std_logic_vector (31 downto 0)
    );
  end component;
  signal rs1, rs2, rd : std_logic_vector(4 downto 0) := "00000";
  signal wr_en, clk   : std_logic                    := '0';
  signal wr_data      : std_logic_vector(31 downto 0);
  signal R_rs1, R_rs2 : std_logic_vector (31 downto 0);
begin

  regfile_inst : entity work.regfile
    port map
    (
      rs1     => rs1,
      rs2     => rs2,
      rd      => rd,
      wr_en   => wr_en,
      clk     => clk,
      wr_data => wr_data,
      R_rs1   => R_rs1,
      R_rs2   => R_rs2
    );
  clk <= not clk after 5 ns;
  p1 : process
  begin
    -- write to the register
    wr_en   <= '1';
    wr_data <= x"01010101";
    rd      <= "00101";
    wait until rising_edge(clk);

    wr_data <= x"74063163";
    rd      <= "10101";
    wait until rising_edge(clk);

    -- write to the reg0
    wr_data <= x"12345678";
    rd      <= "00000";
    wait until rising_edge(clk);

    wait for 10 ns;

    -- read from the register
    wr_en <= '0';
    rs1   <= "00101";
    rs2   <= "10101";

    wait for 20 ns;
    rs1 <= "00000";

    wait for 20 ns;

    wait;

  end process;
end architecture;
