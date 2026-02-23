library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_dmem is
end tb_dmem;

architecture behavior of tb_dmem is

    component mem
        generic (
            DATA_WIDTH : natural := 32;
            ADDR_WIDTH : natural := 10
        );
        port (
            clk   : in std_logic;
            addr  : in std_logic_vector((ADDR_WIDTH-1) downto 0);
            data  : in std_logic_vector((DATA_WIDTH-1) downto 0);
            we    : in std_logic := '1';
            q     : out std_logic_vector((DATA_WIDTH-1) downto 0)
        );
    end component;

    signal tclk  : std_logic := '0';
    signal taddr : std_logic_vector(9 downto 0);
    signal tdata : std_logic_vector(31 downto 0);
    signal twe   : std_logic := '0';
    signal tq    : std_logic_vector(31 downto 0);

begin

    dmem: mem
        port map (
            clk  => tclk,
            addr => taddr,
            data => tdata,
            we   => twe,
            q    => tq
        );

    
    process
    begin
        while true loop
            tclk <= '0'; wait for 50 ns;
            tclk <= '1'; wait for 50 ns;
        end loop;
    end process;

    dmem_test: process
    begin
        -- Reading the intial 10 values with the use of a for lop
        -- Writing these to the addresses
        --tried working them out in 2 seperate loops but that didnt work. so made it into one loop
        for i in 0 to 9 loop
            twe <= '0';
            taddr <= std_logic_vector(to_unsigned(i, 10));
            wait for 100 ns;

            twe <= '1'; 
            taddr <= std_logic_vector(to_unsigned(i+ 16#100# , 10));
            tdata <= tq;  
             
            wait for 100 ns;
        end loop;

        
        
        twe <= '0';

        -- Reading it back from the
        for i in 0 to 9 loop
            taddr <= std_logic_vector(to_unsigned(i+ 16#100# , 10));
            wait for 100 ns;
        end loop;

        wait;
    end process;

end behavior;
