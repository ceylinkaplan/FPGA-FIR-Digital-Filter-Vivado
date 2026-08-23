%% CMOS Inverter VTC and Current Analysis
clear; clc; close all;

% =========================================================================
% STEP 1: IMPORT DATA (Using Synthetic Data for Demonstration)
% =========================================================================
VDD = 5; % Operating voltage

% To use real SPICE data, comment out the next 4 lines and load your file:
% data = readmatrix('spice_export.csv'); 
% Vi = data(:,1)'; Vo = data(:,2)'; Idd = data(:,3)';
Vi = linspace(0, VDD, 1000); 
k = 4; Vm_ideal = 2.5; 
Vo = VDD ./ (1 + exp(k * (Vi - Vm_ideal))); % Simulated VTC curve
Idd = 1e-3 * exp(-((Vi - Vm_ideal).^2) / 0.2); % Simulated Short-Circuit Current

% =========================================================================
% STEP 2: CALCULATE DERIVATIVE
% =========================================================================
% Use the diff() command to find dVo / dVi
dVo_dVi = diff(Vo) ./ diff(Vi);
Vi_deriv = Vi(1:end-1); % Adjust length of X-axis array for the derivative

% =========================================================================
% STEP 3: EXTRACT CRITICAL PARAMETERS
% =========================================================================
% 1. VOH and VOL
VOH = max(Vo);
VOL = min(Vo);

% 2. VIL and VIH (Where derivative crosses -1)
% Find the first index where slope drops below -1
idx_VIL = find(dVo_dVi <= -1, 1, 'first'); 
VIL = Vi_deriv(idx_VIL);

% Find the last index where slope stays below -1 before rising again
idx_VIH = find(dVo_dVi <= -1, 1, 'last'); 
VIH = Vi_deriv(idx_VIH);

% 3. Midpoint Voltage VM (Where Vi = Vo)
% Find the index where the absolute difference between Vi and Vo is closest to 0
[~, idx_VM] = min(abs(Vi - Vo));
VM = Vi(idx_VM);

% 4. Noise Margins
NMH = VOH - VIH;
NML = VIL - VOL;

% --- Print Results to Command Window ---
fprintf('--- INVERTER CHARACTERISTICS ---\n');
fprintf('VOH = %.3f V\n', VOH);
fprintf('VOL = %.3f V\n', VOL);
fprintf('VIL = %.3f V\n', VIL);
fprintf('VIH = %.3f V\n', VIH);
fprintf('VM  = %.3f V\n', VM);
fprintf('High Noise Margin (NMH) = %.3f V\n', NMH);
fprintf('Low Noise Margin  (NML) = %.3f V\n', NML);

% =========================================================================
% STEP 4: PLOTTING
% =========================================================================
figure('Name', 'CMOS Inverter Analysis', 'Position', [100, 100, 1200, 500]);

% --- Plot 1: VTC and Midpoint ---
subplot(1,3,1);
plot(Vi, Vo, 'b-', 'LineWidth', 2); hold on;
plot(Vi, Vi, 'k--', 'LineWidth', 1.5); % Vi = Vo line

% Mark critical points
plot(VIL, Vo(idx_VIL), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
plot(VIH, Vo(idx_VIH), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
plot(VM, VM, 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g');

% Annotate points
text(VIL+0.2, Vo(idx_VIL), 'V_{IL}', 'FontSize', 12, 'Color', 'r');
text(VIH+0.2, Vo(idx_VIH), 'V_{IH}', 'FontSize', 12, 'Color', 'r');
text(VM-0.5, VM+0.5, 'V_M', 'FontSize', 12, 'Color', 'g');

title('Voltage Transfer Characteristic (VTC)');
xlabel('Input Voltage V_I (V)');
ylabel('Output Voltage V_O (V)');
grid on; legend('VTC', 'V_I = V_O', 'Location', 'best');

% --- Plot 2: Derivative ---
subplot(1,3,2);
plot(Vi_deriv, dVo_dVi, 'm-', 'LineWidth', 2); hold on;
yline(-1, 'r--', 'Slope = -1', 'LineWidth', 1.5, 'LabelHorizontalAlignment', 'left');

% Mark derivative crossing points
plot(VIL, -1, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
plot(VIH, -1, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

title('Derivative (\partialV_O / \partialV_I)');
xlabel('Input Voltage V_I (V)');
ylabel('Slope (V/V)');
ylim([-max(abs(dVo_dVi))*1.1, 1]);
grid on;

% --- Plot 3: Supply Current (Idd) vs Vi ---
subplot(1,3,3);
plot(Vi, Idd * 1000, 'k-', 'LineWidth', 2); % Convert A to mA for plotting
hold on;
xline(VM, 'g--', 'V_M', 'LineWidth', 1.5); % Show where current peaks

title('Supply Current (I_{DD}) vs Input Voltage');
xlabel('Input Voltage V_I (V)');
ylabel('Supply Current I_{DD} (mA)');
grid on;

sgtitle('CMOS Inverter Assignment Results', 'FontSize', 16, 'FontWeight', 'bold');