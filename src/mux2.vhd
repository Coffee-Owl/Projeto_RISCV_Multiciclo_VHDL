library ieee;
use ieee.std_logic_1164.all;    

entity mux2 is
    generic (
        WIDTH       : integer := 32
    );
    port (
        d0          : in STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        d1          : in STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        sel         : in STD_LOGIC;
        y           : out STD_LOGIC_VECTOR(WIDTH-1 downto 0)
    );
end entity;

architecture rtl of mux2 is

begin
    y <= d0 when sel = '0' else d1;

end architecture;