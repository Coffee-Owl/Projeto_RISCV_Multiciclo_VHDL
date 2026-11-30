library ieee;
use ieee.std_logic_1164.all;    
use ieee.numeric_std.all;

entity banco_registradores is
    port (
        rs1             : in STD_LOGIC_VECTOR(4 downto 0);
        rs2             : in STD_LOGIC_VECTOR(4 downto 0);
        rd              : in STD_LOGIC_VECTOR(4 downto 0);
        DadoEscrita     : in STD_LOGIC_VECTOR(31 downto 0);
        EscreveReg      : in STD_LOGIC;
        clk             : in STD_LOGIC;
        rst             : in STD_LOGIC;
        Dado1           : out STD_LOGIC_VECTOR(31 downto 0);
        Dado2           : out STD_LOGIC_VECTOR(31 downto 0)
    );
end entity;

architecture rtl of banco_registradores is
    type banco_t is array (0 to 31) of std_logic_vector(31 downto 0);
    signal registradores : banco_t := (others => (others => '0'));
begin
    Dado1 <= (others => '0') when rs1 = "00000" else registradores(to_integer(unsigned(rs1)));
    Dado2 <= (others => '0') when rs2 = "00000" else registradores(to_integer(unsigned(rs2)));
    
    process (clk, rst)
    begin
        if rst = '1' then
            registradores <= (others => (others => '0'));
        elsif rising_edge(clk) then
            if EscreveReg = '1' and rd /= "00000" then
                registradores(TO_INTEGER(unsigned(rd))) <= DadoEscrita;
            end if;
        end if;
    end process;

end architecture;