library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity status_register_pro is
    Generic (
        DATA_WIDTH : integer := 4  -- Valor por defecto de 4 bits, pero modificable
    );
    Port ( 
        clk_i     : in  STD_LOGIC;
        rst_i     : in  STD_LOGIC;                               
        en_i      : in  STD_LOGIC;                               
        flags_i   : in  STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0); -- Entrada dinámica
        flags_o   : out STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0)  -- Salida dinámica
    );
end status_register_pro;

architecture RTL of status_register_pro is
    signal reg_data : STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0) := (others => '0');
begin

    process(clk_i)
    begin
        if rising_edge(clk_i) then
            if rst_i = '1' then
                reg_data <= (others => '0');
            elsif en_i = '1' then
                reg_data <= flags_i;
            end if;
        end if;
    end process;

    flags_o <= reg_data;

end RTL;
