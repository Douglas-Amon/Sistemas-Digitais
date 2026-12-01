library ieee;
use ieee.std_logic_1164.all;

entity alu is
    port (a, b : in std_logic_vector(5 downto 0);
        x, y, z : in std_logic;
        s : out std_logic_vector(5 downto 0));
end entity alu;

architecture estrutura of alu is
    component extensor is
        port (a, b : in std_logic_vector(5 downto 0);
				  x, y, z : in  std_logic;
              ia, ib : out std_logic_vector(5 downto 0);
              cin : out std_logic);
    end component;

    component somador_6bits is
        port (A_val, B_val : in std_logic_vector(5 downto 0);
              ci_inicial : in std_logic;
              saida : out std_logic_vector(5 downto 0);
              co_soma : out std_logic);
    end component;

    signal ia, ib : std_logic_vector(5 downto 0);
    signal cin    : std_logic;
    signal cout   : std_logic;  -- nao usado na saída
begin
    ext  : extensor port map (a => a, b => b, x => x, y => y, z => z,
                              ia => ia, ib => ib, cin => cin);

    soma : somador_6bits port map (A_val => ia, B_val => ib, ci_inicial => cin,
                                   saida => s, co_soma => cout);
end architecture estrutura;