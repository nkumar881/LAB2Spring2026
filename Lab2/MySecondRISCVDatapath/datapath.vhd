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

entity datapath is
    port (
        i_CLK: in  STD_LOGIC;
        i_RST: in  STD_LOGIC;
        
        i_RS: in  STD_LOGIC_VECTOR(4 downto 0);
        i_RT: in  STD_LOGIC_VECTOR(4 downto 0);
        i_RD : in  STD_LOGIC_VECTOR(4 downto 0);


        ALUsrc: in  STD_LOGIC;
        nAddSub : in  STD_LOGIC;


        imm: in  STD_LOGIC_VECTOR(31 downto 0);
        Result : out STD_LOGIC_VECTOR(31 downto 0)
    );
end datapath;

architecture structural of datapath is

    component regFile
        port(
        i_CLK: in  std_logic;                   
        i_RST: in  std_logic;                   
        i_RS: in  std_logic_vector(4 downto 0);  
        i_RT: in  std_logic_vector(4 downto 0);  
        i_RD: in  std_logic_vector(4 downto 0); 
        i_RD_Data: in  std_logic_vector(31 downto 0); 
        o_RS: out std_logic_vector(31 downto 0); 
        o_RT: out std_logic_vector(31 downto 0)  
    );
end component;

    component ALU
        generic(N: integer:= 32);
    port(
        iA: in std_logic_vector(N-1 downto 0);
        iB: in std_logic_vector(N-1 downto 0);
        imm: in std_logic_vector(N-1 downto 0);
        nAdd_Sub: in std_logic;
        ALU_src: in std_logic;
        o_O: out std_logic_vector(N-1 downto 0);
        carryFinal: out std_logic
        
    );
    end component;

    signal oALU   : std_logic_vector(31 downto 0);
    signal carryFinal: std_logic;


    signal rtData   : std_logic_vector(31 downto 0);
    signal rsData  : std_logic_vector(31 downto 0);

begin


    reguster: regFile
        port map (
            i_CLK     => i_CLK,
            i_RST     => i_RST,
            i_RS      => i_RS,
            i_RT      => i_RT,
            i_RD      => i_RD,
            i_RD_Data => oALU,
            o_RS => rsData,
            o_RT => rtData
        );

 
    ALUops: ALU
        port map (
            iA        => rsData,
            iB        => rtData,
            imm      => imm,
            ALU_src   => ALUsrc,
            nAdd_Sub => nAddSub,
            o_O        => oALU,
            carryFinal => carryFinal
        );

  
    Result <= oALU;--the result is to be put in the file

end structural;

