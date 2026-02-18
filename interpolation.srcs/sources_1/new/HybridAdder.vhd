library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity HybridAdder is
    generic(h : integer := 4; m:integer:=4);
    Port ( A : in STD_LOGIC_VECTOR (m*h-1 downto 0);
           B : in STD_LOGIC_VECTOR (m*h-1 downto 0);
           cin : in STD_LOGIC;
           S : out STD_LOGIC_VECTOR (m*h downto 0));
end HybridAdder;

architecture Structural of HybridAdder is
    component CarrySkip4b
    Port ( A : in STD_LOGIC_VECTOR (m-1 downto 0);
           B : in STD_LOGIC_VECTOR (m-1 downto 0);
           cin : in STD_LOGIC;
           cout : inout STD_LOGIC;
           S : out STD_LOGIC_VECTOR (m-1 downto 0));
     end component;
     component CLA4b
     Port ( A : in STD_LOGIC_VECTOR (m-1 downto 0);
                B : in STD_LOGIC_VECTOR (m-1 downto 0);
                cin : in STD_LOGIC;
                cout : inout STD_LOGIC;
                S : out STD_LOGIC_VECTOR (m-1 downto 0));
     end component;
     signal C:STD_LOGIC_VECTOR(h downto 0);
begin
    C(0)<=cin;
    CLA0: CLA4b port map (A(m-1 downto 0),B(m-1 downto 0),C(0),C(1),S(m-1 downto 0));
    myFor: for i in 2 to h generate
        CSA: CarrySkip4b port map(A((i*m)-1 downto (i-1)*m),B((i*m)-1 downto (i-1)*m),C(i-1),C(i),S((i*m)-1 downto (i-1)*m));
    end generate;
    S(h*m)<=C(h);
end Structural;
