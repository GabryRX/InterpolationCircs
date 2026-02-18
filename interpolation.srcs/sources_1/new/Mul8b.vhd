library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mul8b is
    generic(n : integer := 16;l:integer:=8);
    Port ( A : in STD_LOGIC_VECTOR (l-1 downto 0);
           B : in STD_LOGIC_VECTOR (l-1 downto 0);
           cin : in STD_LOGIC;
           M : out STD_LOGIC_VECTOR (2*l downto 0));
end Mul8b;

architecture Structural of Mul8b is
    component HybridAdder
        Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
               B : in STD_LOGIC_VECTOR (n-1 downto 0);
               cin : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (n downto 0));
    end component;
    signal MP1,MP2,MP3,MP4,MP5,MP6,MP7,MP8:STD_LOGIC_VECTOR(l-1 downto 0);
    signal M1,M2,M3,M4,M5,M6,M7,M8:STD_LOGIC_VECTOR(2*l-1 downto 0);
    signal M12,M34,M56,M78:STD_LOGIC_VECTOR(2*l downto 0);
    signal M1234,M5678:STD_LOGIC_VECTOR(2*l downto 0);
begin
    myfor:for i in 0 to l-1 generate
        MP1(i)<=A(i)and B(0);
        MP2(i)<=A(i)and B(1);
        MP3(i)<=A(i)and B(2);
        MP4(i)<=A(i)and B(3);
        MP5(i)<=A(i)and B(4);
        MP6(i)<=A(i)and B(5);
        MP7(i)<=A(i)and B(6);
        MP8(i)<=A(i)and B(7);
    end generate;
    M1<="00000000" & MP1;
    M2<="0000000"&MP2&"0";
    M3<="000000"&MP3&"00";
    M4<="00000"&MP4&"000";
    M5<="0000"&MP5&"0000";
    M6<="000"&MP6&"00000";
    M7<="00"&MP7&"000000";
    M8<="0"&MP8&"0000000";
   Add1:HybridAdder port map(M1,M2,cin,M12); 
   Add2:HybridAdder port map(M3,M4,cin,M34);
   Add3:HybridAdder port map(M5,M6,cin,M56); 
   Add4:HybridAdder port map(M7,M8,cin,M78);
   
   Add12:HybridAdder port map(M12(n-1 downto 0),M34(n-1 downto 0),cin,M1234);
   Add34:HybridAdder port map(M56(n-1 downto 0),M78(n-1 downto 0),cin,M5678);
   
   AddM:HybridAdder port map(M1234(n-1 downto 0),M5678(n-1 downto 0),cin,M);
end Structural;
