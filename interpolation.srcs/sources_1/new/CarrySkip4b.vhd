library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity CarrySkip4b is
    generic(n : integer := 4);
    Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           cin : in STD_LOGIC;
           cout : inout STD_LOGIC;
           S : out STD_LOGIC_VECTOR (n-1 downto 0));
end CarrySkip4b;

architecture Behavioral of CarrySkip4b is
    signal P,G: STD_LOGIC_VECTOR(n-1 downto 0);
    signal C: STD_LOGIC_VECTOR(n downto 0);
    signal contr:STD_LOGIC;
begin
     P(n-1 downto 0)<=A xor B;
     G(n-1 downto 0)<=A and B;
     C(0)<=cin;
     C(n downto 1)<=G or (P and C(n-1 downto 0));
     S<=P xor C(n-1 downto 0);
     contr<=P(0) and P(1) and P(2) and P(3);
     --Skip
     cout <= cin when contr = '1' else C(4);
end Behavioral;
