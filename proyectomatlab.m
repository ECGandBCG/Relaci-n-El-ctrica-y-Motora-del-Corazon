clc; clear; close all;

% --- Seleccionar archivo .txt ---
[archivo, ruta] = uigetfile('*.txt','Selecciona el archivo de señal');
datos = load(fullfile(ruta, archivo));

% --- Configurar frecuencia de muestreo ---
fs = 300;   % Cambiar a 100 o 500 según el archivo usado

% --- Crear vector de tiempo ---
t = (0:length(datos)-1)/fs;

% --- Graficar señal original ---
figure;
plot(t, datos);
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal fisiológica sin filtrar');
grid on;
% --- Filtro pasa banda para señales fisiológicas ---
[b, a] = butter(4, [0.5 15]/(fs/2), 'bandpass');
senal_filtrada = filtfilt(b, a, datos);

% --- Gráfica de la señal filtrada ---
figure;
plot(t, senal_filtrada);
xlabel('Tiempo (s)');
ylabel('Amplitud filtrada');
title('Señal filtrada (0.5 – 15 Hz)');
grid on;
% --- Detección de picos ---
[~, locs] = findpeaks(senal_filtrada, ...
    'MinPeakHeight', mean(senal_filtrada)+std(senal_filtrada), ...
    'MinPeakDistance', fs*0.4);

% --- Cálculo de BPM ---
bpm = (length(locs) / (length(datos)/fs)) * 60;

disp(['Frecuencia cardiaca estimada: ', num2str(bpm), ' BPM']);
figure;
plot(t, senal_filtrada); hold on;
plot(t(locs), senal_filtrada(locs), 'ro', 'MarkerSize', 8);
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Detección de picos en la señal');
grid on;
