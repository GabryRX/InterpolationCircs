library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity SimMul is
    
end SimMul;

architecture Sim of SimMul is
    component Mul8b
    generic(n : integer := 16;l:integer:=8);
    Port ( A : in STD_LOGIC_VECTOR (l-1 downto 0);
               B : in STD_LOGIC_VECTOR (l-1 downto 0);
               cin : in STD_LOGIC;
               M : out STD_LOGIC_VECTOR (n downto 0));
    end component;
    component Regx
    generic(n : integer);
        Port ( D : in STD_LOGIC_VECTOR (n-1 downto 0);
               clk : in STD_LOGIC;
               Q : out STD_LOGIC_VECTOR (n-1 downto 0));
     end component;
    signal IA,IB:STD_LOGIC_VECTOR(7 downto 0);
    signal RA,RB:STD_LOGIC_VECTOR(7 downto 0);
    signal Icin:STD_LOGIC;
    signal Iclk:STD_LOGIC:='0';
    signal OM:STD_LOGIC_VECTOR(16 downto 0);
    signal RM:STD_LOGIC_VECTOR(16 downto 0);
begin
    RegA:RegX generic map(8) port map(IA,Iclk,RA);
    RegB:RegX generic map(8) port map(IB,Iclk,RB);
    CUT:Mul8b port map (RA,RB,Icin,RM);
    RegM:RegX generic map(17) port map(RM,Iclk,OM);
    process begin
        wait for 5ns;
        Iclk<=not(Iclk);
    end process;
   process begin
       wait for 103ns;
       IA<=conv_std_logic_vector(25,8);
       IB<=conv_std_logic_vector(40,8);
       Icin<='0';
   end process;
end Sim;
