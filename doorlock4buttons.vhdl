library ieee;
use ieee.std_logic_1164.All

entity doorlock is 
clk,clr:in std_logic;
btn:in std_logic_vector(1 downto 0);
sw:in std_logic_vector(7 downto 0);
pass,fail:out std_logic;
end doorlock;




--for the architecture i m using moore machine pure 
architecture arch_doorlock of doorlock is 

type signal_t is (s0,s1,s2,s3,s4_pass,er1,er2,er3,er_fail);
signal ps: signal_t;     ----------ps=present State
signal ns:signal_t;-----------------ns=next state


begin 

--bloc c1 is the bigger one that contains the states and should be made according FSM

C1:process(ps,btn)
    begin
    if clr=1 then 
    ns <= s0;
    elsif rising edge(clk) then 
      case ps is 
        when s0 =>
            
            if bn=sw(7:6) then 
                ns <= s1 ;
            end if 
            else 
                ns<= er1;
        when s1 =>
            if bn=sw(5:4) then 
                 ns <= s2;
            else 
                ns <= er2;
            end if 
        when s2 => 
            if bn=sw(3:2) then 
                  ns <=s3;
            else 
                  ns <= er3;
            end if 
        when s3 =>
            if bn=sw(1:0) then
                  ns <= s4_pass;
            else 
                  ns <=er_fail 
            end if       
        when s4_pass =>
             if bn=sw(7:6) then 
                  ns <= s1;
             else 
                  ns<= er1;
             end if 
        when er1 =>
            ns <= er2;
        when er2 =>
            ns <= er3;
        when er3 =>
            ns <= er_fail;
        when er_fail =>
            if bn=sw(7:6) then 
            ns <= s1 ;
            else 
            ns <= er1;
            end if
        when others => null;
        end process;        
       end case;
    end process

--bloc state register is the same in all the moore  machines i  m working with so far

C01: process (clk,clr)
     begin
     if clr =1 then 
        ps <= s0;
     else if rising edge (clk) then
        ns <= ps;
     end if 
     end process

            

--bloc C2 is last bloc it is not so much different from the blocks we ve done before

 
C2: process(ps)
    if ps = s4_pass then 
       pass <= '1';
    else 
        pass <='0';        
         
    if ps=er_fail then   
        fail='1';   
        else
        fail='0';
        end if
    
    end process;




end arch_door_lock;


----------note :task is easy if u start by understanding the fsm going backwards
