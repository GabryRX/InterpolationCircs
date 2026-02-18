library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CircRGB is
    generic (l:integer:= 8);
    Port ( X1,X2,X3 : in STD_LOGIC_VECTOR (l-1 downto 0);
           Y1,Y2,Y3 : in STD_LOGIC_VECTOR (l-1 downto 0);
           s : in STD_LOGIC_VECTOR (l-1 downto 0);
           clk:in STD_LOGIC;
           I1,I2,I3 : out STD_LOGIC_VECTOR (l-1 downto 0));    
end CircRGB;

architecture myCirc of CircRGB is
    component Circ
    Port ( X : in STD_LOGIC_VECTOR (l-1 downto 0);
               Y : in STD_LOGIC_VECTOR (l-1 downto 0);
               s : in STD_LOGIC_VECTOR (l-1 downto 0);
               clk:in STD_LOGIC;
               I : out STD_LOGIC_VECTOR (l-1 downto 0));
    end component;
begin
    R:Circ port map (X1,Y1,s,clk,I1);
    G:Circ port map (X2,Y2,s,clk,I2);
    B:Circ port map (X3,Y3,s,clk,I3);
end myCirc;
