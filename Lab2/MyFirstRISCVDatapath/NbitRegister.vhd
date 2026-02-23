-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- Nbit register.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the for the structural implementation of the nbit register
-- implementation
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity NbitRegister is 
generic (N: integer:= 32);
port(
    i_CLK: in std_logic; --clock
    i_RST: in std_logic; -- reset signal
    i_WE : in std_logic; --enable signal
    i_D: in std_logic_vector(N-1 downto 0); --input
    o_Q: out std_logic_vector(N-1 downto 0) -- output
);
end NbitRegister;

architecture structural of NbitRegister is
    component dffg
    port(
         i_CLK : in  STD_LOGIC;
            i_RST : in  STD_LOGIC;
            i_WE  : in  STD_LOGIC;
            i_D   : in  STD_LOGIC;
            o_Q   : out STD_LOGIC

    );
    end component;

    begin
        instanReg: for i in 0 to N-1 generate
        ff: dffg
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => i_WE,
            i_D   => i_D(i),          
            o_Q   => o_Q(i)

        );
        end generate;
        end structural;

