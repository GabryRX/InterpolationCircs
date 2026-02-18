library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity SimCirc is
    generic (l:integer:= 8);
end SimCirc;

architecture Sim of SimCirc is
    component Circ
    Port ( X : in STD_LOGIC_VECTOR (l-1 downto 0);
           Y : in STD_LOGIC_VECTOR (l-1 downto 0);
           s : in STD_LOGIC_VECTOR (l-1 downto 0);
           clk:in STD_LOGIC;
           I : out STD_LOGIC_VECTOR (l-1 downto 0));
    end component;
    signal IX1,IX2,Iss:STD_LOGIC_VECTOR (7 downto 0);
    signal Iclk:STD_LOGIC:='0';
    signal OI:STD_LOGIC_VECTOR (7 downto 0);
    
begin
    CUT:Circ port map (IX1,IX2,Iss,Iclk,OI);
    process begin
        wait for 5ns;
        Iclk<=not(Iclk);
    end process;
    process begin
        wait for 103ns;
        --X1
        IX1<=conv_std_logic_vector(236,8);
        --X2
        IX2<=conv_std_logic_vector(150,8);
        wait for 103ns;
        Iss<=conv_std_logic_vector(64,8);
        wait for 103ns;
        Iss<=conv_std_logic_vector(128,8);
        wait for 103ns;
        Iss<=conv_std_logic_vector(192,8);
    end process;
end Sim;
