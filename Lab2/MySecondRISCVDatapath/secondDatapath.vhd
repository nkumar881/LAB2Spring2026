library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity riscv_datapath is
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
end riscv_datapath;

architecture structural of riscv_datapath is


    component mux2t1_N is
  generic(N : integer := 16); -- Generic of type integer for input/output data width. Default value is 32.
  port(i_S          : in std_logic;
       i_D0         : in std_logic_vector(N-1 downto 0);
       i_D1         : in std_logic_vector(N-1 downto 0);
       o_O          : out std_logic_vector(N-1 downto 0));

end component;

component regFile is
    port(
        i_CLK      : in  STD_LOGIC;                    
        i_RST      : in  STD_LOGIC;                     
        i_RS       : in  STD_LOGIC_VECTOR(4 downto 0);  
        i_RT       : in  STD_LOGIC_VECTOR(4 downto 0);  
        i_RD       : in  STD_LOGIC_VECTOR(4 downto 0);  
        i_RD_Data  : in  STD_LOGIC_VECTOR(31 downto 0); 
        o_RS : out STD_LOGIC_VECTOR(31 downto 0); 
        o_RT  : out STD_LOGIC_VECTOR(31 downto 0) 
    );
end component;

component ALU is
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

    
    component mem is

	generic 
	(
		DATA_WIDTH : natural := 32;
		ADDR_WIDTH : natural := 10
	);

	port 
	(
		clk		: in std_logic;
		addr	        : in std_logic_vector((ADDR_WIDTH-1) downto 0);
		data	        : in std_logic_vector((DATA_WIDTH-1) downto 0);
		we		: in std_logic := '1';
		q		: out std_logic_vector((DATA_WIDTH -1) downto 0)
	);

end component;


    component riscextender is
    port (
        imm : in  STD_LOGIC_VECTOR(11 downto 0); 
        extType : in  STD_LOGIC;                     
        Extended : out STD_LOGIC_VECTOR(31 downto 0)  
    );
end component;

    

    

    

    signal sImm      : std_logic_vector(31 downto 0);
    signal sAluOut   : std_logic_vector(31 downto 0);
    signal sMemOut   : std_logic_vector(31 downto 0);
    signal sMuxOut   : std_logic_vector(31 downto 0);
    signal sRs       : std_logic_vector(31 downto 0);
    signal sRt       : std_logic_vector(31 downto 0);
    signal sCarry    : std_logic;

begin

    
    muxforchose: mux2t1_N
        generic map (N => 32)
        port map (
            i_S  => memToReg,
            i_D0 => sAluOut,
            i_D1 => sMemOut,
            o_O  => sMuxOut
        );
        
    storing: regFile
        port map (
            i_CLK     => clk,
            i_RST     => rst,
            i_RS      => rsAddr,
            i_RT      => rtAddr,
            i_RD      => rdAddr,
            i_RD_DATA => sMuxOut,
            o_RS      => sRs,
            o_RT      => sRt
        );

        extension: riscextender
        port map (
            imm      => imm12,
            extType  => extType,
            extended => sImm
        );

    aluComp: ALU
        port map (
            iA        => sRs,
            iB        => sRt,
            imm       => sImm,
            nAdd_Sub  => nAddSub,
            ALU_src   => aluSrc,
            o_O       => sAluOut,
            carryFinal=> sCarry
        );

    memory: mem
        generic map (
            DATA_WIDTH => 32,
            ADDR_WIDTH => 10
        )
        port map (
            clk  => clk,
            addr => sAluOut(11 downto 2),
            data => sRt,
            we   => memWrite,
            q    => sMemOut
        );

    

    result <= sAluOut;

end structural;
