library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_riscv_datapath is
end tb_riscv_datapath;

architecture behavior of tb_riscv_datapath is

    component riscv_datapath is
        port (
            clk        : in  std_logic;
            rst        : in  std_logic;
            aluSrc     : in  std_logic;
            nAddSub    : in  std_logic;
            extType    : in  std_logic;
            memToReg   : in  std_logic;
            memWrite   : in  std_logic;
            rsAddr     : in  std_logic_vector(4 downto 0);
            rtAddr     : in  std_logic_vector(4 downto 0);
            rdAddr     : in  std_logic_vector(4 downto 0);
            imm12      : in  std_logic_vector(11 downto 0);
            result     : out std_logic_vector(31 downto 0)
        );
    end component;

    signal clk      : std_logic := '0';
    signal rst      : std_logic := '1';
    signal aluSrc   : std_logic := '0';
    signal nAddSub  : std_logic := '0';
    signal extType  : std_logic := '0';
    signal memToReg : std_logic := '0';
    signal memWrite : std_logic := '0';
    signal rsAddr   : std_logic_vector(4 downto 0) := (others => '0');
    signal rtAddr   : std_logic_vector(4 downto 0) := (others => '0');
    signal rdAddr   : std_logic_vector(4 downto 0) := (others => '0');
    signal imm12    : std_logic_vector(11 downto 0) := (others => '0');
    signal tresult   : std_logic_vector(31 downto 0);

