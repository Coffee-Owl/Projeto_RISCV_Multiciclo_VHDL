library ieee;
use ieee.std_logic_1164.all;
use std.textio.all;

entity memoria is
    port (
        clk            : in std_logic;
        EscreveMem     : in std_logic_vector(31 downto 0);
        LeMem          : in std_logic;
        Endereco       : in std_logic_vector(31 downto 0);
        DadoEscrita    : in std_logic_vector(31 downto 0);
        DadoLido       : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of memoria is

begin

    

end architecture;