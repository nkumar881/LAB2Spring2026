-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- regFile.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: rgister file implementation 
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tbregfile is
end tbregfile;

architecture behavior of tbregfile is

    component regFile
        Port (
            i_CLK      : in  STD_LOGIC;
            i_RST      : in  STD_LOGIC;
            i_RS       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RT       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RD       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RD_DATA  : in  STD_LOGIC_VECTOR(31 downto 0);
            o_RS  : out STD_LOGIC_VECTOR(31 downto 0);
            o_RT : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal tcl     : STD_LOGIC := '0';
    signal trst     : STD_LOGIC := '1';
    signal trs      : STD_LOGIC_VECTOR(4 downto 0);
    signal trt      : STD_LOGIC_VECTOR(4 downto 0);
    signal trd      : STD_LOGIC_VECTOR(4 downto 0);
    signal torddata : STD_LOGIC_VECTOR(31 downto 0);
    signal trsdata : STD_LOGIC_VECTOR(31 downto 0);
    signal trtdata : STD_LOGIC_VECTOR(31 downto 0);

begin

    DUT: regFile
        port map (
            i_CLK     => tcl,
            i_RST     => trst,
            i_RS      => trs,
            i_RT      => trt,
            i_RD      => trd,
            i_RD_DATA => torddata,
            o_RS => trsdata,
            o_RT => trtdata
        );

    
    P_CLK: process
    begin
        while true loop
            tcl <= '0';
            wait for 50 ns;
            tcl <= '1';
            wait for 50 ns;
        end loop;
    end process;

    
    regfiletest: process
    begin
     
        trst <= '1';
        wait for 50 ns;
        trst <= '0';

        --reset everything beofer testting



        --write to reg 10 and then reg 11 and then read from them to get values
        trd <= "01010";
        torddata <= X"AAAAAAAA";
        wait for 100 ns;
        trd <="00000";
        wait for 50 ns;
        trs <="01010";


        trd <= "01011";
        torddata <= X"BBBBBBBB";
        wait for 100 ns;
        trd <="00000";
        wait for 50 ns;
        trt <="01011";


      

       
        --need to disable the write to avoid errors during testign

        trd <="00000";
       -- trs <="01010";
       --trt <="01011";
         wait for 50 ns;
         trt <= "00000";
         --should be 0


        wait;
    end process;

end behavior;
