library ieee;
use ieee.std_logic_1164.all;

entity extensor is
    port (a, b : in std_logic_vector(5 downto 0);
          x, y, z : in std_logic;
          ia, ib : out std_logic_vector(5 downto 0);
          cin : out std_logic);
end entity extensor;

architecture behav of extensor is
    component abext is
        port (x, y, z : in std_logic;
              a, b : in  std_logic;
              ia, ib : out std_logic);
    end component;

    component cinext is
        port (x, y, z : in std_logic;
              cin : out std_logic);
    end component;
begin
    ext0 : abext port map (x => x, y => y, z => z, a => a(0), b => b(0), ia => ia(0), ib => ib(0));
    ext1 : abext port map (x => x, y => y, z => z, a => a(1), b => b(1), ia => ia(1), ib => ib(1));
    ext2 : abext port map (x => x, y => y, z => z, a => a(2), b => b(2), ia => ia(2), ib => ib(2));
    ext3 : abext port map (x => x, y => y, z => z, a => a(3), b => b(3), ia => ia(3), ib => ib(3));
    ext4 : abext port map (x => x, y => y, z => z, a => a(4), b => b(4), ia => ia(4), ib => ib(4));
    ext5 : abext port map (x => x, y => y, z => z, a => a(5), b => b(5), ia => ia(5), ib => ib(5));

    extc : cinext port map (x => x, y => y, z => z, cin => cin);
end architecture behav;