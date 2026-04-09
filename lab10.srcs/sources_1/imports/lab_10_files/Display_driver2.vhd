library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

---- Uncomment the following library declaration if instantiating
---- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity display_driver2 is
    Port ( inputs : in  STD_LOGIC_VECTOR (3 downto 0);
           seg_out : out  STD_LOGIC_VECTOR (6 downto 0));
end display_driver2;

architecture Behavioral of display_driver2 is

begin

with inputs select
seg_out <=
"1110001" when x"0" ,
"0000001" when x"1" ,
"1110001" when x"2" ,
"1111111" when x"3" ,
"1111111" when x"4" ,
"1111111" when x"5" ,
"1110001" when x"6" ,
"0000001" when x"7" ,
"1110001" when x"8" ,
"1111111" when x"9" ,
"1111111" when x"A" ,
"1111111" when x"B" ,
"1110001" when x"C" ,
"0000001" when x"D" ,
"1110001" when x"E" ,
"1111111" when others;

end Behavioral;
