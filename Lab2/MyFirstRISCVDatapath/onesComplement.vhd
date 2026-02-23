-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- onescomplement
-------------------------------------------------------------------------
-- DESCRIPTION: ones complement
-- 
--
--9/12/25



-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;


entity onesComplement is
    generic(N: integer :=32);
    port(
        i_A : in std_logic_vector(N-1 downto 0);
        o_O : out std_logic_vector(N-1 downto 0)
    );
    end onesComplement;


    architecture structural of onesComplement is
        component invg is
            port(
            i_A	: in std_logic;
            o_F	: out std_logic);
            end component;

            begin
                G_NBit_Comp: for k in 0 to N-1 generate
                complement: invg port map(
                    i_A => i_A(k),
                    o_F => o_O(k)
                );

                end generate G_NBit_Comp;
                end structural;
