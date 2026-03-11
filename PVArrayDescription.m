classdef PVArrayDescription < handle
    %PVArray Photovoltaic array wrapper class
    %   Photovoltaic array defined by PV module datasheet parameters and
    %   the number of series and parallel connected modules
    
    properties
        ModuleDatasheet     %PV Module datasheed
        NumSeriesModules    %Number of series connected modules   
        NumParallelModules  %Number of parallel connected modules
    end
    
    methods
        %Class constructor
        %Overload 1 parameters:
            %datasheet  - PV module datasheet
            %p1         - number of series connected modules
            %p2         - number of parallel connected modules
        %Overload 2 parameters:
            %datasheet  - PV module datasheet
            %p1         - measured fill factor in STC
            %p2         - measured power at the MPP in STC
            %p3         - measured voltage at the MPP in STC     
        function pvArray = PVArrayDescription(datasheet, p1, p2, p3)  
            if nargin == 3  %Provide the PV module datasheet and the number of series and parallel conected modules
                pvArray.ModuleDatasheet = datasheet;
                pvArray.NumSeriesModules = p1;
                pvArray.NumParallelModules = p2;
            elseif nargin == 4 %Provide the PV module datasheet and STC measured fill factor, power and voltage at the MPP 
                pvArray.ModuleDatasheet = datasheet;
                pvArray.initFromSTCMeasurements(p1, p2, p3);
            else
                error('Incorrect number of parameters for instantiating a PVArray object.')
            end 
        end
    end
    
    methods (Access = protected)
        %Calculates the number of series and parallel conected modules from
        %the power and voltage measurements at the MPP
        %And adjusts the PV module datasheet with the provided fill factor
        function initFromSTCMeasurements(pvArray, FF, Pmpp, Vmpp)
            Impp = Pmpp/Vmpp;
            
            pvArray.NumSeriesModules = Impp/pvArray.ModuleDatasheet.Impp;
            pvArray.NumParallelModules = Vmpp/pvArray.ModuleDatasheet.Vmpp;

            %factor to adjust the Isc and Voc parameters of datasheet in order to achieve the same FF as set by the user
            Xff = sqrt(Pmpp/(FF*pvArray.ModuleDatasheet.Isc*pvArray.NumSeriesModules*pvArray.ModuleDatasheet.Voc*pvArray.NumParallelModules)); 
            
            %adjusted short-circuit current of one panel to the user input array parameters (Pmp, Vmp, FF)
            pvArray.ModuleDatasheet.Isc = pvArray.ModuleDatasheet.Isc*Xff;
            
            %adjusted open circuit voltage of one panel to the user input array parameters (Pmp, Vmp, FF)
            pvArray.ModuleDatasheet.Voc = pvArray.ModuleDatasheet.Voc*Xff;
        end
    end
    
end


