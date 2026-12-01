library ieee;
use ieee.std_logic_1164.all;

entity calc_alu is
    port (clk : in std_logic;
          e : in std_logic;
          x, y, z : in  std_logic;
          a, b : in  std_logic_vector(5 downto 0);
          leds : out std_logic_vector(5 downto 0));
end entity calc_alu;

architecture estrutural of calc_alu is
    component alu is
        port (a, b : in std_logic_vector(5 downto 0);
              x, y, z : in std_logic;
              s : out std_logic_vector(5 downto 0));
    end component;

    component registrador_6bits is
        port (clk, ld : in std_logic;
              d : in  std_logic_vector(5 downto 0);
              q : out std_logic_vector(5 downto 0));
    end component;

    signal s : std_logic_vector(5 downto 0);
begin
    u_alu : alu port map (a => a, b => b, x => x, y => y, z => z, s => s);

    u_reg : registrador_6bits port map (clk => clk, ld => e, d => s, q => leds);
end architecture estrutural;
