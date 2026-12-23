classdef A
    properties
        x
    end
    methods
        function go(a)
            x = [
                1, 2
                3, 4
            ];
            y = a + ...
                1;
            disp(...
                1);
            try
                go;
            catch
                stop;
            end
        end
    end
end
