library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity SimHybridAdder is
    
end SimHybridAdder;

architecture Sim of SimHybridAdder is
    component HybridAdder
    generic(h : integer := 4; m:integer:=4);
    Port ( A : in STD_LOGIC_VECTOR (h*m-1 downto 0);
               B : in STD_LOGIC_VECTOR (h*m-1 downto 0);
               cin : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (h*m downto 0));
   end component;
   --component CLA4b
   --Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
   --           B : in STD_LOGIC_VECTOR (n-1 downto 0);
   --           cin : in STD_LOGIC;
   --           cout : inout STD_LOGIC;
   --           S : out STD_LOGIC_VECTOR (n-1 downto 0));
   --end component;
   --component CarrySkip4b
   --Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
   --           B : in STD_LOGIC_VECTOR (n-1 downto 0);
   --           cin : in STD_LOGIC;
   --           cout : inout STD_LOGIC;
   --           S : out STD_LOGIC_VECTOR (n-1 downto 0));
   --end component;
   signal IA,IB:STD_LOGIC_VECTOR(15 downto 0);
   signal Icin:STD_LOGIC;
   signal OS:STD_LOGIC_VECTOR(16 downto 0);
begin
    CUT:HybridAdder port map (IA,IB,Icin,OS);
    process begin
        wait for 103ns;
        IA<=conv_std_logic_vector(33695,16);
        IB<=conv_std_logic_vector(21853,16);
        Icin<='0';
        wait for 103ns;
        IA<=conv_std_logic_vector(3695,16);
        IB<=conv_std_logic_vector(2853,16);
        Icin<='0';
   end process;
end Sim;
