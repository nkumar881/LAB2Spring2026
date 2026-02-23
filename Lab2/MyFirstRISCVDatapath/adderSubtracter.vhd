-------------------------------------------------------------------------
-- Nikhil Kumar
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- onescomplement
-------------------------------------------------------------------------
-- DESCRIPTION: ones complement
-- 
--
--9/12/25



-------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.all;

entity adderSubtracter is
    generic(N: integer :=32);
    port(
        i_X : in std_logic_vector(N-1 downto 0);
        i_Y : in std_logic_vector(N-1 downto 0);
        i_C : in std_logic;
        o_S : out std_logic_vector(N-1 downto 0);
        carryFinal : out std_logic
    ); end adderSubtracter;

    architecture structural of adderSubtracter is
        component onesComplement is
            generic(N: integer :=32);
            port(
                 i_A : in std_logic_vector(N-1 downto 0);
                 o_O : out std_logic_vector(N-1 downto 0)
            );
            end component;

            component mux2t1_N is
                generic(N: integer :=32);
            port(
                 i_S          : in std_logic;
                i_D0         : in std_logic_vector(N-1 downto 0);
                i_D1         : in std_logic_vector(N-1 downto 0);
                 o_O          : out std_logic_vector(N-1 downto 0));
            end component;

            component fullAdder_N is
                generic(N: integer :=32);
                port(
                     i_X : in std_logic_vector(N-1 downto 0);
                    i_Y : in std_logic_vector(N-1 downto 0);
                     i_C : in std_logic;
                     o_S : out std_logic_vector(N-1 downto 0);
                    carryFinal : out std_logic
                );
                end component;

                signal notY, muxOut : std_logic_vector(N-1 downto 0);

            begin
                Bcomp: onesComplement
                port map(
                    i_A => i_Y,
                    o_O => notY
                );

                Bmux: mux2t1_N
                port map(
                    i_S => i_C,
                    i_D0 => i_Y,
                    i_D1 => notY,
                    o_O =>muxOut
                );

                finalAddSub: fullAdder_N
                port map(
                    i_X => i_X,
                    i_Y => muxOut,
                    i_C =>i_C,
                    o_S =>o_S, 
                    carryFinal=> carryFinal
                );
                end structural;
        