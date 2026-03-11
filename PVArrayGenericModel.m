classdef PVArrayGenericModel < handle
    %UNTITLED3 Summary of this class goes here
    %   Detailed explanation goes here

    properties (Constant)
        T_STC = 25 + 273;   %Standard testing temperature in Kelvin degrees
        G_STC = 1000;       %Standard testing irradiance in W/m^2
        k = 1.3806503e-23;  %Boltzmann constant
        q = 1.6022e-19;     %Electron charge
    end
    
    properties
        PVArray             %PV array description object
        
        T                   %Testing temperature [K]
        G                   %Testing irradiance (relative to G_STC = 1000 W/m^2) 
        S                   %Panel shadow level %
        SA                  %Panel shadow area  %
        
        I                   %PIV curve current points
        P                   %PIV curve voltage points
        V                   %PIV curve power   points
        
        %parameters calculated from simulated curve
        Pmpp                %Maximum power point
        Vmpp                %Voltage at maximum power point   
        Impp                %Current at maximum power point 
        FF                  %Fill Factor
    end
    
    methods
        function pvModel = PVArrayGenericModel(pvArray)    
            if nargin == 1  %Provide the PV Array object
                pvModel.PVArray = pvArray;
                pvModel.T = pvModel.T_STC;
                pvModel.G = 1;
                pvModel.S = 0;
                pvModel.SA = 0;  
            else    
                error('Incorrect number of parameters for instantiating a PVModel object.')
            end 
        end
           
        function plot(pvModel, ivAxis, pvAxis, color, displayName)            
            axes(ivAxis)
            % drawing the I(U) characteristic
            plot(pvModel.V,pvModel.I,color,'HandleVisibility','on','DisplayName',displayName)
            xlabel('Voltage(V)');
            ylabel('Current(A)');
            hold on;
            plot(pvModel.Vmpp, pvModel.Impp, '*','HandleVisibility','off');
            grid on;
            hold on;
            
            axes(pvAxis);
            % drawing the P(V) characteristic
            plot(pvModel.V,pvModel.P,color,'HandleVisibility','on','DisplayName',displayName);
            xlabel('Voltage(V)');
            ylabel('Power(W)');
            hold on;
            plot(pvModel.Vmpp, pvModel.Pmpp, '*','HandleVisibility','off');
            grid on;
            hold on;
        end
        
    end
end

