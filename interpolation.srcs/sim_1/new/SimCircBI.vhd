library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity SimCircBI is
    generic (l:integer:= 8);
end SimCircBI;

architecture Sim of SimCircBI is
component CircBI
    Port ( X1,X2 : in STD_LOGIC_VECTOR (l-1 downto 0);
               Y1,Y2 : in STD_LOGIC_VECTOR (l-1 downto 0);
               s,d : in STD_LOGIC_VECTOR (l-1 downto 0);
               clk:in STD_LOGIC;
               I1,I2,IIF : out STD_LOGIC_VECTOR (l-1 downto 0));    
    end component;
    signal IX1,IX2,IX3,IX4,Iss,Id:STD_LOGIC_VECTOR (7 downto 0);
    signal Iclk:STD_LOGIC:='0';
    signal OI1,OI2,OY:STD_LOGIC_VECTOR (7 downto 0);
    
begin
    CUT:CircBI port map (IX1,IX3,IX2,IX4,Iss,Id,Iclk,OI1,OI2,OY);
    process begin
        wait for 5ns;
        Iclk<=not(Iclk);
    end process;
     process begin
           wait for 103ns;
           IX1<=conv_std_logic_vector(200,8);
           IX2<=conv_std_logic_vector(150,8);
           IX3<=conv_std_logic_vector(50,8);
           IX4<=conv_std_logic_vector(100,8);
           wait for 103ns;
           Iss<=conv_std_logic_vector(128,8);
           Id<=conv_std_logic_vector(128,8);
     end process;
end Sim;
