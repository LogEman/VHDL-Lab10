library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity clock_divider is
    port (
        clk          : in  std_logic;
        message_clk  : out std_logic
    );
end clock_divider;

architecture Behavioral of clock_divider is
    signal count : std_logic_vector(25 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            count <= count + 1;
        end if;
    end process;
    message_clk <= count(25); -- adjust this bit to change scroll speed
end Behavioral;
