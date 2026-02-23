-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- tb_RiscExtender.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: Testbench for 12-bit to 32-bit RISC-V extender
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_riscextender is
end tb_riscextender;

architecture behavior of tb_riscextender is

    component riscextender
        port (
            imm : in  STD_LOGIC_VECTOR(11 downto 0); 
            extType : in  STD_LOGIC;                     
            Extended : out STD_LOGIC_VECTOR(31 downto 0)  
        );
    end component;

    signal tImm : STD_LOGIC_VECTOR(11 downto 0);
    signal tExtType : STD_LOGIC;
    signal tExtended : STD_LOGIC_VECTOR(31 downto 0);

begin

    DUT: riscextender
        port map (
            imm => tImm,
            extType => tExtType,
            Extended => tExtended
        );

    RiscExtend: process
    begin
        
        tImm <= "000000001010";  -- decimal 10
        tExtType <= '0';
        wait for 50 ns;

        
        tExtType <= '1';
        wait for 50 ns;

        
        tImm <= "111111111010"; -- -6 e4xtended
        tExtType <= '0';
        wait for 50 ns;

        
        tExtType <= '1';
        wait for 50 ns;

        

        wait;
    end process;

end behavior;
