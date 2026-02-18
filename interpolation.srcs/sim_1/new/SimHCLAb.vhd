library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity SimHCLAb is
    
end SimHCLAb;

architecture Sim of SimHCLAb is
    component HierarchicalCLAb
    generic(n : integer := 4; h : integer := 2);
        Port ( A : in STD_LOGIC_VECTOR (n*h-1 downto 0);
               B : in STD_LOGIC_VECTOR (n*h-1 downto 0);
               cin : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (n*h downto 0));
    end component;
    signal IA,IB:STD_LOGIC_VECTOR(7 downto 0);
    signal Icin:STD_LOGIC;
    signal S:STD_LOGIC_VECTOR(8 downto 0);
    signal OS:STD_LOGIC_VECTOR(7 downto 0);
begin
    CUT:HierarchicalCLAb port map (IA,IB,Icin,S);
    OS<=S(7 downto 0);
    process begin
        wait for 103ns;
        IA<=conv_std_logic_vector(200,8);
        IB<=conv_std_logic_vector(51,8);
        Icin<='0';
         wait for 103ns;
        IA<=conv_std_logic_vector(255,8);
        IB<=conv_std_logic_vector(166,8);
        Icin<='1';
   end process;

end Sim;
