library ieee;
use ieee.std_logic_1164.all;

entity abext is
    port (x, y, z : in std_logic;
          a, b : in std_logic;
          ia, ib : out std_logic);
end entity abext;

architecture logica of abext is
begin
    ia <= ((not x) and a)
       or (x and (not y) and a and b)
       or (x and (not y) and z and a)
       or (x and z and (not a) and b)
       or (x and y and z and (not a))
       or (x and y and (not a) and b)
       or (x and y and (not z) and a and (not b));

    ib <= ((not x) and (not y)) and (z xor b);
end architecture logica;
