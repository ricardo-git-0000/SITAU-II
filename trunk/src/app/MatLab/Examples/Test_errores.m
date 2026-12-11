addpath('..\Toolbox_sitau2\'); % Carga los wrappers MATLAB.

result = OpenSys('..\Toolbox_sitau2\BIN_256\', ...
    '192.168.2.10', 55902, 50460, 0, true); % GE simulado, sin hardware.

if result < 0 % Detiene la prueba si no se pudo abrir el sistema.
    fprintf(2, 'Error al abrir: %s\n', ST2_ErrorText(result));
else
    missingFile = [tempname '.xml']; % Genera una ruta a un archivo inexistente.
    result = ST2_LoadXMLFileConfig(missingFile); % Provoca un error real de la DLL.

    if result < 0 % Imprime el código y la descripción antes de descargar la DLL.
        fprintf(2, 'Error provocado: %s\n', ST2_ErrorText(result));
    else
        fprintf(2, 'Resultado inesperado: no se ha rechazado el archivo.\n');
    end

    disp('MATLAB sigue ejecutando después del error.'); % Confirma que recuperamos el control.
    CloseSys(); % Cierra la biblioteca y libera recursos.
    disp('MATLAB sigue abierto después de CloseSys.'); % Comprueba también el cierre.
end