-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- onescomplement
-------------------------------------------------------------------------
-- DESCRIPTION: Full adder circuit
-- 
--
--9/12/25

-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;


entity fullAdder is
    port(
        i_X : in std_logic;
        i_Y : in std_logic;
        i_C : in std_logic;
        O_S : out std_logic;
        O_CO : out std_logic
    );
    end fullAdder;

    architecture structural of fullAdder is
        component andg2 is
            port(
                i_A : in std_logic;
                i_B : in std_logic;
                o_F : out std_logic
            );
            end component;

            component org2 is
            port(
                i_A : in std_logic;
                i_B : in std_logic;
                o_F : out std_logic
            );
            end component;

            component xorg2 is
            port(
                i_A : in std_logic;
                i_B : in std_logic;
                o_F : out std_logic
            );
            end component;


            signal xor1, and1, and2, and3, or1 : std_logic;

            begin
                proc1: xorg2
                port map(
                    i_A => i_X,
                    i_B => i_Y,
                    o_F => xor1
                );
                proc2: xorg2
                port map(
                    i_A => xor1,
                    i_B => i_C,
                    o_F => o_S
                );

                proc3: andg2
                port map(
                    i_A => i_X,
                    i_B => i_Y,
                    o_F => and1
                );
                proc4: andg2
                port map(
                    i_A => i_X,
                    i_B => i_C,
                    o_F => and2
                );
                proc5: andg2
                port map(
                    i_A => i_C,
                    i_B => i_Y,
                    o_F => and3
                );
                proc6: org2
                port map(
                    i_A => and1,
                    i_B => and2,
                    o_F => or1
                );
                 proc7: org2
                port map(
                    i_A => or1,
                    i_B => and3,
                    o_F => o_CO
                );
                end structural;
                
                
                
