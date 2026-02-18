library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Regx is
    generic(n : integer := 8);
    Port ( D : in STD_LOGIC_VECTOR (n-1 downto 0);
           clk : in STD_LOGIC;
           Q : out STD_LOGIC_VECTOR (n-1 downto 0));
end Regx;

architecture Behavioral of Regx is

begin
    process(clk) begin
        if rising_edge(clk) then
            Q<=D;
        end if;
    end process;

end Behavioral;
