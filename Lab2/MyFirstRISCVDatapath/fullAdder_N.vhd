-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- onescomplement
-------------------------------------------------------------------------
-- DESCRIPTION: N bit full adder circuit
-- 
--
--9/12/25

-------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.all;

entity fullAdder_N is
    generic(N: integer :=32);
    port(
        i_X : in std_logic_vector(N-1 downto 0);
        i_Y : in std_logic_vector(N-1 downto 0);
        i_C : in std_logic;
        o_S : out std_logic_vector(N-1 downto 0);
        carryFinal : out std_logic
    ); end fullAdder_N;

    architecture structural of fullAdder_N is
        component fullAdder is 
         port(
        i_X : in std_logic;
        i_Y : in std_logic;
        i_C : in std_logic;
        o_S : out std_logic;
        o_CO : out std_logic
    ); end component;

    signal carryArray : std_logic_vector(32 downto 0);

    begin
        carryArray(0) <= i_C; -- hard coding for this is needed
         G_NBit_fullAdd: for i in 0 to N-1 generate
         ADDI: fullAdder
         port map(
            i_X => i_X(i),
            i_Y => i_Y(i),
            i_C => carryArray(i),
            o_S => o_S(i),
            o_CO => carryArray(i+1)
         ); end generate G_NBit_fullAdd;
         carryFinal <= carryArray(32);
         end structural;
         