-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mux2t1.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the implementation of stuctural implementation of a 2 to 1 multiplexer
-- 
--
--9/12/25



-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux2t1 is
    port(
        i_D0 : in std_logic;
        i_D1 : in std_logic;
        i_S : in std_logic;
        o_O : out std_logic
    );
    end mux2t1;

    architecture structure of mux2t1 is
        component invg
        port(
            i_A : in std_logic;
            o_F : out std_logic
        );
        end component;

        component andg2
        port(
            i_A : in std_logic;
            i_B : in std_logic;
            o_F : out std_logic
        );
        end component;
        
         component org2
        port(
            i_A : in std_logic;
            i_B : in std_logic;
            o_F : out std_logic
        );
        end component;

        signal notS, sAndA, sAndB : std_logic;


        begin
            noTS1: invg
            port map(
                i_A => i_S , 
                o_F => notS
            );

            sNotA1: andg2
            port map(
                i_A => i_D0 ,
                i_B => notS, 
                o_F => sAndA
            );

             sandB1: andg2
            port map(
                i_A => i_D1 ,
                i_B => i_S, 
                o_F => sAndB
            );

            added: org2
            port map(
                i_A => sAndA,
                i_B => sAndB, 
                o_F => o_O
            );
            end structure;