-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- Nbit register.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the for the ALU unit so that add can be committed with immeadiate or with another register
-- implementation
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
--risc uses 12 bit immediates 
entity riscextender is
    port (
        imm : in  STD_LOGIC_VECTOR(11 downto 0); 
        extType : in  STD_LOGIC;                     
        Extended : out STD_LOGIC_VECTOR(31 downto 0)  
    );
end riscextender;

architecture Behavioral of riscextender is
begin
    process(imm, extType)
    begin
        if extType = '0' then
           Extended <= (31 downto 12 => '0') & imm;
           
        else
            
             Extended <= (31 downto 12 => imm(11)) & imm;
        end if;
    end process;
end Behavioral;
