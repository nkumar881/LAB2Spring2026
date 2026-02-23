-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- Nbit register.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the for the structural  mux
-- implementation
--
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity tbmux32to1 is
generic (gCLK_HPER	: time := 50 ns);
end tbmux32to1;

architecture mixed of tbmux32to1 is

constant cCLK_PER : time := gCLK_HPER*2;

component mux32to1 is
port(
    s_S: in std_logic_vector(4 downto 0);
        s0: in std_logic_vector(31 downto 0);
        s1: in std_logic_vector(31 downto 0);
        s2: in std_logic_vector(31 downto 0);
        s3: in std_logic_vector(31 downto 0);
        s4: in std_logic_vector(31 downto 0);
        s5: in std_logic_vector(31 downto 0);
        s6: in std_logic_vector(31 downto 0);
        s7: in std_logic_vector(31 downto 0);
        s8: in std_logic_vector(31 downto 0);
        s9: in std_logic_vector(31 downto 0);
        s10: in std_logic_vector(31 downto 0);
        s11: in std_logic_vector(31 downto 0);
        s12: in std_logic_vector(31 downto 0);
        s13: in std_logic_vector(31 downto 0);
        s14: in std_logic_vector(31 downto 0);
        s15: in std_logic_vector(31 downto 0);
        s16: in std_logic_vector(31 downto 0);
        s17: in std_logic_vector(31 downto 0);
        s18: in std_logic_vector(31 downto 0);
        s19: in std_logic_vector(31 downto 0);
        s20: in std_logic_vector(31 downto 0);
        s21: in std_logic_vector(31 downto 0);
        s22: in std_logic_vector(31 downto 0);
        s23: in std_logic_vector(31 downto 0);
        s24: in std_logic_vector(31 downto 0);
        s25: in std_logic_vector(31 downto 0);
        s26: in std_logic_vector(31 downto 0);
        s27: in std_logic_vector(31 downto 0);
        s28: in std_logic_vector(31 downto 0);
        s29: in std_logic_vector(31 downto 0);
        s30: in std_logic_vector(31 downto 0);
        s31: in std_logic_vector(31 downto 0);
        o_O: out std_logic_vector(31 downto 0)
); end component;



signal tin	: std_logic_vector(4 downto 0);
signal t0	:std_logic_vector(31 downto 0);
signal t1	:std_logic_vector(31 downto 0);
signal t2	:std_logic_vector(31 downto 0);
signal t3	:std_logic_vector(31 downto 0);
signal t4	:std_logic_vector(31 downto 0);
signal t5	:std_logic_vector(31 downto 0);
signal t6	:std_logic_vector(31 downto 0);
signal t7	:std_logic_vector(31 downto 0);
signal t8	:std_logic_vector(31 downto 0);
signal t9	:std_logic_vector(31 downto 0);
signal t10	:std_logic_vector(31 downto 0);
signal t11	:std_logic_vector(31 downto 0);
signal t12	:std_logic_vector(31 downto 0);
signal t13	:std_logic_vector(31 downto 0);
signal t14	:std_logic_vector(31 downto 0);
signal t15	:std_logic_vector(31 downto 0);
signal t16	:std_logic_vector(31 downto 0);
signal t17	:std_logic_vector(31 downto 0);
signal t18	:std_logic_vector(31 downto 0);
signal t19	:std_logic_vector(31 downto 0);
signal t20	:std_logic_vector(31 downto 0);
signal t21	:std_logic_vector(31 downto 0);
signal t22	:std_logic_vector(31 downto 0);
signal t23	:std_logic_vector(31 downto 0);
signal t24	:std_logic_vector(31 downto 0);
signal t25	:std_logic_vector(31 downto 0);
signal t26	:std_logic_vector(31 downto 0);
signal t27	:std_logic_vector(31 downto 0);
signal t28	:std_logic_vector(31 downto 0);
signal t29	:std_logic_vector(31 downto 0);
signal t30	:std_logic_vector(31 downto 0);
signal t31	:std_logic_vector(31 downto 0);
signal t_out	: std_logic_vector(31 downto 0);
signal clk : std_logic := '0';

begin
DUT : mux32to1
port map(
s_S => tin,
o_O => t_out,
s0 => t0,
s1 => t1,
s2 => t2,
s3 => t3,
s4 => t4,
s5 => t5,
s6 => t6,
s7 => t7,
s8 => t8,
s9 => t9,
s10 => t10,
s11 => t11,
s12 => t12,
s13 => t13,
s14 => t14,
s15 => t15,
s16 => t16,
s17 => t17,
s18 => t18,
s19 => t19,
s20 => t20,
s21 => t21,
s22 => t22,
s23 => t23,
s24 => t24,
s25 => t25,
s26 => t26,
s27 => t27,
s28 => t28,
s29 => t29,
s30 => t30,
s31 => t31);

clocking: process
begin

clk <= '0';
wait for gCLK_HPER;
clk <= '1';
wait for gCLK_HPER;
end process;

muxtest : process
begin

 
    t0 <=X"00001111";
    t10 <=X"00002222";
    t20 <=X"00004444";
    t31 <=X"00008888";

       tin <="00000";
       wait for cCLK_PER;
       tin <="01010";
       wait for cCLK_PER;
       tin <="10100";
       wait for cCLK_PER;
       tin <="11111";
       wait for cCLK_PER;


wait;
end process;
end mixed;