begin

    DUT: riscv_datapath
        port map (
            clk      => clk,
            rst      => rst,
            aluSrc   => aluSrc,
            nAddSub  => nAddSub,
            extType  => extType,
            memToReg => memToReg,
            memWrite => memWrite,
            rsAddr   => rsAddr,
            rtAddr   => rtAddr,
            rdAddr   => rdAddr,
            imm12    => imm12,
            result   => tresult
        );

  
    clk_proc : process
    begin
        while true loop
            clk <= '0'; wait for 25 ns;
            clk <= '1'; wait for 25 ns;
        end loop;
    end process;

    procstart: process
    begin
      
        rst <= '1'; wait for 100 ns;
        rst <= '0'; wait for 100 ns;

        --to_unsigned converts into  a specified but number based on the value and the size needed

        -- addi x25, zero, 0
        aluSrc <= '1'; nAddSub <= '0'; extType <= '1';
        memToReg <= '0'; memWrite <= '0';
        rsAddr <= "00000"; rtAddr <= "00000"; rdAddr <= "11001";
        imm12 <= std_logic_vector(to_unsigned(0,12));
        wait for 100 ns;

        --addi x26, zero, 256
        rdAddr <= "11010";
        imm12 <= std_logic_vector(to_unsigned(256,12));
        wait for 100 ns;

        -- lw x1, 0(x25)
        aluSrc <= '1'; memToReg <= '1'; memWrite <= '0';
        rsAddr <= "11001"; rdAddr <= "00001";
        imm12 <= std_logic_vector(to_unsigned(0,12));
        wait for 100 ns;

        -- lw x2, 4(x25)
        rdAddr <= "00010";
        imm12 <= std_logic_vector(to_unsigned(4,12));
        wait for 100 ns;

        -- add x1, x1, x2
        aluSrc <= '0'; memToReg <= '0'; memWrite <= '0';
        rsAddr <= "00001"; rtAddr <= "00010"; rdAddr <= "00001";
        wait for 100 ns;

        -- sw x1, 0(x26)
        aluSrc <= '1'; memWrite <= '1';
        rsAddr <= "11010"; rtAddr <= "00001";
        imm12 <= std_logic_vector(to_unsigned(0,12));
        wait for 100 ns;

        -- lw x2, 8(x25)
        memWrite <= '0'; memToReg <= '1';
        rsAddr <= "11001"; rdAddr <= "00010";
        imm12 <= std_logic_vector(to_unsigned(8,12));
        wait for 100 ns;

        --add x1, x1, x2
        aluSrc <= '0'; memToReg <= '0';
        rsAddr <= "00001"; rtAddr <= "00010"; rdAddr <= "00001";
        wait for 100 ns;

        -- sw x1, 4(x26)
        aluSrc <= '1'; memWrite <= '1';
        rsAddr <= "11010"; rtAddr <= "00001";
        imm12 <= std_logic_vector(to_unsigned(4,12));
        wait for 100 ns;

        -- lw x2, 12(x25)
        memWrite <= '0'; memToReg <= '1';
        rsAddr <= "11001"; rdAddr <= "00010";
        imm12 <= std_logic_vector(to_unsigned(12,12));
        wait for 100 ns;

        -- add x1, x1, x2
        aluSrc <= '0'; memToReg <= '0';
        rsAddr <= "00001"; rtAddr <= "00010"; rdAddr <= "00001";
        wait for 100 ns;

        -- sw x1, 8(x26)
        aluSrc <= '1'; memWrite <= '1';
        rsAddr <= "11010"; rtAddr <= "00001";
        imm12 <= std_logic_vector(to_unsigned(8,12));
        wait for 100 ns;

        -- lw x2, 16(x25)
        memWrite <= '0'; memToReg <= '1';
        rsAddr <= "11001"; rdAddr <= "00010";
        imm12 <= std_logic_vector(to_unsigned(16,12));
        wait for 100 ns;

        -- add x1, x1, x2
        aluSrc <= '0'; memToReg <= '0';
        rsAddr <= "00001"; rtAddr <= "00010"; rdAddr <= "00001";
        wait for 100 ns;

        -- sw x1, 12(x26)
        aluSrc <= '1'; memWrite <= '1';
        rsAddr <= "11010"; rtAddr <= "00001";
        imm12 <= std_logic_vector(to_unsigned(12,12));
        wait for 100 ns;

        -- lw x2, 20(x25)
        memWrite <= '0'; memToReg <= '1';
        rsAddr <= "11001"; rdAddr <= "00010";
        imm12 <= std_logic_vector(to_unsigned(20,12));
        wait for 100 ns;

        -- add x1, x1, x2
        aluSrc <= '0'; memToReg <= '0';
        rsAddr <= "00001"; rtAddr <= "00010"; rdAddr <= "00001";
        wait for 100 ns;

        -- sw x1, 16(x26)
        aluSrc <= '1'; memWrite <= '1';
        rsAddr <= "11010"; rtAddr <= "00001";
        imm12 <= std_logic_vector(to_unsigned(16,12));
        wait for 100 ns;

        -- lw x2, 24(x25)
        memWrite <= '0'; memToReg <= '1';
        rsAddr <= "11001"; rdAddr <= "00010";
        imm12 <= std_logic_vector(to_unsigned(24,12));
        wait for 100 ns;

        -- add x1, x1, x2
        aluSrc <= '0'; memToReg <= '0';
        rsAddr <= "00001"; rtAddr <= "00010"; rdAddr <= "00001";
        wait for 100 ns;

        -- addi x27, zero, 512
        aluSrc <= '1'; memToReg <= '0'; memWrite <= '0';
        rsAddr <= "00000"; rtAddr <= "00000"; rdAddr <= "11011";
        imm12 <= std_logic_vector(to_unsigned(512,12));
        wait for 100 ns;

        -- sw x1, -4(x27)
        aluSrc <= '1'; memWrite <= '1';
        rsAddr <= "11011"; rtAddr <= "00001"; rdAddr <= "00000";
        imm12 <= std_logic_vector(to_signed(-4,12));
        wait for 100 ns;



        -- sw x27, 4(x25)
        aluSrc <= '1'; memWrite <= '1';
        rsAddr <= "11001"; rtAddr <= "11011";
        imm12 <= std_logic_vector(to_unsigned(4,12));
        wait for 100 ns;
        wait;
    end process;

end behavior;