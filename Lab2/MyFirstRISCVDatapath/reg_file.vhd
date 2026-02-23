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
use IEEE.numeric_std.all;

entity regFile is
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
end regFile;

architecture structural of regFile is

    component NbitRegister
        generic (N : integer := 32);
        port (
            i_CLK : in  STD_LOGIC;
            i_RST : in  STD_LOGIC;
            i_WE  : in  STD_LOGIC;
            i_D   : in  STD_LOGIC_VECTOR(N-1 downto 0);
            o_Q   : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;

    component decoder5to32
        port(
            i_s: in std_logic_vector(4 downto 0);
            o_O: out std_logic_vector(31 downto 0)
        );
    end component;

    component mux32to1
        port(
            s_S : in  std_logic_vector(4 downto 0);
            s0  : in  std_logic_vector(31 downto 0);
            s1  : in  std_logic_vector(31 downto 0);
            s2  : in  std_logic_vector(31 downto 0);
            s3  : in  std_logic_vector(31 downto 0);
            s4  : in  std_logic_vector(31 downto 0);
            s5  : in  std_logic_vector(31 downto 0);
            s6  : in  std_logic_vector(31 downto 0);
            s7  : in  std_logic_vector(31 downto 0);
            s8  : in  std_logic_vector(31 downto 0);
            s9  : in  std_logic_vector(31 downto 0);
            s10 : in  std_logic_vector(31 downto 0);
            s11 : in  std_logic_vector(31 downto 0);
            s12 : in  std_logic_vector(31 downto 0);
            s13 : in  std_logic_vector(31 downto 0);
            s14 : in  std_logic_vector(31 downto 0);
            s15 : in  std_logic_vector(31 downto 0);
            s16 : in  std_logic_vector(31 downto 0);
            s17 : in  std_logic_vector(31 downto 0);
            s18 : in  std_logic_vector(31 downto 0);
            s19 : in  std_logic_vector(31 downto 0);
            s20 : in  std_logic_vector(31 downto 0);
            s21 : in  std_logic_vector(31 downto 0);
            s22 : in  std_logic_vector(31 downto 0);
            s23 : in  std_logic_vector(31 downto 0);
            s24 : in  std_logic_vector(31 downto 0);
            s25 : in  std_logic_vector(31 downto 0);
            s26 : in  std_logic_vector(31 downto 0);
            s27 : in  std_logic_vector(31 downto 0);
            s28 : in  std_logic_vector(31 downto 0);
            s29 : in  std_logic_vector(31 downto 0);
            s30 : in  std_logic_vector(31 downto 0);
            s31 : in  std_logic_vector(31 downto 0);
            o_O : out std_logic_vector(31 downto 0)
        );
    end component;

    signal s_WE    : std_logic_vector(31 downto 0);     --cant write to 0 register
    signal s_regs1  : std_logic_vector(31 downto 0);
    signal s_regs2  : std_logic_vector(31 downto 0);
    signal s_regs3  : std_logic_vector(31 downto 0);
    signal s_regs4  : std_logic_vector(31 downto 0);
    signal s_regs5  : std_logic_vector(31 downto 0);
    signal s_regs6  : std_logic_vector(31 downto 0);
    signal s_regs7  : std_logic_vector(31 downto 0);
    signal s_regs8  : std_logic_vector(31 downto 0);
    signal s_regs9  : std_logic_vector(31 downto 0);
    signal s_regs10 : std_logic_vector(31 downto 0);
    signal s_regs11 : std_logic_vector(31 downto 0);
    signal s_regs12 : std_logic_vector(31 downto 0);
    signal s_regs13 : std_logic_vector(31 downto 0);
    signal s_regs14 : std_logic_vector(31 downto 0);
    signal s_regs15 : std_logic_vector(31 downto 0);
    signal s_regs16 : std_logic_vector(31 downto 0);
    signal s_regs17 : std_logic_vector(31 downto 0);
    signal s_regs18 : std_logic_vector(31 downto 0);
    signal s_regs19 : std_logic_vector(31 downto 0);
    signal s_regs20 : std_logic_vector(31 downto 0);
    signal s_regs21 : std_logic_vector(31 downto 0);
    signal s_regs22 : std_logic_vector(31 downto 0);
    signal s_regs23 : std_logic_vector(31 downto 0);
    signal s_regs24 : std_logic_vector(31 downto 0);
    signal s_regs25 : std_logic_vector(31 downto 0);
    signal s_regs26 : std_logic_vector(31 downto 0);
    signal s_regs27 : std_logic_vector(31 downto 0);
    signal s_regs28 : std_logic_vector(31 downto 0);
    signal s_regs29 : std_logic_vector(31 downto 0);
    signal s_regs30 : std_logic_vector(31 downto 0);
    signal s_regs31 : std_logic_vector(31 downto 0);

    constant ZERO_32 : std_logic_vector(31 downto 0) := (others => '0');

begin

    DEC_WRITE: decoder5to32
        port map(
            i_s => i_RD,
            o_O => s_WE
        );

  
    REG1: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(1),
            i_D   => i_RD_Data,
            o_Q   => s_regs1
        );

    REG2: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(2),
            i_D   => i_RD_Data,
            o_Q   => s_regs2
        );

    REG3: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(3),
            i_D   => i_RD_Data,
            o_Q   => s_regs3
        );


        REG4: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(4),
            i_D   => i_RD_Data,
            o_Q   => s_regs4
        );

        REG5: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(5),
            i_D   => i_RD_Data,
            o_Q   => s_regs5
        );
        REG6: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(6),
            i_D   => i_RD_Data,
            o_Q   => s_regs6
        );
        REG7: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(7),
            i_D   => i_RD_Data,
            o_Q   => s_regs7
        );
        REG8: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(8),
            i_D   => i_RD_Data,
            o_Q   => s_regs8
        );
        REG9: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(9),
            i_D   => i_RD_Data,
            o_Q   => s_regs9
        );
        REG10: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(10),
            i_D   => i_RD_Data,
            o_Q   => s_regs10
        );
        REG11: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(11),
            i_D   => i_RD_Data,
            o_Q   => s_regs11
        );
        REG12: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(12),
            i_D   => i_RD_Data,
            o_Q   => s_regs12
        );
        REG13: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(13),
            i_D   => i_RD_Data,
            o_Q   => s_regs13
        );
        REG14: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(14),
            i_D   => i_RD_Data,
            o_Q   => s_regs14
        );
        REG15: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(15),
            i_D   => i_RD_Data,
            o_Q   => s_regs15
        );
        REG16: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(16),
            i_D   => i_RD_Data,
            o_Q   => s_regs16
        );
        REG17: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(17),
            i_D   => i_RD_Data,
            o_Q   => s_regs17
        );
        REG18: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(18),
            i_D   => i_RD_Data,
            o_Q   => s_regs18
        );
        REG19: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(19),
            i_D   => i_RD_Data,
            o_Q   => s_regs19
        );
        REG20: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(20),
            i_D   => i_RD_Data,
            o_Q   => s_regs20
        );
        REG21: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(21),
            i_D   => i_RD_Data,
            o_Q   => s_regs21
        );
        REG22: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(22),
            i_D   => i_RD_Data,
            o_Q   => s_regs22
        );

        REG23: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(23),
            i_D   => i_RD_Data,
            o_Q   => s_regs23
        );

        REG24: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(24),
            i_D   => i_RD_Data,
            o_Q   => s_regs24
        );

        REG25: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(25),
            i_D   => i_RD_Data,
            o_Q   => s_regs25
        );

        REG26: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(26),
            i_D   => i_RD_Data,
            o_Q   => s_regs26
        );

        REG27: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(27),
            i_D   => i_RD_Data,
            o_Q   => s_regs27
        );

        REG28: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(28),
            i_D   => i_RD_Data,
            o_Q   => s_regs28
        );

        REG29: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(29),
            i_D   => i_RD_Data,
            o_Q   => s_regs29
        );

        REG30: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(30),
            i_D   => i_RD_Data,
            o_Q   => s_regs30
        );



    REG31: NbitRegister
        port map(
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => s_WE(31),
            i_D   => i_RD_Data,
            o_Q   => s_regs31
        );

    ---------------------------------------------------------------------
    -- Read multiplexers
    ---------------------------------------------------------------------
    MUX_RS: mux32to1
        port map(
            s_S => i_RS,
            s0  => ZERO_32,
            s1  => s_regs1, 
             s2  => s_regs2,  
             s3  => s_regs3,
            s4  => s_regs4, 
             s5  => s_regs5, 
              s6  => s_regs6, 
               s7  => s_regs7,
            s8  => s_regs8, 
             s9  => s_regs9, 
              s10 => s_regs10,
               s11 => s_regs11,

            s12 => s_regs12, 
            s13 => s_regs13, 
            s14 => s_regs14, 
            s15 => s_regs15,
            s16 => s_regs16,
             s17 => s_regs17,
              s18 => s_regs18, 
              s19 => s_regs19,
            s20 => s_regs20,
             s21 => s_regs21, 
             s22 => s_regs22, 
             s23 => s_regs23,
            s24 => s_regs24,
             s25 => s_regs25, 
             s26 => s_regs26, 
             s27 => s_regs27,
            s28 => s_regs28,
             s29 => s_regs29, 
             s30 => s_regs30, 
             s31 => s_regs31,
            o_O => o_RS
        );

    MUX_RT: mux32to1
        port map(
            s_S => i_RT,
            s0  => ZERO_32,  s1  => s_regs1,  s2  => s_regs2,  s3  => s_regs3,
            s4  => s_regs4,  s5 => s_regs5,   s6  => s_regs6,  s7  => s_regs7,
            s8  => s_regs8,  s9 => s_regs9,   s10 => s_regs10, s11 => s_regs11,
            s12 => s_regs12, s13 => s_regs13, s14 => s_regs14, s15 => s_regs15,
            s16 => s_regs16, s17 => s_regs17, s18 => s_regs18, s19 => s_regs19,
            s20 => s_regs20, s21 => s_regs21, s22 => s_regs22, s23 => s_regs23,
            s24 => s_regs24, s25 => s_regs25, s26 => s_regs26, s27 => s_regs27,
            s28 => s_regs28, s29 => s_regs29, s30 => s_regs30, s31 => s_regs31,
            o_O => o_RT
        );

end structural;