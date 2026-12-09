library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity immgen is
  port (
    ins     : in std_logic_vector(31 downto 0); -- defined (31 downto 0) instead of (31 downto 7) to write TB easily
    ins_sel : in std_logic_vector(1 downto 0);
    imm_gen : out std_logic_vector(31 downto 0)
  );
end entity;

architecture rtl of immgen is
begin
  with ins_sel select
    imm_gen <= std_logic_vector'(31 downto 12 => ins(31)) & (ins(31 downto 20)) when "00",
    std_logic_vector'(31 downto 12            => ins(31)) & (ins(31 downto 25) & (ins(11 downto 7))) when "01",
    std_logic_vector'(31 downto 13            => ins(31)) & (ins(31)) & ins(7) & ins(30 downto 25) & ins(11 downto 8) & '0' when "10",
    std_logic_vector'(31 downto 21            => ins(31)) & ins(31) & ins(19 downto 12) & ins(20) & ins(30 downto 21) & '0' when others;

end architecture;