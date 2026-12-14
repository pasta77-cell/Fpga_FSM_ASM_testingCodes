use IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity doorLock is 

din,clk,clr:in std_logic;
dout:out std_logic;

end entity;


architecture arch_doorlock of doorLock is 
type state_t is (s0,s1,s2,s3);
signal ps:state_t := s0;
signal ns:state_t:=s0;
----ns=next state
----ps=present state
B3: process(ps,din)
    begin
        if ps=s3 then 
            if din=1 then 
                d_out=1 
            else 
                d_out=0
            end if 
        end if 
    end process

B2:process(clk,clr)
   begin
       if clr=1 than 
            ps<=s0;
        elsif rising edge (clk) then 
            ps<=ns;
       end if 
   end process

B1:process(ps,din)
   begin
       case ps is 
            when s0 =>
                if din=1 then ns<=s1;
                else
                ns <=s0;
            when s1 =>
                if din=1 then ns <=s2;
                else 
                ns<=s1;
            when s2 => 
                if din= then ns<=s2;
                else 
                ns<= s3;
            when s3 => 
                if din=1 then ns <=s1;
                else 
                ns<= s0;
        end case 
    end process;

end arch_doorLock;

