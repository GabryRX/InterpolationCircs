library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CLA4b is
    generic(n : integer := 4);
    Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           cin : in STD_LOGIC;
           cout : out STD_LOGIC;
           S : out STD_LOGIC_VECTOR (n-1 downto 0));
end CLA4b;

architecture Behavioral of CLA4b is
    signal P,G:STD_LOGIC_VECTOR(n-1 downto 0);
    signal C:STD_LOGIC_VECTOR (n downto 0);
begin
    C(0)<=cin;
    P<=A xor B;
    G<=A and B;
    
    C(1)<=G(0) or (P(0) and C(0));
    C(2) <= G(1) or (P(1) and G(0)) or (P(1) and P(0) and C(0));
    C(3) <= G(2) or (P(2) and G(1)) or (P(2) and P(1) and G(0)) or (P(2) and P(1) and P(0) and C(0));
    C(4) <= G(3) or (P(3) and G(2)) or (P(3) and P(2) and G(1)) or
       (P(3) and P(2) and P(1) and G(0)) or (P(3) and P(2) and P(1) and P(0) and C(0));
    S<=P xor C(n-1 downto 0);
    cout<=C(n);
end Behavioral;
