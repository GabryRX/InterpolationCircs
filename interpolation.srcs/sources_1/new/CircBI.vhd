library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CircBI is
    generic (l:integer:= 8);
    Port ( X1,X2: in STD_LOGIC_VECTOR (l-1 downto 0);
           Y1,Y2 : in STD_LOGIC_VECTOR (l-1 downto 0);
           s,d : in STD_LOGIC_VECTOR (l-1 downto 0);
           clk:in STD_LOGIC;
           I1,I2,IIF : out STD_LOGIC_VECTOR (l-1 downto 0));
end CircBI;

architecture myCirc of CircBI is
component Circ
    Port ( X : in STD_LOGIC_VECTOR (l-1 downto 0);
               Y : in STD_LOGIC_VECTOR (l-1 downto 0);
               s : in STD_LOGIC_VECTOR (l-1 downto 0);
               clk:in STD_LOGIC;
               I : out STD_LOGIC_VECTOR (l-1 downto 0));
    end component;
    signal IL,IR:STD_LOGIC_VECTOR (l-1 downto 0);
begin
    Left:Circ port map (X1,Y1,s,clk,IL);
    Right:Circ port map (X2,Y2,s,clk,IR);
    I1<=IL;
    I2<=IR;
    O:Circ port map (IL,IR,d,clk,IIF);

end myCirc;
