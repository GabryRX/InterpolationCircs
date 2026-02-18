library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity SimCircRGB is
    generic (l:integer:= 8);
end SimCircRGB;

architecture Sim of SimCircRGB is
    component CircRGB
    Port ( X1,X2,X3 : in STD_LOGIC_VECTOR (l-1 downto 0);
               Y1,Y2,Y3 : in STD_LOGIC_VECTOR (l-1 downto 0);
               s : in STD_LOGIC_VECTOR (l-1 downto 0);
               clk:in STD_LOGIC;
               I1,I2,I3 : out STD_LOGIC_VECTOR (l-1 downto 0));    
    end component;
    signal RX1,GX1,BX1,RX2,GX2,BX2,Iss:STD_LOGIC_VECTOR (7 downto 0);
    signal Iclk:STD_LOGIC:='0';
    signal RI,GI,BI:STD_LOGIC_VECTOR (7 downto 0);
    
begin
    CUT:CircRGB port map (RX1,GX1,BX1,RX2,GX2,BX2,Iss,Iclk,RI,GI,BI);
    process begin
        wait for 5ns;
        Iclk<=not(Iclk);
    end process;
    process begin
        wait for 103ns;
        --RGB X1
        RX1<=conv_std_logic_vector(50,8);
        GX1<=conv_std_logic_vector(0,8);
        BX1<=conv_std_logic_vector(200,8);
        --RGB X2
        RX2<=conv_std_logic_vector(255,8);
        GX2<=conv_std_logic_vector(20,8);
        BX2<=conv_std_logic_vector(100,8);
        
        wait for 103ns;
        Iss<=conv_std_logic_vector(64,8);
        wait for 103ns;
        Iss<=conv_std_logic_vector(128,8);
        wait for 103ns;
        Iss<=conv_std_logic_vector(192,8);
    end process;
end Sim;
