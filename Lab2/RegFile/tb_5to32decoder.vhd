-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- 5to32 decoder.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the tb for the 5 to 32 decoder
-- implementation
--
-------------------------------------------------------------------------
library IEEE;
library IEEE;
use IEEE.std_logic_1164.all;

entity tb5to32decoder is
    generic (
        gCLK_HPER : time := 50 ns  
    );
end tb5to32decoder;
architecture behavior of tb5to32decoder is
    
    component decoder5to32
        port (
            i_s : in  STD_LOGIC_VECTOR(4 downto 0);
            o_O : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal ts : STD_LOGIC_VECTOR(4 downto 0);--input signal on the test becnh
    signal to1 : STD_LOGIC_VECTOR(31 downto 0);--output signal for the smae

begin
  
    DUT: decoder5to32
        port map (
            i_s => ts,
            o_O => to1
        );
  
    decodetb: process
    begin
        
        ts <= "00000";
        wait for 50 ns;
        -- x00000001
        ts <= "01010";
        wait for 50 ns;
        -- x00000400
        ts <= "10101";
        wait for 50 ns;
        -- 00200000
        ts <= "00111";
        wait for 50 ns;
        -- 00000080
        ts <= "11111";
        wait for 50 ns;
        -- 80000000

    
   
    
        wait;
    end process;
  
end behavior;