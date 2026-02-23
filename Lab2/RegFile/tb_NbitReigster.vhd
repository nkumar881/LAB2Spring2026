-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tbNbit register.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the test for the nbit register
-- implementation
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_NbitRegister is
    generic(
    gCLK_HPER : time := 50 ns
);

end tb_NbitRegister;

architecture behavior of tb_NbitRegister is

  
    constant cCLK_PER  : time := gCLK_HPER * 2;
    constant N: integer:= 32;
    
    component NbitRegister
        generic (N : integer);
        port (
            i_CLK : in  STD_LOGIC;
            i_RST : in  STD_LOGIC;
            i_WE  : in  STD_LOGIC;
            i_D   : in  STD_LOGIC_VECTOR(N-1 downto 0);
            o_Q   : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;

    signal td, tq : std_logic_vector(31 downto 0);
    signal tclk, trst, twe  : std_logic;
    -- td and tq are 1 byte each and the rest are bits, the t stands for test

begin

   
    DUT: NbitRegister
        generic map (N => N)
        port map (
            i_CLK => tclk,
            i_RST => trst,
            i_WE  => twe,
            i_D   => td,
            o_Q   => tq
        );

    
    edgeClock: process
    begin
        tclk <= '0';
        wait for gCLK_HPER;
        tclk <= '1';
        wait for gCLK_HPER;
    end process;
  
    
    test: process
    begin
        --set the initial register to 0
        trst <= '1';
        twe <= '0';
        td <= X"00000000";
         wait for cCLK_PER;
       
         trst <= '0';
        twe <= '1';
        td <= X"FF66FF66";
         wait for cCLK_PER;
        --load this into the regiter 
        

        trst <= '0';
        twe <= '0';
        td <= X"36267523";
         wait for cCLK_PER;
         --disables wrtiing so should hold the same value

        trst <= '1';
        twe <= '0';
        td <= X"36267523";
         wait for cCLK_PER;
        --tthe value should reset to 0
        wait;
    end process;
  
end behavior;
