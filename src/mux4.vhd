library ieee;
use ieee.std_logic_1164.all;    

entity mux4 is
    generic (
        WIDTH       : integer := 32
    );
    port (
        d0          : in STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        d1          : in STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        d2          : in STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        d3          : in STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        sel         : in STD_LOGIC_VECTOR(1 downto 0);
        y           : out STD_LOGIC_VECTOR(WIDTH-1 downto 0)
    );
end entity;

architecture rtl of mux4 is

begin
    with sel select
        y <= d0 when "00",
             d1 when "01",
             d2 when "10",
             d3 when others;
    
end architecture;