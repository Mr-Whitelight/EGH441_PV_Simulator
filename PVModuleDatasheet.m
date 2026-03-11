classdef PVModuleDatasheet < handle
    %PVModuleDatasheet Photovoltaic module datasheet parameters wrapper class
    %   Photovoltaic module datasheet parameters provided by the
    %   manufacturer in STC
    
    properties
            Impp;   %Current at maximum power point in STC
            Vmpp;   %Voltage at maximum power point in STC
            Isc;    %Short circuit current in STC
            Voc;    %Open circuit voltage  in STC
            ns;     %Number of photovoltaic cells in series
            ki;     %Temperature coefficient of the short-circuit current
            kv;     %Temperature coefficient of the open-circuit voltage
    end
    
    methods
        %Class constructor
        function pvDatasheet = PVModuleDatasheet(Impp, Vmpp, Isc, Voc, ns, ki, kv)
            if nargin > 0   %Support calling with 0 arguments
                pvDatasheet.Impp = Impp;
                pvDatasheet.Vmpp = Vmpp;
                pvDatasheet.Isc = Isc;
                pvDatasheet.Voc = Voc;
                pvDatasheet.ns = ns;
                pvDatasheet.ki = ki;
                pvDatasheet.kv = kv;
            else            %Default datasheet
                pvDatasheet.Impp = 3.56;
                pvDatasheet.Vmpp = 33.7;
                pvDatasheet.Isc = 3.87;
                pvDatasheet.Voc = 42.1;
                pvDatasheet.ns = 72;
                pvDatasheet.ki = 0.065/100;
                pvDatasheet.kv = -160e-3;
            end 
        end
    end
    
end

