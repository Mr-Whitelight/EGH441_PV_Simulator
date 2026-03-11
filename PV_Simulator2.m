function varargout = PV_Simulator2(varargin)
% PV_SIMULATOR2 MATLAB code for PV_Simulator2.fig
%      PV_SIMULATOR2, by itself, creates a new PV_SIMULATOR2 or raises the existing
%      singleton*.
%
%      H = PV_SIMULATOR2 returns the handle to a new PV_SIMULATOR2 or the handle to
%      the existing singleton*.
%
%      PV_SIMULATOR2('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PV_SIMULATOR2.M with the given input arguments.
%
%      PV_SIMULATOR2('Property','Value',...) creates a new PV_SIMULATOR2 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before PV_Simulator2_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to PV_Simulator2_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help PV_Simulator2

% Last Modified by GUIDE v2.5 12-May-2011 13:22:16

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @PV_Simulator2_OpeningFcn, ...
                   'gui_OutputFcn',  @PV_Simulator2_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before PV_Simulator2 is made visible.
function PV_Simulator2_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to PV_Simulator2 (see VARARGIN)

% Choose default command line output for PV_Simulator2
handles.output = hObject;

set(handles.panelAdjustDatasheet,'SelectionChangeFcn',@panelAdjustDatasheet_SelectionChangeFcn);

%min/max irradiance analysis values
handles.G_MIN = 50;
handles.G_MAX = 1000;

%min/max temperature analysis values
handles.T_MIN = -20;
handles.T_MAX = 100;

%min/max series resistance analysis values
handles.RS_MIN = 0;
handles.RS_MAX = 5;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes PV_Simulator2 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = PV_Simulator2_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in cmbPVModelType.
function cmbPVModelType_Callback(hObject, eventdata, handles)
% hObject    handle to cmbPVModelType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns cmbPVModelType contents as cell array
%        contents{get(hObject,'Value')} returns selected item from cmbPVModelType


% --- Executes during object creation, after setting all properties.
function cmbPVModelType_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cmbPVModelType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

% --- Executes on selection change in cmbSelectModelGenMethod.
function cmbSelectModelGenMethod_Callback(hObject, eventdata, handles)
% hObject    handle to cmbSelectModelGenMethod (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns cmbSelectModelGenMethod contents as cell array
%        contents{get(hObject,'Value')} returns selected item from cmbSelectModelGenMethod
selectedIdx = get(hObject,'Value');

switch selectedIdx
    case 1 %Select a PV panel datasheet
        set(handles.cmbDatasheet,'Enable', 'on');
        set(handles.txtPmp,'Enable', 'off');
        set(handles.txtVmp,'Enable', 'off');
        set(handles.txtImp,'Enable', 'off');
        set(handles.txtNs,'Enable', 'off');
        set(handles.txtVoc,'Enable', 'off');
        set(handles.txtIsc,'Enable', 'off');
        set(handles.txtKV,'Enable', 'off');
        set(handles.txtKI,'Enable', 'off');
    case 2 %Enter a PV panel datasheet manually
        set(handles.cmbDatasheet,'Enable', 'off');
        set(handles.txtPmp,'Enable', 'on');
        set(handles.txtVmp,'Enable', 'on');
        set(handles.txtImp,'Enable', 'on');
        set(handles.txtNs,'Enable', 'on');
        set(handles.txtVoc,'Enable', 'on');
        set(handles.txtIsc,'Enable', 'on');
        set(handles.txtKV,'Enable', 'on');
        set(handles.txtKI,'Enable', 'on');
end

% --- Executes during object creation, after setting all properties.
function cmbSelectModelGenMethod_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cmbSelectModelGenMethod (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in cmbDatasheet.
function cmbDatasheet_Callback(hObject, eventdata, handles)
% hObject    handle to cmbDatasheet (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

selectedIdx = get(hObject,'Value');

switch selectedIdx
    case 1 %BP-MSX120
        set(handles.txtNs,'String',72);
        set(handles.txtPmp,'String',120);
        set(handles.txtVmp,'String',33.7);
        set(handles.txtImp,'String',3.56);
        set(handles.txtIsc,'String',3.87);
        set(handles.txtVoc,'String',42.1);
        set(handles.txtKV,'String',-160e-3);
        set(handles.txtKI,'String',0.065/100);
    case 2 %KC125G
        set(handles.txtNs,'String',36);
        set(handles.txtPmp,'String',125);
        set(handles.txtVmp,'String',17.4);
        set(handles.txtImp,'String',7.2);
        set(handles.txtIsc,'String',8);
        set(handles.txtVoc,'String',21.7);
        set(handles.txtKV,'String',-8.21e-2);
        set(handles.txtKI,'String', 8.6e-3);        
        
    case 3 %Solvis SV36-150
        set(handles.txtNs,'String',36);
        set(handles.txtPmp,'String',150);
        set(handles.txtVmp,'String',18.3);
        set(handles.txtImp,'String',8.27);
        set(handles.txtIsc,'String',8.82);
        set(handles.txtVoc,'String',22.6);
        set(handles.txtKV,'String',-0.29/100*22.6);
        set(handles.txtKI,'String', 0.05/100);            
end

% --- Executes during object creation, after setting all properties.
function cmbDatasheet_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cmbDatasheet (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtPmp_Callback(hObject, eventdata, handles)
% hObject    handle to txtPmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtPmp as text
%        str2double(get(hObject,'String')) returns contents of txtPmp as a double


% --- Executes during object creation, after setting all properties.
function txtPmp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtPmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtVmp_Callback(hObject, eventdata, handles)
% hObject    handle to txtVmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtVmp as text
%        str2double(get(hObject,'String')) returns contents of txtVmp as a double


% --- Executes during object creation, after setting all properties.
function txtVmp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtVmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtImp_Callback(hObject, eventdata, handles)
% hObject    handle to txtImp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtImp as text
%        str2double(get(hObject,'String')) returns contents of txtImp as a double


% --- Executes during object creation, after setting all properties.
function txtImp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtImp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in cmbNoSeriesPanels.
function cmbNoSeriesPanels_Callback(hObject, eventdata, handles)
% hObject    handle to cmbNoSeriesPanels (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns cmbNoSeriesPanels contents as cell array
%        contents{get(hObject,'Value')} returns selected item from cmbNoSeriesPanels


% --- Executes during object creation, after setting all properties.
function cmbNoSeriesPanels_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cmbNoSeriesPanels (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in cmbNoParallelPanels.
function cmbNoParallelPanels_Callback(hObject, eventdata, handles)
% hObject    handle to cmbNoParallelPanels (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns cmbNoParallelPanels contents as cell array
%        contents{get(hObject,'Value')} returns selected item from cmbNoParallelPanels


% --- Executes during object creation, after setting all properties.
function cmbNoParallelPanels_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cmbNoParallelPanels (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtMeasPmp_Callback(hObject, eventdata, handles)
% hObject    handle to txtMeasPmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtMeasPmp as text
%        str2double(get(hObject,'String')) returns contents of txtMeasPmp as a double


% --- Executes during object creation, after setting all properties.
function txtMeasPmp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtMeasPmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtMeasVmp_Callback(hObject, eventdata, handles)
% hObject    handle to txtMeasVmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtMeasVmp as text
%        str2double(get(hObject,'String')) returns contents of txtMeasVmp as a double


% --- Executes during object creation, after setting all properties.
function txtMeasVmp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtMeasVmp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtMeasFF_Callback(hObject, eventdata, handles)
% hObject    handle to txtMeasFF (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtMeasFF as text
%        str2double(get(hObject,'String')) returns contents of txtMeasFF as a double


% --- Executes during object creation, after setting all properties.
function txtMeasFF_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtMeasFF (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtNs_Callback(hObject, eventdata, handles)
% hObject    handle to txtNs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtNs as text
%        str2double(get(hObject,'String')) returns contents of txtNs as a double


% --- Executes during object creation, after setting all properties.
function txtNs_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtNs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtVoc_Callback(hObject, eventdata, handles)
% hObject    handle to txtVoc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtVoc as text
%        str2double(get(hObject,'String')) returns contents of txtVoc as a double


% --- Executes during object creation, after setting all properties.
function txtVoc_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtVoc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtIsc_Callback(hObject, eventdata, handles)
% hObject    handle to txtIsc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtIsc as text
%        str2double(get(hObject,'String')) returns contents of txtIsc as a double


% --- Executes during object creation, after setting all properties.
function txtIsc_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtIsc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function panelAdjustDatasheet_SelectionChangeFcn(hObject, eventdata)
 
%retrieve GUI data, i.e. the handles structure
handles = guidata(hObject); 
switch get(eventdata.NewValue,'Tag')   % Get Tag of selected object
    case 'rdbAdjustNo'
      set(handles.panelSTCMeasurements,'Visible','off');
      set(handles.lblNoSeriesPanels,'Enable','on');
      set(handles.lblNoParallelPanels,'Enable','on');
      set(handles.cmbNoSeriesPanels,'Enable','on');
      set(handles.cmbNoParallelPanels,'Enable','on');
    case 'rdbAdjustYes'
      set(handles.panelSTCMeasurements,'Visible','on');
      set(handles.lblNoSeriesPanels,'Enable','off');
      set(handles.lblNoParallelPanels,'Enable','off');
      set(handles.cmbNoSeriesPanels,'Enable','off');
      set(handles.cmbNoParallelPanels,'Enable','off');
    otherwise
       % Code for when there is no match.
 
end
%updates the handles structure
guidata(hObject, handles);


% --- Executes on button press in btnGenerateModel.
function btnGenerateModel_Callback(hObject, eventdata, handles)
% hObject    handle to btnGenerateModel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

%Create PV module datasheet
%pmp = str2double(get(handles.txtPmp,'String'));
vmp = str2double(get(handles.txtVmp,'String'));
imp = str2double(get(handles.txtImp,'String'));
isc = str2double(get(handles.txtIsc,'String'));
voc = str2double(get(handles.txtVoc,'String'));
ns = str2double(get(handles.txtNs,'String'));
kv = str2double(get(handles.txtKV,'String'));
ki = str2double(get(handles.txtKI,'String'));

pvModuleDatasheet = PVModuleDatasheet(imp, vmp, isc, voc, ns, ki, kv);

%Create PV array description based on datasheet (and measurements)
if get(handles.rdbAdjustNo,'Value') == 1
    noSeriesPanels = get(handles.cmbNoSeriesPanels,'Value');
    noParallelPanels = get(handles.cmbNoParallelPanels,'Value');
    pvArrayDesc = PVArrayDescription(pvModuleDatasheet, noSeriesPanels, noParallelPanels);
else
    measPmp = str2double(get(handles.txtMeasPmp,'String'));
    measVmp = str2double(get(handles.txtMeasVmp,'String'));
    measFF = str2double(get(handles.txtMeasFF,'String')) / 100;
    pvArrayDesc = PVArrayDescription(pvModuleDatasheet, measFF, measPmp, measVmp); 
end

%Create PV model
switch get(handles.cmbPVModelType,'Value')
    case 1 %Four parameter model
        handles.pvArrayModel = PVArray4ParamModel(pvArrayDesc);
        %display model parameters
        set(handles.lblLoadedModelType,'String','Four parameter model'); 
        set(handles.txtModelVoc,'String',handles.pvArrayModel.Voc); 
        set(handles.txtModelIsc,'String',handles.pvArrayModel.Isc);
        set(handles.txtModelIo,'String',handles.pvArrayModel.Io);
        set(handles.txtModelA,'String',handles.pvArrayModel.A);
        set(handles.txtModelRs,'String',handles.pvArrayModel.Rs);
        
        %enable modifyable parameters
        set(handles.txtModelA,'Enable','on');
        set(handles.txtModelRs,'Enable','on');
        
        %display PV array equivalent parameters; 
        set(handles.txtArrayVoc,'String',handles.pvArrayModel.Voc * handles.pvArrayModel.PVArray.NumSeriesModules); 
        set(handles.txtArrayIsc,'String',handles.pvArrayModel.Isc * handles.pvArrayModel.PVArray.NumParallelModules);
        set(handles.txtArrayRs,'String',handles.pvArrayModel.Rs * handles.pvArrayModel.PVArray.NumSeriesModules / handles.pvArrayModel.PVArray.NumParallelModules);
end

%enable PV array model evaluation
set(handles.txtTestG,'Enable','on');
set(handles.txtTestG,'String',handles.pvArrayModel.G * 1000);

set(handles.txtTestT,'Enable','on');
set(handles.txtTestT,'String',handles.pvArrayModel.T - 273);

set(handles.txtTestSA,'Enable','on');
set(handles.txtTestSA,'String',handles.pvArrayModel.SA * 100);

set(handles.txtTestS,'Enable','on');
set(handles.txtTestS,'String',handles.pvArrayModel.S * 100);

set(handles.btnEvaluateModel,'Enable','on');


%enable PV array model analysis

set(handles.cmbAnalysisType,'Enable','on');

set(handles.txtGmin,'Enable','on');
set(handles.txtGmax,'Enable','on');

set(handles.cmbNoCharacteristics,'Enable','on');

set(handles.btnRunAnalysis,'Enable','on');

cla(handles.axesIV,'reset');
cla(handles.axesPV,'reset');

handles.pvArrayModel.simulatePIVCurve(9000);

% display PIV curve related parameters for the PV array
set(handles.txtArrayPmpp,'String',handles.pvArrayModel.Pmpp); 
set(handles.txtArrayVmpp,'String',handles.pvArrayModel.Vmpp); 
set(handles.txtArrayImpp,'String',handles.pvArrayModel.Impp); 
set(handles.txtArrayFF,'String',handles.pvArrayModel.FF*100); 

%plot the PIV curve
handles.pvArrayModel.plot(handles.axesIV,handles.axesPV,'b','STC');
legend(handles.axesIV,'Show','Location','Best');
legend(handles.axesPV,'Show','Location','Best');

if (get(handles.chkExternalPlot,'Value') == 1)
    figure(1);
    iv = axes;
    figure(2);
    pv = axes;
    cla(iv,'reset');
    cla(pv,'reset');
    handles.pvArrayModel.plot(iv,pv,'b','STC');
    legend(iv,'Show','Location','Best');
    legend(pv,'Show','Location','Best');
    title(iv, 'I(V) Characteristic');
    title(pv, 'P(V) Characteristic');
end

guidata(hObject, handles);


function txtKV_Callback(hObject, eventdata, handles)
% hObject    handle to txtKV (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtKV as text
%        str2double(get(hObject,'String')) returns contents of txtKV as a double


% --- Executes during object creation, after setting all properties.
function txtKV_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtKV (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtKI_Callback(hObject, eventdata, handles)
% hObject    handle to txtKI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtKI as text
%        str2double(get(hObject,'String')) returns contents of txtKI as a double


% --- Executes during object creation, after setting all properties.
function txtKI_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtKI (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtModelVoc_Callback(hObject, eventdata, handles)
% hObject    handle to txtModelVoc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtModelVoc as text
%        str2double(get(hObject,'String')) returns contents of txtModelVoc as a double


% --- Executes during object creation, after setting all properties.
function txtModelVoc_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtModelVoc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtModelIsc_Callback(hObject, eventdata, handles)
% hObject    handle to txtModelIsc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtModelIsc as text
%        str2double(get(hObject,'String')) returns contents of txtModelIsc as a double


% --- Executes during object creation, after setting all properties.
function txtModelIsc_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtModelIsc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtModelIo_Callback(hObject, eventdata, handles)
% hObject    handle to txtModelIo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtModelIo as text
%        str2double(get(hObject,'String')) returns contents of txtModelIo as a double


% --- Executes during object creation, after setting all properties.
function txtModelIo_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtModelIo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtModelRs_Callback(hObject, eventdata, handles)
% hObject    handle to txtModelRs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtModelRs as text
%        str2double(get(hObject,'String')) returns contents of txtModelRs as a double


% --- Executes during object creation, after setting all properties.
function txtModelRs_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtModelRs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtModelA_Callback(hObject, eventdata, handles)
% hObject    handle to txtModelA (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtModelA as text
%        str2double(get(hObject,'String')) returns contents of txtModelA as a double


% --- Executes during object creation, after setting all properties.
function txtModelA_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtModelA (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function evaluateModelAtTC(hObject, handles)
% hObject    handle to btnEvaluateModel (see GCBO)
% handles    structure with handles and user data (see GUIDATA)

%get testing parameters from gui
handles.pvArrayModel.A = str2double(get(handles.txtModelA,'String'));
handles.pvArrayModel.Rs = str2double(get(handles.txtModelRs,'String'));
handles.pvArrayModel.G = str2double(get(handles.txtTestG,'String')) / 1000;
handles.pvArrayModel.T = str2double(get(handles.txtTestT,'String')) + 273;
handles.pvArrayModel.S = 1 - str2double(get(handles.txtTestS,'String')) / 100;
handles.pvArrayModel.SA = str2double(get(handles.txtTestSA,'String')) / 100;

%recalculate some of the model parameters dependent on G and T
handles.pvArrayModel.calculateTCDependentParameters();

%display the new model parameters
set(handles.txtModelVoc,'String',handles.pvArrayModel.Voc);
set(handles.txtModelIsc,'String',handles.pvArrayModel.Isc);
set(handles.txtModelIo,'String',handles.pvArrayModel.Io);

%update array parameters
set(handles.txtArrayRs,'String',handles.pvArrayModel.Rs * handles.pvArrayModel.PVArray.NumSeriesModules / handles.pvArrayModel.PVArray.NumParallelModules);

%updates the handles structure
guidata(hObject, handles);

% --- Executes on button press in btnEvaluateModel.
function btnEvaluateModel_Callback(hObject, eventdata, handles)
% hObject    handle to btnEvaluateModel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

evaluateModelAtTC(hObject, handles);

cla(handles.axesIV,'reset');
cla(handles.axesPV,'reset');

handles.pvArrayModel.simulatePIVCurve(9000);

% display PIV curve related parameters for the PV array
set(handles.txtArrayPmpp,'String',handles.pvArrayModel.Pmpp); 
set(handles.txtArrayVmpp,'String',handles.pvArrayModel.Vmpp); 
set(handles.txtArrayImpp,'String',handles.pvArrayModel.Impp); 
set(handles.txtArrayFF,'String',handles.pvArrayModel.FF * 100); 
set(handles.txtArrayVoc,'String',handles.pvArrayModel.Voc); 
set(handles.txtArrayIsc,'String',handles.pvArrayModel.Isc); 

% plot PIV curve
handles.pvArrayModel.plot(handles.axesIV,handles.axesPV,'b','Custom TC');
legend(handles.axesIV,'Show','Location','Best');
legend(handles.axesPV,'Show','Location','Best');

if (get(handles.chkExternalPlot,'Value') == 1)
    figure(1);
    iv = axes;
    figure(2);
    pv = axes;
    cla(iv,'reset');
    cla(pv,'reset');
    handles.pvArrayModel.plot(iv,pv,'b','Custom TC');
    legend(iv,'Show','Location','Best');
    legend(pv,'Show','Location','Best');
    title(iv, 'I(V) Characteristic');
    title(pv, 'P(V) Characteristic');
end

%updates the handles structure
guidata(hObject, handles);

function txtTestG_Callback(hObject, eventdata, handles)
% hObject    handle to txtTestG (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtTestG as text
%        str2double(get(hObject,'String')) returns contents of txtTestG as a double
G = str2double(get(hObject,'String'));
if (isnan(G))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.G_MIN);
end

if (G < handles.G_MIN || G > handles.G_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.G_MIN, handles.G_MAX));
    set(hObject,'String', handles.G_MIN);
end

% --- Executes during object creation, after setting all properties.
function txtTestG_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtTestG (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtTestT_Callback(hObject, eventdata, handles)
% hObject    handle to txtTestT (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtTestT as text
%        str2double(get(hObject,'String')) returns contents of txtTestT as a double
T = str2double(get(hObject,'String'));
if (isnan(T))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.T_MIN);
end

if (T < handles.T_MIN || T > handles.T_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.T_MIN, handles.T_MAX));
    set(hObject,'String', handles.T_MIN);
end


% --- Executes during object creation, after setting all properties.
function txtTestT_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtTestT (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtTestSA_Callback(hObject, eventdata, handles)
% hObject    handle to txtTestSA (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtTestSA as text
%        str2double(get(hObject,'String')) returns contents of txtTestSA as a double
SA = str2double(get(hObject,'String'));
if (isnan(SA))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 0);
end

if (SA < 0 || SA > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 0);
end

% --- Executes during object creation, after setting all properties.
function txtTestSA_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtTestSA (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtTestS_Callback(hObject, eventdata, handles)
% hObject    handle to txtTestS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtTestS as text
%        str2double(get(hObject,'String')) returns contents of txtTestS as a double
S = str2double(get(hObject,'String'));
if (isnan(S))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 0);
end

if (S < 0 || S > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 0);
end

% --- Executes during object creation, after setting all properties.
function txtTestS_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtTestS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in cmbAnalysisType.
function cmbAnalysisType_Callback(hObject, eventdata, handles)
% hObject    handle to cmbAnalysisType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns cmbAnalysisType contents as cell array
%        contents{get(hObject,'Value')} returns selected item from cmbAnalysisType
selectedIdx = get(hObject,'Value');

switch selectedIdx
    case 1 %Select Irradiance analysis
        set(handles.txtGmin,'Enable','on');
        set(handles.txtGmax,'Enable','on');
        
        set(handles.txtTmin,'Enable','off');
        set(handles.txtTmax,'Enable','off');
        
        set(handles.txtRsmin,'Enable','off');
        set(handles.txtRsmax,'Enable','off');
        
        set(handles.txtSforSAvariable,'Enable','off');
        set(handles.txtSAmin,'Enable','off');
        set(handles.txtSAmax,'Enable','off');
        
        set(handles.txtSAforSvariable,'Enable','off');
        set(handles.txtSmin,'Enable','off');
        set(handles.txtSmax,'Enable','off');
    case 2 %Select temperature analysis
        set(handles.txtGmin,'Enable','off');
        set(handles.txtGmax,'Enable','off');
        
        set(handles.txtTmin,'Enable','on');
        set(handles.txtTmax,'Enable','on');
        
        set(handles.txtRsmin,'Enable','off');
        set(handles.txtRsmax,'Enable','off');
        
        set(handles.txtSforSAvariable,'Enable','off');
        set(handles.txtSAmin,'Enable','off');
        set(handles.txtSAmax,'Enable','off');
        
        set(handles.txtSAforSvariable,'Enable','off');
        set(handles.txtSmin,'Enable','off');
        set(handles.txtSmax,'Enable','off');
    case 3 %Select series resistance analysis
        set(handles.txtGmin,'Enable','off');
        set(handles.txtGmax,'Enable','off');
        
        set(handles.txtTmin,'Enable','off');
        set(handles.txtTmax,'Enable','off');
        
        set(handles.txtRsmin,'Enable','on');
        set(handles.txtRsmax,'Enable','on');
        
        set(handles.txtSforSAvariable,'Enable','off');
        set(handles.txtSAmin,'Enable','off');
        set(handles.txtSAmax,'Enable','off');
        
        set(handles.txtSAforSvariable,'Enable','off');
        set(handles.txtSmin,'Enable','off');
        set(handles.txtSmax,'Enable','off');   
    case 4 %Select shadow intensity analysis
        set(handles.txtGmin,'Enable','off');
        set(handles.txtGmax,'Enable','off');
        
        set(handles.txtTmin,'Enable','off');
        set(handles.txtTmax,'Enable','off');
        
        set(handles.txtRsmin,'Enable','off');
        set(handles.txtRsmax,'Enable','off');
        
        set(handles.txtSforSAvariable,'Enable','on');
        set(handles.txtSAmin,'Enable','on');
        set(handles.txtSAmax,'Enable','on');
        
        set(handles.txtSAforSvariable,'Enable','off');
        set(handles.txtSmin,'Enable','off');
        set(handles.txtSmax,'Enable','off');     
    case 5 %Select shadow area analysis
        set(handles.txtGmin,'Enable','off');
        set(handles.txtGmax,'Enable','off');
        
        set(handles.txtTmin,'Enable','off');
        set(handles.txtTmax,'Enable','off');
        
        set(handles.txtRsmin,'Enable','off');
        set(handles.txtRsmax,'Enable','off');
        
        set(handles.txtSforSAvariable,'Enable','off');
        set(handles.txtSAmin,'Enable','off');
        set(handles.txtSAmax,'Enable','off');
        
        set(handles.txtSAforSvariable,'Enable','on');
        set(handles.txtSmin,'Enable','on');
        set(handles.txtSmax,'Enable','on');        
end

% --- Executes during object creation, after setting all properties.
function cmbAnalysisType_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cmbAnalysisType (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function txtSforSAvariable_Callback(hObject, eventdata, handles)
% hObject    handle to txtSforSAvariable (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtSforSAvariable as text
%        str2double(get(hObject,'String')) returns contents of txtSforSAvariable as a double
S = str2double(get(hObject,'String'));
if (isnan(S))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 50);
end

if (S < 0 || S > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 50);
end

% --- Executes during object creation, after setting all properties.
function txtSforSAvariable_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtSforSAvariable (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtSAmin_Callback(hObject, eventdata, handles)
% hObject    handle to txtSAmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtSAmin as text
%        str2double(get(hObject,'String')) returns contents of txtSAmin as a double
SA = str2double(get(hObject,'String'));
if (isnan(SA))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 0);
end

if (SA < 0 || SA > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 0);
end

% --- Executes during object creation, after setting all properties.
function txtSAmin_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtSAmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtSAmax_Callback(hObject, eventdata, handles)
% hObject    handle to txtSAmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtSAmax as text
%        str2double(get(hObject,'String')) returns contents of txtSAmax as a double
SA = str2double(get(hObject,'String'));
if (isnan(SA))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 100);
end

if (SA < 0 || SA > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 100);
end

% --- Executes during object creation, after setting all properties.
function txtSAmax_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtSAmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtSAforSvariable_Callback(hObject, eventdata, handles)
% hObject    handle to txtSAforSvariable (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtSAforSvariable as text
%        str2double(get(hObject,'String')) returns contents of txtSAforSvariable as a double
SA = str2double(get(hObject,'String'));
if (isnan(SA))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 50);
end

if (SA < 0 || SA > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 50);
end

% --- Executes during object creation, after setting all properties.
function txtSAforSvariable_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtSAforSvariable (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtSmin_Callback(hObject, eventdata, handles)
% hObject    handle to txtSmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtSmin as text
%        str2double(get(hObject,'String')) returns contents of txtSmin as a double
S = str2double(get(hObject,'String'));
if (isnan(S))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 0);
end

if (S < 0 || S > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 0);
end

% --- Executes during object creation, after setting all properties.
function txtSmin_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtSmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtSmax_Callback(hObject, eventdata, handles)
% hObject    handle to txtSmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtSmax as text
%        str2double(get(hObject,'String')) returns contents of txtSmax as a double
S = str2double(get(hObject,'String'));
if (isnan(S))
   warndlg('Invalid numeric value.');
   set(hObject,'String', 100);
end

if (S < 0 || S > 100)
    warndlg(sprintf('Please choose a value between %d and %d', 0, 100));
    set(hObject,'String', 100);
end


% --- Executes during object creation, after setting all properties.
function txtSmax_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtSmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtRsmin_Callback(hObject, eventdata, handles)
% hObject    handle to txtRsmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtRsmin as text
%        str2double(get(hObject,'String')) returns contents of txtRsmin as a double
Rs = str2double(get(hObject,'String'));
if (isnan(Rs))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.RS_MIN);
end

if (Rs < handles.RS_MIN || Rs > handles.RS_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.RS_MIN, handles.RS_MAX));
    set(hObject,'String', handles.RS_MIN);
end

% --- Executes during object creation, after setting all properties.
function txtRsmin_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtRsmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtRsmax_Callback(hObject, eventdata, handles)
% hObject    handle to txtRsmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtRsmax as text
%        str2double(get(hObject,'String')) returns contents of txtRsmax as a double
Rs = str2double(get(hObject,'String'));
if (isnan(Rs))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.RS_MAX);
end

if (Rs < handles.RS_MIN || Rs > handles.RS_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.RS_MIN, handles.RS_MAX));
    set(hObject,'String', handles.RS_MAX);
end


% --- Executes during object creation, after setting all properties.
function txtRsmax_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtRsmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtTmin_Callback(hObject, eventdata, handles)
% hObject    handle to txtTmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtTmin as text
%        str2double(get(hObject,'String')) returns contents of txtTmin as a double
T = str2double(get(hObject,'String'));
if (isnan(T))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.T_MIN);
end

if (T < handles.T_MIN || T > handles.T_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.T_MIN, handles.T_MAX));
    set(hObject,'String', handles.T_MIN);
end

% --- Executes during object creation, after setting all properties.
function txtTmin_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtTmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtTmax_Callback(hObject, eventdata, handles)
% hObject    handle to txtTmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtTmax as text
%        str2double(get(hObject,'String')) returns contents of txtTmax as a double
T = str2double(get(hObject,'String'));
if (isnan(T))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.T_MAX);
end

if (T < handles.T_MIN || T > handles.T_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.T_MIN, handles.T_MAX));
    set(hObject,'String', handles.T_MAX);
end

% --- Executes during object creation, after setting all properties.
function txtTmax_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtTmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtGmin_Callback(hObject, eventdata, handles)
% hObject    handle to txtGmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtGmin as text
%        str2double(get(hObject,'String')) returns contents of txtGmin as a double
G = str2double(get(hObject,'String'));
if (isnan(G))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.G_MIN);
end

if (G < handles.G_MIN || G > handles.G_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.G_MIN, handles.G_MAX));
    set(hObject,'String', handles.G_MIN);
end

% --- Executes during object creation, after setting all properties.
function txtGmin_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtGmin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtGmax_Callback(hObject, eventdata, handles)
% hObject    handle to txtGmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtGmax as text
%        str2double(get(hObject,'String')) returns contents of txtGmax as a double
G = str2double(get(hObject,'String'));
if (isnan(G))
   warndlg('Invalid numeric value.');
   set(hObject,'String', handles.G_MAX);
end

if (G < handles.G_MIN || G > handles.G_MAX)
    warndlg(sprintf('Please choose a value between %d and %d', handles.G_MIN, handles.G_MAX));
    set(hObject,'String', handles.G_MAX);
end

% --- Executes during object creation, after setting all properties.
function txtGmax_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtGmax (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in btnRunAnalysis.
function btnRunAnalysis_Callback(hObject, eventdata, handles)
% hObject    handle to btnRunAnalysis (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

%Verify min/max values 
Gmin = str2double(get(handles.txtGmin,'String'));
Gmax = str2double(get(handles.txtGmax,'String'));
if (Gmin > Gmax)
   warndlg('The minumul irradiance value has to be lower that the maximum value.');
   set(handles.txtGmin,'String', handles.G_MIN);
   set(handles.txtGmax,'String', handles.G_MAX);
   return
end

Tmin = str2double(get(handles.txtTmin,'String'));
Tmax = str2double(get(handles.txtTmax,'String'));
if (Tmin > Tmax)
   warndlg('The minumul temperature value has to be lower that the maximum value.');
   set(handles.txtTmin,'String', handles.T_MIN);
   set(handles.txtTmax,'String', handles.T_MAX);
   return
end

Rsmin = str2double(get(handles.txtRsmin,'String'));
Rsmax = str2double(get(handles.txtRsmax,'String'));
if (Rsmin > Rsmax)
   warndlg('The minumul series resistance value has to be lower that the maximum value.');
   set(handles.txtRsmin,'String', handles.RS_MIN);
   set(handles.txtRsmax,'String', handles.RS_MAX);
   return
end


SAmin = str2double(get(handles.txtSAmin,'String'));
SAmax = str2double(get(handles.txtSAmax,'String'));
if (SAmin > SAmax)
   warndlg('The minumul shadow area value has to be lower that the maximum value.');
   set(handles.txtSAmin,'String', 0);
   set(handles.txtSAmax,'String', 100);
   return
end

Smin = str2double(get(handles.txtSmin,'String'));
Smax = str2double(get(handles.txtSmax,'String'));
if (Smin > Smax)
   warndlg('The minumul shadow intensity value has to be lower that the maximum value.');
   set(handles.txtSmin,'String', 0);
   set(handles.txtSmax,'String', 100);
   return
end

%colorstring = 'brkgm';
colorstring = {'b-' 'r--' 'k:'  'm-.' 'g-o'};
% %reset model
% handles.pvArrayModel.G = 1;
% handles.pvArrayModel.T = 25 + 273;
% handles.pvArrayModel.S = 0;
% handles.pvArrayModel.SA = 0;
% handles.pvArrayModel.calculateAllParameters();

%set testing conditions for the rest of the parameters
evaluateModelAtTC(hObject, handles);
    
noChar = get(handles.cmbNoCharacteristics,'Value') + 1;
i=0;
cla(handles.axesIV,'reset');
cla(handles.axesPV,'reset');

if (get(handles.chkExternalPlot,'Value') == 1)
    figure(1);
    iv = axes;
    figure(2);
    pv = axes;
    cla(iv,'reset');
    cla(pv,'reset');
    title(iv, 'I(V) Characteristic');
    title(pv, 'P(V) Characteristic');
end

switch get(handles.cmbAnalysisType,'Value')
    case 1 %Effects of irradiance
        Gmax = str2double(get(handles.txtGmax,'String')) / 1000;
        Gmin = str2double(get(handles.txtGmin,'String')) / 1000;
        for G = Gmin:(Gmax-Gmin)/(noChar-1):Gmax
            i = i + 1;
            c = colorstring{i};
            handles.pvArrayModel.G = G;
            displayName = sprintf('Irradiance %g W/m^2', G * 1000);
            
            handles.pvArrayModel.calculateTCDependentParameters();
            handles.pvArrayModel.simulatePIVCurve(9000);
            handles.pvArrayModel.plot(handles.axesIV,handles.axesPV,c, displayName);
            
            if (get(handles.chkExternalPlot,'Value') == 1)
                handles.pvArrayModel.plot(iv,pv,c,displayName);
            end
        end
    case 2 %Effects of temperature
        Tmax = str2double(get(handles.txtTmax,'String'));
        Tmin = str2double(get(handles.txtTmin,'String'));
        for T = Tmin:(Tmax-Tmin)/(noChar-1):Tmax
            i = i + 1;
            c = colorstring{i};
            handles.pvArrayModel.T = T + 273;
            displayName = sprintf('Temperature %.0f °C', T);
            
            handles.pvArrayModel.calculateTCDependentParameters();
            handles.pvArrayModel.simulatePIVCurve(9000);
            handles.pvArrayModel.plot(handles.axesIV,handles.axesPV,c, displayName);
            
            if (get(handles.chkExternalPlot,'Value') == 1)
                handles.pvArrayModel.plot(iv,pv,c,displayName);
            end           
        end
    case 3 %Effects of series resistance
        Vt = (handles.pvArrayModel.PVArray.ModuleDatasheet.Isc - handles.pvArrayModel.PVArray.ModuleDatasheet.Impp) * handles.pvArrayModel.PVArray.ModuleDatasheet.Vmpp / handles.pvArrayModel.PVArray.ModuleDatasheet.Impp * handles.pvArrayModel.PVArray.NumParallelModules;
            
        Rsmax = str2double(get(handles.txtRsmax,'String')) - Vt / handles.pvArrayModel.PVArray.ModuleDatasheet.Isc;
        if Rsmax <0
            Rsmax = 1;
        end
            
        Rsmin = str2double(get(handles.txtRsmin,'String')) - Vt / handles.pvArrayModel.PVArray.ModuleDatasheet.Isc;
        if Rsmin <0
            Rsmin = 0;
        end
        
        for Rs = Rsmin:(Rsmax-Rsmin)/(noChar-1):Rsmax
            i = i + 1;
            c = colorstring{i};
 
            displayName = sprintf('Series resistance %.2f ohm', Rs + Vt / handles.pvArrayModel.PVArray.ModuleDatasheet.Isc);
            handles.pvArrayModel.Rs = Rs;
            handles.pvArrayModel.calculateTCDependentParameters();
            handles.pvArrayModel.simulatePIVCurve(9000);
            handles.pvArrayModel.plot(handles.axesIV,handles.axesPV,c, displayName);
            
            if (get(handles.chkExternalPlot,'Value') == 1)
                handles.pvArrayModel.plot(iv,pv,c,displayName);
            end         
        end      
    case 4 %Effects of shadow area
        S = 100 - str2double(get(handles.txtSforSAvariable,'String'));
        SAmax = str2double(get(handles.txtSAmax,'String'));
        SAmin = str2double(get(handles.txtSAmin,'String'));
        for SA = SAmin:(SAmax-SAmin)/(noChar-1):SAmax
            i = i + 1;
            c = colorstring{i};
            handles.pvArrayModel.S = S / 100;
            handles.pvArrayModel.SA = SA / 100;
            displayName = sprintf('Shadow area %.0f %%', SA);
            
            handles.pvArrayModel.calculateTCDependentParameters();
            handles.pvArrayModel.simulatePIVCurve(9000);
            handles.pvArrayModel.plot(handles.axesIV,handles.axesPV,c, displayName);

            if (get(handles.chkExternalPlot,'Value') == 1)
                handles.pvArrayModel.plot(iv,pv,c,displayName);
            end          
        end        
    case 5 %Effects of shadow intensity
        SA = str2double(get(handles.txtSAforSvariable,'String'));
        Smax = str2double(get(handles.txtSmax,'String'));
        Smin = str2double(get(handles.txtSmin,'String'));
        for S = Smin:(Smax-Smin)/(noChar-1):Smax
            i = i + 1;
            c = colorstring{i};
            handles.pvArrayModel.S = 1 - S / 100;
            handles.pvArrayModel.SA = SA / 100;
            displayName = sprintf('Shadow intensity %.0f %%', S);
            
            handles.pvArrayModel.calculateTCDependentParameters();
            handles.pvArrayModel.simulatePIVCurve(9000);
            handles.pvArrayModel.plot(handles.axesIV,handles.axesPV,c, displayName);

            if (get(handles.chkExternalPlot,'Value') == 1)
                handles.pvArrayModel.plot(iv,pv,c,displayName);
            end           
        end  
end
format('short');
legend(handles.axesIV,'Show','Location','Best');
legend(handles.axesPV,'Show','Location','Best');
if (get(handles.chkExternalPlot,'Value') == 1)
    legend(iv,'Show','Location','Best');
    legend(pv,'Show','Location','Best');
    title(iv, 'I(V) Characteristic');
    title(pv, 'P(V) Characteristic');
end


% --- Executes on selection change in cmbNoCharacteristics.
function cmbNoCharacteristics_Callback(hObject, eventdata, handles)
% hObject    handle to cmbNoCharacteristics (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns cmbNoCharacteristics contents as cell array
%        contents{get(hObject,'Value')} returns selected item from cmbNoCharacteristics


% --- Executes during object creation, after setting all properties.
function cmbNoCharacteristics_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cmbNoCharacteristics (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in chkExternalPlot.
function chkExternalPlot_Callback(hObject, eventdata, handles)
% hObject    handle to chkExternalPlot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of chkExternalPlot



function txtArrayVoc_Callback(hObject, eventdata, handles)
% hObject    handle to txtArrayVoc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtArrayVoc as text
%        str2double(get(hObject,'String')) returns contents of txtArrayVoc as a double


% --- Executes during object creation, after setting all properties.
function txtArrayVoc_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtArrayVoc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtArrayIsc_Callback(hObject, eventdata, handles)
% hObject    handle to txtArrayIsc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtArrayIsc as text
%        str2double(get(hObject,'String')) returns contents of txtArrayIsc as a double


% --- Executes during object creation, after setting all properties.
function txtArrayIsc_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtArrayIsc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtArrayRs_Callback(hObject, eventdata, handles)
% hObject    handle to txtArrayRs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtArrayRs as text
%        str2double(get(hObject,'String')) returns contents of txtArrayRs as a double


% --- Executes during object creation, after setting all properties.
function txtArrayRs_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtArrayRs (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtArrayPmpp_Callback(hObject, eventdata, handles)
% hObject    handle to txtArrayPmpp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtArrayPmpp as text
%        str2double(get(hObject,'String')) returns contents of txtArrayPmpp as a double


% --- Executes during object creation, after setting all properties.
function txtArrayPmpp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtArrayPmpp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtArrayVmpp_Callback(hObject, eventdata, handles)
% hObject    handle to txtArrayVmpp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtArrayVmpp as text
%        str2double(get(hObject,'String')) returns contents of txtArrayVmpp as a double


% --- Executes during object creation, after setting all properties.
function txtArrayVmpp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtArrayVmpp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtArrayFF_Callback(hObject, eventdata, handles)
% hObject    handle to txtArrayFF (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of txtArrayFF as text
%        str2double(get(hObject,'String')) returns contents of txtArrayFF as a double


% --- Executes during object creation, after setting all properties.
function txtArrayFF_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtArrayFF (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function txtArrayImpp_Callback(hObject, eventdata, handles)
% hObject    handle to text3333 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of text3333 as text
%        str2double(get(hObject,'String')) returns contents of text3333 as a double



% --- Executes during object creation, after setting all properties.
function txtArrayImpp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to txtArrayImpp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
