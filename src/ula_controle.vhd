library ieee;   
use ieee.std_logic_1164.all;

entity ula_controle is
    port (
        ALUOp       :   in std_logic_vector(1 downto 0);
        funct7      :   in std_logic_vector(6 downto 0);
        funct3      :   in std_logic_vector (2 downto 0);
        ALUControl  :   out std_logic_vector (3 downto 0)
    );
end entity ula_controle;

architecture rtl of ula_controle is
    signal aluCtrl : std_logic_vector(3 downto 0);
begin
    process (ALUOp, funct7, funct3)
    begin
        case ALUOp is
            when "00" =>
                aluCtrl <= "0010";
            when "01" =>
                aluCtrl <= "0110";
            when "10" =>
                case funct3 is
                    when "000" =>
                        if funct7 = "0100000" then
                            aluCtrl <= "0110";
                        else
                            aluCtrl <= "0010";
                        end if;
                    when "010" =>
                        aluCtrl <= "0111";
                    when "100" =>
                        aluCtrl <= "0011";
                    when "110" =>
                        aluCtrl <= "0001";
                    when "111" =>
                        aluCtrl <= "0000";
                    when others =>
                        aluCtrl <= "0010";
                end case;
            when "11" =>
                aluCtrl <= "1111";
            when others =>
                aluCtrl <= (others => '0');
        end case;
    end process;
    
    ALUControl <= aluCtrl;

end architecture;