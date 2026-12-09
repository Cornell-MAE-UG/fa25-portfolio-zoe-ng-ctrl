% MAE 3270 torque wrench. Run this script and edit the inputs below.
% Units: in, lbf, psi, psi*sqrt(in), lb/in^3, USD/lb.
clear
T = 600;
a = 0.04;
Y = 1.12;
baseline = struct('name',"M42 steel (assignment values)", ...
    'L',16,'h',0.45,'b',0.50,'E',32e6,'nu',0.29, ...
    'strength',370e3,'KIC',15e3,'fatigue',150e3,'rho',0.29,'price',6);
% Source: Granta EduPack Level 3, Maraging steel, 250, maraged at 482 C.
% Yield, KIC and fatigue are lower bounds. The modeled fatigue amplitude
% range is 120-154 ksi at 1e5 cycles, R = -1. Price is the range midpoint.
% UTS: 245 ksi. Elongation: 5-6%. Machining speed: 10 sfm.
% Recyclable: yes. Functional recycling: no. Recycled supply fraction: 40%.
% Corrosion resistance: acceptable in freshwater, limited use in saltwater.
candidate = struct('name',"Maraging steel, 250, maraged at 482 C", ...
    'L',28,'h',0.45,'b',0.60,'E',27.3e6,'nu',0.3165, ...
    'strength',238e3,'KIC',109e3,'fatigue',120e3,'rho',0.286,'price',16.40);
driveSide = 0.375;
driveHeight = 0.500;
rearOverhang = 0.300;
% Optional converged FEM results for the improved design. Use global peaks.
% For proportional reversal, fatigueEq may be set to the von Mises peak
% as a first-pass equivalent alternating stress for a ductile alloy.
fem = struct('delta',NaN,'normal',NaN,'strengthStress',NaN, ...
    'fatigueEq',NaN,'crackOpening',NaN,'volume',NaN);

for d = [baseline candidate]
    assert(all([d.L d.h d.b d.E] > 0), 'Dimensions and E must be positive.')
    I = d.b*d.h^3/12;
    F = T/d.L;
    sigma = T*(d.h/2)/I;
    delta = F*d.L^3/(3*d.E*I);
    K = Y*sigma*sqrt(pi*a);
    lb = d.rho*d.L*d.h*d.b;
    fprintf('\n%s\n',d.name)
    fprintf('F = %.4f lbf, I = %.7f in^4\n',F,I)
    fprintf('Nominal stress = %.3f ksi, K = %.3f ksi sqrt(in)\n',sigma/1e3,K/1e3)
    fprintf('Load-point deflection = %.4f in, sensitivity = %.6f in/(in-lbf)\n',delta,delta/T)
    reportChecks(delta,sigma,sigma,K,d)
    fprintf('Handle-only estimate: %.3f lb, $%.2f\n',lb,lb*d.price)
end

% Independent rough drive check: Saint-Venant torsion of a square shaft.
% This omits junction, short-drive and clamp effects.
tau = T/(0.208*driveSide^3);
driveEquivalent = sqrt(3)*tau;
fprintf('\nSquare-drive torsion screen\n')
fprintf('Shear = %.2f ksi, von Mises = %.2f ksi\n',tau/1e3,driveEquivalent/1e3)
fprintf('Yield SF = %.2f, mode-I fracture SF = %.2f\n', ...
    candidate.strength/driveEquivalent,candidate.KIC/(Y*tau*sqrt(pi*a)))
fprintf('Equivalent-stress fatigue SF = %.2f (target 1.50)\n',candidate.fatigue/driveEquivalent)
fprintf('Fatigue amplitude needed for SF 1.5 = %.2f ksi\n',1.5*driveEquivalent/1e3)
fprintf('Allowable equivalent alternating stress = %.2f ksi\n',candidate.fatigue/1.5e3)

% Estimate the handle with rear overhang and square drive before the fillet.
nominalVolume = (candidate.L+rearOverhang)*candidate.b*candidate.h + driveSide^2*driveHeight;
nominalWeight = nominalVolume*candidate.rho;
fprintf('Unfilleted blank: %.3f in^3, %.3f lb, $%.2f\n', ...
    nominalVolume,nominalWeight,nominalWeight*candidate.price)

fprintf('\nImproved FEM checks (optional inputs)\n')
fprintf('Peak normal stress = %.3f ksi\n',fem.normal/1e3)
reportChecks(fem.delta,fem.strengthStress,fem.fatigueEq, ...
    Y*fem.crackOpening*sqrt(pi*a),candidate)
fprintf('CAD-based mass = %.3f lb, material cost = $%.2f\n', ...
    fem.volume*candidate.rho,fem.volume*candidate.rho*candidate.price)

function reportChecks(delta,strengthStress,fatigueStress,K,d)
    values = [delta, d.strength/strengthStress, d.KIC/K, d.fatigue/fatigueStress];
    targets = [1,2,2,1.5];
    labels = ["Deflection (in)","Strength SF","Fracture SF","Fatigue SF"];
    for i = 1:numel(values)
        if isnan(values(i))
            status = "PENDING";
        elseif values(i) >= targets(i)
            status = "PASS";
        else
            status = "FAIL";
        end
        fprintf('%s = %.3f (target %.2f) %s\n',labels(i),values(i),targets(i),status)
    end
end
