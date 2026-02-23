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

entity tb_datapath is end tb_datapath;


architecture behavior of tb_datapath is

    component datapath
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
end component;
    signal tclk : std_logic;
    signal trst : std_logic;
    signal talu : std_logic;
    signal tnaddsub : std_logic;
    signal trs: std_logic_vector(4 downto 0);
    signal trt: std_logic_vector(4 downto 0);
    signal trd: std_logic_vector(4 downto 0);
    signal timm: std_logic_vector(31 downto 0);
    signal tres: std_logic_vector(31 downto 0);


 

begin

    DUT: datapath
        port map (
            i_CLK      => tclk,
            i_RST      => trst,

            ALUsrc   => talu,
            nAddSub => tnaddsub,

            i_RS       => trs,
            i_RT       => trt,
            i_RD       => trd,

            imm      => timm,
            Result   => tres
        );

   
    clock: process
    begin
        while true loop
            tclk <= '0';
            wait for 50 ns;
            tclk <= '1';
            wait for 50 ns;
        end loop;
    end process;

        testingDatapatj: process
    begin
        trst <= '1';
        wait for 100 ns;
        trst <= '0';

        -- addi x1, zero, 1
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "00001"; timm <= X"00000001"; wait for 100 ns;

        -- addi x2, zero, 2
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "00010"; timm <= X"00000002"; wait for 100 ns;

        -- addi x3, zero, 3
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "00011"; timm <= X"00000003"; wait for 100 ns;

        -- addi x4, zero, 4
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "00100"; timm <= X"00000004"; wait for 100 ns;

        -- addi x5, zero, 5
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "00101"; timm <= X"00000005"; wait for 100 ns;

        -- addi x6, zero, 6
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "00110"; timm <= X"00000006"; wait for 100 ns;

        -- addi x7, zero, 7
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "00111"; timm <= X"00000007"; wait for 100 ns;

        -- addi x8, zero, 8
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "01000"; timm <= X"00000008"; wait for 100 ns;

        -- addi x9, zero, 9
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "01001"; timm <= X"00000009"; wait for 100 ns;

        -- addi x10, zero, 10
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "01010"; timm <= X"0000000A"; wait for 100 ns;

        -- add x11, x1, x2
        talu <= '0'; tnaddsub <= '0'; trs <= "00001"; trt <= "00010"; trd <= "01011"; wait for 100 ns;

        -- sub x12, x11, x3
        talu <= '0'; tnaddsub <= '1'; trs <= "01011"; trt <= "00011"; trd <= "01100"; wait for 100 ns;

        -- add x13, x12, x4
        talu <= '0'; tnaddsub <= '0'; trs <= "01100"; trt <= "00100"; trd <= "01101"; wait for 100 ns;

        -- sub x14, x13, x5
        talu <= '0'; tnaddsub <= '1'; trs <= "01101"; trt <= "00101"; trd <= "01110"; wait for 100 ns;

        -- add x15, x14, x6
        talu <= '0'; tnaddsub <= '0'; trs <= "01110"; trt <= "00110"; trd <= "01111"; wait for 100 ns;

        -- sub x16, x15, x7
        talu <= '0'; tnaddsub <= '1'; trs <= "01111"; trt <= "00111"; trd <= "10000"; wait for 100 ns;

        -- add x17, x16, x8
        talu <= '0'; tnaddsub <= '0'; trs <= "10000"; trt <= "01000"; trd <= "10001"; wait for 100 ns;

        -- sub x18, x17, x9
        talu <= '0'; tnaddsub <= '1'; trs <= "10001"; trt <= "01001"; trd <= "10010"; wait for 100 ns;

        -- add x19, x18, x10
        talu <= '0'; tnaddsub <= '0'; trs <= "10010"; trt <= "01010"; trd <= "10011"; wait for 100 ns;

        -- addi x20, zero, -35
        talu <= '1'; tnaddsub <= '0'; trs <= "00000"; trd <= "10100"; timm <= X"FFFFFFDD"; wait for 100 ns;

        -- add x21, x19, x20
        talu <= '0'; tnaddsub <= '0'; trs <= "10011"; trt <= "10100"; trd <= "10101"; wait for 100 ns;

        wait;
    end process;

        
   
    

end behavior;

