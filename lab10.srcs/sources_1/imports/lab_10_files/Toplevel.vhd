library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity toplevel is
    port (
        clk           : in  std_logic;
        enable        : in  std_logic;
        load        : in  std_logic;
        clear       : in  std_logic;
        initial_value : in  std_logic_vector(3 downto 0);
        seg           : out std_logic_vector(6 downto 0);
        an            : out std_logic_vector(3 downto 0)
    );
end toplevel;

architecture Structural of toplevel is
    signal m_clk : std_logic;
    signal cnt_out : std_logic_vector(3 downto 0);
    signal s0, s1, s2, s3 : std_logic_vector(6 downto 0);

    component clock_divider
        port (clk : in std_logic; message_clk : out std_logic);
    end component;

    component counter
        port (
            clock, enable, clear_n, load_n : in std_logic;
            initial_value : in std_logic_vector(3 downto 0);
            counter_output : out std_logic_vector(3 downto 0)
        );
    end component;

    component display_driver1 is
    Port ( inputs : in  STD_LOGIC_VECTOR (3 downto 0);
           seg_out : out  STD_LOGIC_VECTOR (6 downto 0));
    end  component;
    component display_driver2 is
    Port ( inputs : in  STD_LOGIC_VECTOR (3 downto 0);
           seg_out : out  STD_LOGIC_VECTOR (6 downto 0));
    end  component;
    component display_driver3 is
    Port ( inputs : in  STD_LOGIC_VECTOR (3 downto 0);
           seg_out : out  STD_LOGIC_VECTOR (6 downto 0));
    end  component;
    component display_driver4 is
    Port ( inputs : in  STD_LOGIC_VECTOR (3 downto 0);
           seg_out : out  STD_LOGIC_VECTOR (6 downto 0));
    end  component;

    component LEDdisplay
        port (
            clk  : in std_logic;
            seg0, seg1, seg2, seg3 : in std_logic_vector(6 downto 0);
            seg  : out std_logic_vector(6 downto 0);
            an   : out std_logic_vector(3 downto 0)
        );
    end component;

begin
    U_DIV: clock_divider port map(clk => clk, message_clk => m_clk);
    U_CNT: counter port map(clock => m_clk, enable => enable, clear_n => clear, load_n => load, initial_value => initial_value, counter_output => cnt_out);
    DD1: display_driver1 port map (inputs=> cnt_out, seg_out=> s0);
    DD2: display_driver2 port map (inputs=> cnt_out, seg_out=> s1);
    DD3: display_driver3 port map (inputs=> cnt_out, seg_out=> s2);
    DD4: display_driver4 port map (inputs=> cnt_out, seg_out=> s3);
    U_LED: LEDdisplay port map(clk => clk, seg0 => s0, seg1 => s1, seg2 => s2, seg3 => s3, seg => seg, an => an);
end Structural;
