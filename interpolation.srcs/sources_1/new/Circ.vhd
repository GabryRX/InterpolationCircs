library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Circ is
    generic (l:integer:= 8);
    Port ( X : in STD_LOGIC_VECTOR (l-1 downto 0);
           Y : in STD_LOGIC_VECTOR (l-1 downto 0);
           s : in STD_LOGIC_VECTOR (l-1 downto 0);
           clk:in STD_LOGIC;
           I : out STD_LOGIC_VECTOR (l-1 downto 0));
end Circ;

architecture myCirc of Circ is
    component Mul8b
    Port ( A : in STD_LOGIC_VECTOR (l-1 downto 0);
           B : in STD_LOGIC_VECTOR (l-1 downto 0);
           cin : in STD_LOGIC;
           M : out STD_LOGIC_VECTOR (2*l downto 0));
    end component;
    component HierarchicalCLAb
        generic(n : integer := 4; h:integer:=2);
        Port ( A : in STD_LOGIC_VECTOR (n*h-1 downto 0);
               B : in STD_LOGIC_VECTOR (n*h-1 downto 0);
               cin : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (n*h downto 0));
    end component;
    component HybridAdder
    generic(h : integer := 4; m:integer:=4);
        Port ( A : in STD_LOGIC_VECTOR (m*h-1 downto 0);
               B : in STD_LOGIC_VECTOR (m*h-1 downto 0);
               cin : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (m*h downto 0));
     end component;
     component Regx
             generic(n:integer);
             Port(D : in STD_LOGIC_VECTOR (n-1 downto 0);
                    clk : in STD_LOGIC;
                    Q : out STD_LOGIC_VECTOR (n-1 downto 0));
     end component;
     signal RX,RY,Rs:STD_LOGIC_VECTOR(l-1 downto 0);
     signal Ns:STD_LOGIC_VECTOR (l-1 downto 0);
     signal d:STD_LOGIC_VECTOR (l downto 0);
     signal XNS,YS:STD_LOGIC_VECTOR(2*l downto 0);
     signal RI:STD_LOGIC_VECTOR(2*l downto 0);
begin
    RegXs:Regx generic map(l) port map(X,clk,RX);
    RegY:Regx generic map(l) port map(Y,clk,RY);
    Regs:Regx generic map(l) port map(s,clk,Rs);
    --1-s
    Ns<=not(Rs);
    HCLA: HierarchicalCLAb generic map(4,2) port map("11111111",Ns,'1',d);
    --X*(1-s)
    MulXNS:Mul8b port map(RX,d(l-1 downto 0),'0',XNS);
    --Y*s
    MulYS:Mul8b port map(RY,s,'0',YS);
    --X*(1-s)+Y*s
    SumEnd:HybridAdder generic map(4,4) port map(XNS(2*l-1 downto 0),YS(2*l-1 downto 0),'0',RI);
    --f^(x)<<8
    RegI:Regx generic map(l) port map(RI(2*l-1 downto l),clk,I);
end myCirc;
