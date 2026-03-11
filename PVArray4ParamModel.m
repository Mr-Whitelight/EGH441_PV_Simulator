classdef PVArray4ParamModel < PVArrayGenericModel
    %PVArray4ParamModel Four parameter photovoltaic cell model
    %   Four parameter model (single diode simple model)
    
    properties
        Vt_STC              %Thermal votage at STC
        Vt                  %Thermal votage at (T)
        A                   %Diode ideality factor
        Rs                  %Panel series resistance
        Io                  %Dark saturation current at (T)
        Voc                 %PV array open circuit voltage (T,G)
        Isc                 %PV array short citcuit current at (T,G)
    end
    
    methods
        function pvModel = PVArray4ParamModel(pvArrayDescription)
            pvModel = pvModel@PVArrayGenericModel(pvArrayDescription);
            pvModel.calculateAllParameters();
        end
        
        %Caculates the model parameters which are independent of testing conditions
        %A, Rs
        function calculateTCIndependentParameters(pvModel)
            dts = pvModel.PVArray.ModuleDatasheet;
            
            %Calculating thermal voltage in standard temperature
            pvModel.Vt_STC = (2*dts.Vmpp - dts.Voc) * (dts.Isc - dts.Impp) / (dts.Impp + (dts.Isc - dts.Impp)*log((dts.Isc - dts.Impp)/dts.Isc));
            pvModel.Vt = pvModel.Vt_STC;
            
            %Calculation diode ideality factor using the basic formula
            pvModel.A = pvModel.Vt_STC / (dts.ns * pvModel.k * pvModel.T_STC) * pvModel.q;
            
            %Calculating series resistance
            pvModel.Rs  = (pvModel.Vt_STC * log((dts.Isc - dts.Impp)/dts.Isc) + dts.Voc - dts.Vmpp) / dts.Impp;
            
        end
        
        %Caculates the model parameters which are dependent of the testing conditions (T,G)
        %Vt,Isc, Voc, Io
        function calculateTCDependentParameters(pvModel)
            
            dts = pvModel.PVArray.ModuleDatasheet;
            
            %Calculating thermal voltage
            pvModel.Vt = dts.ns * pvModel.A * pvModel.k * pvModel.T / pvModel.q;
            
            %Isc T and G dependence
            pvModel.Isc = (dts.Isc + dts.ki * (pvModel.T - pvModel.T_STC)) * pvModel.G;
            
            %Voc T and G dependence
            pvModel.Voc = dts.Voc + pvModel.Vt * log(pvModel.G) + dts.kv * (pvModel.T - pvModel.T_STC);
            
            %Io - T and G dependence through Isc Voc and Vt
            pvModel.Io = pvModel.Isc / (exp(pvModel.Voc/pvModel.Vt) - 1);
        end
        
        function calculateAllParameters(pvModel)
            calculateTCIndependentParameters(pvModel);
            
            calculateTCDependentParameters(pvModel);
        end
        
        function [P I V] = simulatePIVCurve(pvModel, numPoints)
            if pvModel.S <= 0.01
                Vocsh = 0;
            else
                Vocsh = log(pvModel.Isc * pvModel.S / pvModel.Io) * pvModel.Vt;
            end
            
            %Voltage contribution of non-shaded panels
            %             insh = 0:(pvModel.PVArray.NumParallelModules * pvModel.Isc) / (numPoints - 1):pvModel.PVArray.NumParallelModules * pvModel.Isc;
            insh = 0:(pvModel.Isc) / (numPoints - 1):pvModel.Isc;
            
            %  vnsh = (1 - pvModel.SA) * (pvModel.Voc + pvModel.Vt * log(1 - insh/(pvModel.PVArray.NumParallelModules * pvModel.Isc)+1e-16) - pvModel.Rs * insh) * pvModel.PVArray.NumSeriesModules;
            vnsh = (1 - pvModel.SA) * (pvModel.Voc + pvModel.Vt * log(1 - insh/(pvModel.Isc)+1e-16) - pvModel.Rs * insh);
            
            %Voltage contribution of shaded panels
            %             ish = 0:(pvModel.PVArray.NumParallelModules * pvModel.Isc) / (numPoints - 1):pvModel.PVArray.NumParallelModules * pvModel.Isc * pvModel.S - (pvModel.PVArray.NumParallelModules * pvModel.Isc) / (numPoints - 1);
            ish = 0:(pvModel.Isc) / (numPoints - 1):pvModel.Isc * pvModel.S - (pvModel.Isc) / (numPoints - 1);
            %             vsh = pvModel.SA * [Vocsh + pvModel.Vt * log(1 - ish / (pvModel.PVArray.NumParallelModules * pvModel.Isc * pvModel.S)+1e-12) - pvModel.Rs * ish zeros(1,length(insh)-length(ish))] * pvModel.PVArray.NumSeriesModules;
            vsh = pvModel.SA * [Vocsh + pvModel.Vt * log(1 - ish / (pvModel.Isc * pvModel.S)+1e-12) - pvModel.Rs * ish zeros(1,length(insh)-length(ish))];
            V = fliplr(vnsh + vsh);
            V(V<0) = 0;
            V(1) = 0;
            I = fliplr(insh);
            P = V .* I;
                        
            pvModel.I = I*pvModel.PVArray.NumParallelModules;
            pvModel.V = V*pvModel.PVArray.NumSeriesModules;
            pvModel.P = pvModel.I.*pvModel.V;
            
            calculateMPP(pvModel);
        end
        
        function calculateMPP(pvModel)
            [pvModel.Pmpp i] = max(pvModel.P);
            pvModel.Vmpp = max(pvModel.V(i));
            pvModel.Impp = max(pvModel.I(i));
            pvModel.FF = pvModel.Pmpp / (pvModel.Voc * pvModel.PVArray.NumSeriesModules * pvModel.Isc * pvModel.PVArray.NumParallelModules);
        end
        
    end
    
end

