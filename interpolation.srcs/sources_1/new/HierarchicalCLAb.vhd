library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity HierarchicalCLAb is
    generic(n : integer := 4; h:integer:=2);
    Port ( A : in STD_LOGIC_VECTOR (n*h-1 downto 0);
           B : in STD_LOGIC_VECTOR (n*h-1 downto 0);
           cin : in STD_LOGIC;
           S : out STD_LOGIC_VECTOR (n*h downto 0));
end HierarchicalCLAb;

architecture Structural of HierarchicalCLAb is
    component CLA4b
    Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           cin : in STD_LOGIC;
           cout : out STD_LOGIC;
           S : out STD_LOGIC_VECTOR (n-1 downto 0));
    end component;
    signal C:STD_LOGIC_VECTOR (h downto 0);
begin
    C(0)<=cin;
    myFor: for i in 1 to h generate
        CLA4x: CLA4b port map (A((i*n)-1 downto (i-1)*n),B((i*n)-1 downto (i-1)*n),C(i-1),C(i),S(i*n-1 downto (i-1)*n));
    end generate;
    S(n*h)<=C(h);
end Structural;
