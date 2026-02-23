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
------------------------------------------------------------------------1-

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux32to1 is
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
    );
    end mux32to1;
    architecture dataflow of mux32to1 is
        begin
            with s_S select 
            o_O <= s0 when "00000",
            s1 when "00001",
            s2 when "00010",
            s3 when "00011",
            s4 when "00100",
            s5 when "00101",
            s6 when "00110",
            s7 when "00111",
            s8 when "01000",
            s9 when "01001",
            s10 when "01010",
            s11 when "01011",
            s12 when "01100",
            s13 when "01101",
            s14 when "01110",
            s15 when "01111",
            s16 when "10000",
            s17 when "10001",
            s18 when "10010",
            s19 when "10011",
            s20 when "10100",
            s21 when "10101",
            s22 when "10110",
            s23 when "10111",
            s24 when "11000",
            s25 when "11001",
            s26 when "11010",
            s27 when "11011",
            s28 when "11100",
            s29 when "11101",
            s30 when "11110",
            s31 when "11111",
            "00000000000000000000000000000000" when others;
            end dataflow;
            