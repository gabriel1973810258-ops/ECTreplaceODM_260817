close all
clc
clear all
%
% MetalAir7Electrode8.m
%
% Model exported on Aug 12 2026, 13:44 by COMSOL 6.2.0.290.

import com.comsol.model.*
import com.comsol.model.util.*

model = ModelUtil.create('Model');

model.modelPath(['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mph']);

model.label('EmptyElectrode8.mph');

model.component.create('comp1', true);

model.component('comp1').geom.create('geom1', 2);

model.component('comp1').mesh.create('mesh1');

model.component('comp1').geom('geom1').create('imp1', 'Import');
model.component('comp1').geom('geom1').feature('imp1').set('type', 'native');
model.component('comp1').geom('geom1').feature('imp1').set('filename', ['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mphbin\Electrode8Model.mphbin']);
model.component('comp1').geom('geom1').create('c1', 'Circle');
model.component('comp1').geom('geom1').feature('c1').set('pos', [0.3 0.3]);
model.component('comp1').geom('geom1').feature('c1').set('r', 0.05);
model.component('comp1').geom('geom1').create('c2', 'Circle');
model.component('comp1').geom('geom1').feature('c2').set('pos', [0.3 -0.3]);
model.component('comp1').geom('geom1').feature('c2').set('r', 0.05);
model.component('comp1').geom('geom1').run;

model.component('comp1').selection.create('sel1', 'Explicit');
model.component('comp1').selection('sel1').geom('geom1', 1);
model.component('comp1').selection('sel1').set([19]);
model.component('comp1').selection.create('sel2', 'Explicit');
model.component('comp1').selection('sel2').geom('geom1', 1);
model.component('comp1').selection('sel2').set([13]);
model.component('comp1').selection.create('sel3', 'Explicit');
model.component('comp1').selection('sel3').geom('geom1', 1);
model.component('comp1').selection('sel3').set([7]);
model.component('comp1').selection.create('sel4', 'Explicit');
model.component('comp1').selection('sel4').geom('geom1', 1);
model.component('comp1').selection('sel4').set([1]);
model.component('comp1').selection.create('sel5', 'Explicit');
model.component('comp1').selection('sel5').geom('geom1', 1);
model.component('comp1').selection('sel5').set([5]);
model.component('comp1').selection.create('sel6', 'Explicit');
model.component('comp1').selection('sel6').geom('geom1', 1);
model.component('comp1').selection('sel6').set([11]);
model.component('comp1').selection.create('sel7', 'Explicit');
model.component('comp1').selection('sel7').geom('geom1', 1);
model.component('comp1').selection('sel7').set([18]);
model.component('comp1').selection.create('sel8', 'Explicit');
model.component('comp1').selection('sel8').geom('geom1', 1);
model.component('comp1').selection('sel8').set([24]);
model.component('comp1').selection.create('sel9', 'Explicit');
model.component('comp1').selection('sel9').geom('geom1', 1);
model.component('comp1').selection('sel9').set([1 5 7 11 13 18 19 24]);

model.component('comp1').material.create('Electrode', 'Common');
model.component('comp1').material.create('Area', 'Common');
model.component('comp1').material.create('FOD', 'Common');
model.component('comp1').material.create('mat1', 'Common');
model.component('comp1').material('Electrode').selection.set([1 2 3 4 5 6 7 8]);
model.component('comp1').material('Area').selection.set([9]);
model.component('comp1').material('FOD').selection.set([10 11]);
model.component('comp1').material('mat1').selection.set([11]);

model.component('comp1').physics.create('es', 'Electrostatics', 'geom1');
model.component('comp1').physics('es').create('gnd1', 'Ground', 1);
model.component('comp1').physics('es').feature('gnd1').selection.named('sel9');
model.component('comp1').physics('es').create('pot1', 'ElectricPotential', 1);
model.component('comp1').physics('es').feature('pot1').selection.named('sel1');

model.component('comp1').view('view1').axis.set('xmin', -1.2351818084716797);
model.component('comp1').view('view1').axis.set('xmax', 1.2351818084716797);
model.component('comp1').view('view1').axis.set('ymin', -1.442724585533142);
model.component('comp1').view('view1').axis.set('ymax', 1.442724585533142);

model.component('comp1').material('Electrode').label('Metal');
model.component('comp1').material('Electrode').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('Area').label('Oil');
model.component('comp1').material('Area').propertyGroup('def').set('relpermittivity', {'2.2' '0' '0' '0' '2.2' '0' '0' '0' '2.2'});
model.component('comp1').material('FOD').label('MultiMetal');
model.component('comp1').material('FOD').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('mat1').label('Air');
model.component('comp1').material('mat1').propertyGroup('def').set('relpermittivity', {'1' '0' '0' '0' '1' '0' '0' '0' '1'});

model.component('comp1').physics('es').feature('pot1').set('V0', 1);

model.study.create('std1');
model.study('std1').create('stat', 'Stationary');

model.sol.create('sol1');
model.sol('sol1').study('std1');
model.sol('sol1').attach('std1');
model.sol('sol1').create('st1', 'StudyStep');
model.sol('sol1').create('v1', 'Variables');
model.sol('sol1').create('s1', 'Stationary');
model.sol('sol1').feature('s1').create('fc1', 'FullyCoupled');
model.sol('sol1').feature('s1').feature.remove('fcDef');

% model.result.create('pg1', 'PlotGroup2D');
% model.result.create('pg2', 'PlotGroup2D');
% model.result('pg1').create('surf1', 'Surface');
% model.result('pg1').create('str1', 'Streamline');
% model.result('pg1').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 49 50 51 52 53 54 55 56]);
% model.result('pg1').feature('str1').create('col1', 'Color');
% model.result('pg1').feature('str1').create('filt1', 'Filter');
% model.result('pg1').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');
% model.result('pg2').create('surf1', 'Surface');
% model.result('pg2').create('str1', 'Streamline');
% model.result('pg2').feature('surf1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 49 50 51 52 53 54 55 56]);
% model.result('pg2').feature('str1').create('col1', 'Color');
% model.result('pg2').feature('str1').create('filt1', 'Filter');
% model.result('pg2').feature('str1').feature('col1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');

model.sol('sol1').attach('std1');
model.sol('sol1').feature('st1').label([native2unicode(hex2dec({'7f' '16'}), 'unicode')  native2unicode(hex2dec({'8b' 'd1'}), 'unicode')  native2unicode(hex2dec({'65' 'b9'}), 'unicode')  native2unicode(hex2dec({'7a' '0b'}), 'unicode') ': ' native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode') ]);
model.sol('sol1').feature('v1').label([native2unicode(hex2dec({'56' 'e0'}), 'unicode')  native2unicode(hex2dec({'53' 'd8'}), 'unicode')  native2unicode(hex2dec({'91' 'cf'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').label([native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode')  native2unicode(hex2dec({'6c' '42'}), 'unicode')  native2unicode(hex2dec({'89' 'e3'}), 'unicode')  native2unicode(hex2dec({'56' '68'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').feature('dDef').label([native2unicode(hex2dec({'76' 'f4'}), 'unicode')  native2unicode(hex2dec({'63' 'a5'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('aDef').label([native2unicode(hex2dec({'9a' 'd8'}), 'unicode')  native2unicode(hex2dec({'7e' 'a7'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('fc1').label([native2unicode(hex2dec({'51' '68'}), 'unicode')  native2unicode(hex2dec({'80' '26'}), 'unicode')  native2unicode(hex2dec({'54' '08'}), 'unicode') ' 1.1']);
model.sol('sol1').runAll;

%% 求解空场电荷量(单电极电压激励)
N=8;
model.mesh('mesh1').getNumElem()
for i=1:N
    model.physics('es').feature('gnd1').selection.named('sel9'); %令所有电极接地
    model.component('comp1').physics('es').feature('pot1').selection.named(strcat('sel',num2str(i)));   %将电压分配给sel
    model.component('comp1').physics('es').feature('pot1').set('V0', 1);  %设置电压值

    % model.component('comp1').physics('es').feature(strcat('pot',num2str(i))).set('V0', 1);
    model.sol('sol1').runAll;
    fprintf('空场情况-当前完成第%d个电极的单电压激励\n',i);
    for j=1:N
        q_measure(j,i) = mphint2(model, 'es.nD', 'line', 'selection', strcat('sel', num2str(j)));%得到表面电荷密度（c/m^2）
    end
end

%% 弹窗并保存
% save Water2Electrode16.mat q_measure;
save('D:\桌面\Oil Debris Monitor\mat\MetalAir7Electrode8.mat','q_measure');
% 在代码最后添加弹窗提醒
msgbox('代码运行完成！', '完成提示', 'help');
close all
clc
clear all
%
% MetalAir7Electrode16.m
%
% Model exported on Aug 12 2026, 13:54 by COMSOL 6.2.0.290.

import com.comsol.model.*
import com.comsol.model.util.*

model = ModelUtil.create('Model');

model.modelPath(['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mph']);

model.label('EmptyElectrode16.mph');

model.component.create('comp1', true);

model.component('comp1').geom.create('geom1', 2);

model.component('comp1').mesh.create('mesh1');

model.component('comp1').geom('geom1').create('imp1', 'Import');
model.component('comp1').geom('geom1').feature('imp1').set('type', 'native');
model.component('comp1').geom('geom1').feature('imp1').set('filename', ['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mphbin\Electrode16Model.mphbin']);
model.component('comp1').geom('geom1').create('c1', 'Circle');
model.component('comp1').geom('geom1').feature('c1').set('pos', [0.3 0.3]);
model.component('comp1').geom('geom1').feature('c1').set('r', 0.05);
model.component('comp1').geom('geom1').create('c2', 'Circle');
model.component('comp1').geom('geom1').feature('c2').set('pos', [0.3 -0.3]);
model.component('comp1').geom('geom1').feature('c2').set('r', 0.05);
model.component('comp1').geom('geom1').run;

model.component('comp1').selection.create('sel1', 'Explicit');
model.component('comp1').selection('sel1').geom('geom1', 1);
model.component('comp1').selection('sel1').set([43]);
model.component('comp1').selection.create('sel2', 'Explicit');
model.component('comp1').selection('sel2').geom('geom1', 1);
model.component('comp1').selection('sel2').set([37]);
model.component('comp1').selection.create('sel3', 'Explicit');
model.component('comp1').selection('sel3').geom('geom1', 1);
model.component('comp1').selection('sel3').set([31]);
model.component('comp1').selection.create('sel4', 'Explicit');
model.component('comp1').selection('sel4').geom('geom1', 1);
model.component('comp1').selection('sel4').set([25]);
model.component('comp1').selection.create('sel5', 'Explicit');
model.component('comp1').selection('sel5').geom('geom1', 1);
model.component('comp1').selection('sel5').set([19]);
model.component('comp1').selection.create('sel6', 'Explicit');
model.component('comp1').selection('sel6').geom('geom1', 1);
model.component('comp1').selection('sel6').set([13]);
model.component('comp1').selection.create('sel7', 'Explicit');
model.component('comp1').selection('sel7').geom('geom1', 1);
model.component('comp1').selection('sel7').set([7]);
model.component('comp1').selection.create('sel8', 'Explicit');
model.component('comp1').selection('sel8').geom('geom1', 1);
model.component('comp1').selection('sel8').set([1]);
model.component('comp1').selection.create('sel9', 'Explicit');
model.component('comp1').selection('sel9').geom('geom1', 1);
model.component('comp1').selection('sel9').set([5]);
model.component('comp1').selection.create('sel10', 'Explicit');
model.component('comp1').selection('sel10').geom('geom1', 1);
model.component('comp1').selection('sel10').set([11]);
model.component('comp1').selection.create('sel11', 'Explicit');
model.component('comp1').selection('sel11').geom('geom1', 1);
model.component('comp1').selection('sel11').set([17]);
model.component('comp1').selection.create('sel12', 'Explicit');
model.component('comp1').selection('sel12').geom('geom1', 1);
model.component('comp1').selection('sel12').set([23]);
model.component('comp1').selection.create('sel13', 'Explicit');
model.component('comp1').selection('sel13').geom('geom1', 1);
model.component('comp1').selection('sel13').set([30]);
model.component('comp1').selection.create('sel14', 'Explicit');
model.component('comp1').selection('sel14').geom('geom1', 1);
model.component('comp1').selection('sel14').set([36]);
model.component('comp1').selection.create('sel15', 'Explicit');
model.component('comp1').selection('sel15').geom('geom1', 1);
model.component('comp1').selection('sel15').set([42]);
model.component('comp1').selection.create('sel16', 'Explicit');
model.component('comp1').selection('sel16').geom('geom1', 1);
model.component('comp1').selection('sel16').set([48]);
model.component('comp1').selection.create('sel17', 'Explicit');
model.component('comp1').selection('sel17').geom('geom1', 1);
model.component('comp1').selection('sel17').set([1 5 7 11 13 17 19 23 25 30 31 36 37 42 43 48]);

model.component('comp1').material.create('Electrode', 'Common');
model.component('comp1').material.create('Area', 'Common');
model.component('comp1').material.create('mat1', 'Common');
model.component('comp1').material.create('mat2', 'Common');
model.component('comp1').material('Electrode').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16]);
model.component('comp1').material('Area').selection.set([17]);
model.component('comp1').material('mat1').selection.set([18]);
model.component('comp1').material('mat2').selection.set([19]);

model.component('comp1').physics.create('es', 'Electrostatics', 'geom1');
model.component('comp1').physics('es').create('gnd1', 'Ground', 1);
model.component('comp1').physics('es').feature('gnd1').selection.named('sel17');
model.component('comp1').physics('es').create('pot1', 'ElectricPotential', 1);
model.component('comp1').physics('es').feature('pot1').selection.named('sel1');

model.component('comp1').view('view1').axis.set('xmin', -1.648620367050171);
model.component('comp1').view('view1').axis.set('xmax', 1.648620367050171);
model.component('comp1').view('view1').axis.set('ymin', -1.9256316423416138);
model.component('comp1').view('view1').axis.set('ymax', 1.9256316423416138);

model.component('comp1').material('Electrode').label('Metal');
model.component('comp1').material('Electrode').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('Area').label('Oil');
model.component('comp1').material('Area').propertyGroup('def').set('relpermittivity', {'2.2' '0' '0' '0' '2.2' '0' '0' '0' '2.2'});
model.component('comp1').material('mat1').label('Multimetal');
model.component('comp1').material('mat1').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('mat2').label('Air');
model.component('comp1').material('mat2').propertyGroup('def').set('relpermittivity', {'1' '0' '0' '0' '1' '0' '0' '0' '1'});

model.component('comp1').physics('es').feature('pot1').set('V0', 1);

model.study.create('std1');
model.study('std1').create('stat', 'Stationary');

model.sol.create('sol1');
model.sol('sol1').study('std1');
model.sol('sol1').attach('std1');
model.sol('sol1').create('st1', 'StudyStep');
model.sol('sol1').create('v1', 'Variables');
model.sol('sol1').create('s1', 'Stationary');
model.sol('sol1').feature('s1').create('fc1', 'FullyCoupled');
model.sol('sol1').feature('s1').feature.remove('fcDef');

% model.result.create('pg1', 'PlotGroup2D');
% model.result.create('pg2', 'PlotGroup2D');
% model.result('pg1').create('surf1', 'Surface');
% model.result('pg1').create('str1', 'Streamline');
% model.result('pg1').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 81 82 87 88 89 90 91 92 93 94 95 96 97 98 99 100 101 102 103 104]);
% model.result('pg1').feature('str1').create('col1', 'Color');
% model.result('pg1').feature('str1').create('filt1', 'Filter');
% model.result('pg1').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');
% model.result('pg2').create('surf1', 'Surface');
% model.result('pg2').create('str1', 'Streamline');
% model.result('pg2').feature('surf1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 81 82 87 88 89 90 91 92 93 94 95 96 97 98 99 100 101 102 103 104]);
% model.result('pg2').feature('str1').create('col1', 'Color');
% model.result('pg2').feature('str1').create('filt1', 'Filter');
% model.result('pg2').feature('str1').feature('col1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');

model.sol('sol1').attach('std1');
model.sol('sol1').feature('st1').label([native2unicode(hex2dec({'7f' '16'}), 'unicode')  native2unicode(hex2dec({'8b' 'd1'}), 'unicode')  native2unicode(hex2dec({'65' 'b9'}), 'unicode')  native2unicode(hex2dec({'7a' '0b'}), 'unicode') ': ' native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode') ]);
model.sol('sol1').feature('v1').label([native2unicode(hex2dec({'56' 'e0'}), 'unicode')  native2unicode(hex2dec({'53' 'd8'}), 'unicode')  native2unicode(hex2dec({'91' 'cf'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').label([native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode')  native2unicode(hex2dec({'6c' '42'}), 'unicode')  native2unicode(hex2dec({'89' 'e3'}), 'unicode')  native2unicode(hex2dec({'56' '68'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').feature('dDef').label([native2unicode(hex2dec({'76' 'f4'}), 'unicode')  native2unicode(hex2dec({'63' 'a5'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('aDef').label([native2unicode(hex2dec({'9a' 'd8'}), 'unicode')  native2unicode(hex2dec({'7e' 'a7'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('fc1').label([native2unicode(hex2dec({'51' '68'}), 'unicode')  native2unicode(hex2dec({'80' '26'}), 'unicode')  native2unicode(hex2dec({'54' '08'}), 'unicode') ' 1.1']);
model.sol('sol1').runAll;

%% 求解空场电荷量(单电极电压激励)
N=16;
model.mesh('mesh1').getNumElem()
for i=1:N
    model.physics('es').feature('gnd1').selection.named('sel17'); %令所有电极接地
    model.component('comp1').physics('es').feature('pot1').selection.named(strcat('sel',num2str(i)));   %将电压分配给sel
    model.component('comp1').physics('es').feature('pot1').set('V0', 1);  %设置电压值

    % model.component('comp1').physics('es').feature(strcat('pot',num2str(i))).set('V0', 1);
    model.sol('sol1').runAll;
    fprintf('空场情况-当前完成第%d个电极的单电压激励\n',i);
    for j=1:N
        q_measure(j,i) = mphint2(model, 'es.nD', 'line', 'selection', strcat('sel', num2str(j)));%得到表面电荷密度（c/m^2）
    end
end

%% 弹窗并保存
% save Water2Electrode16.mat q_measure;
save('D:\桌面\Oil Debris Monitor\mat\MetalAir7Electrode16.mat','q_measure');
% 在代码最后添加弹窗提醒
msgbox('代码运行完成！', '完成提示', 'help');close all
clc
clear all
%
% MetalWater6Electrode8.m
%
% Model exported on Aug 12 2026, 13:42 by COMSOL 6.2.0.290.

import com.comsol.model.*
import com.comsol.model.util.*

model = ModelUtil.create('Model');

model.modelPath(['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mph']);

model.label('EmptyElectrode8.mph');

model.component.create('comp1', true);

model.component('comp1').geom.create('geom1', 2);

model.component('comp1').mesh.create('mesh1');

model.component('comp1').geom('geom1').create('imp1', 'Import');
model.component('comp1').geom('geom1').feature('imp1').set('type', 'native');
model.component('comp1').geom('geom1').feature('imp1').set('filename', ['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mphbin\Electrode8Model.mphbin']);
model.component('comp1').geom('geom1').create('c1', 'Circle');
model.component('comp1').geom('geom1').feature('c1').set('pos', [0.3 0.3]);
model.component('comp1').geom('geom1').feature('c1').set('r', 0.05);
model.component('comp1').geom('geom1').create('c2', 'Circle');
model.component('comp1').geom('geom1').feature('c2').set('pos', [0.3 -0.3]);
model.component('comp1').geom('geom1').feature('c2').set('r', 0.05);
model.component('comp1').geom('geom1').run;

model.component('comp1').selection.create('sel1', 'Explicit');
model.component('comp1').selection('sel1').geom('geom1', 1);
model.component('comp1').selection('sel1').set([19]);
model.component('comp1').selection.create('sel2', 'Explicit');
model.component('comp1').selection('sel2').geom('geom1', 1);
model.component('comp1').selection('sel2').set([13]);
model.component('comp1').selection.create('sel3', 'Explicit');
model.component('comp1').selection('sel3').geom('geom1', 1);
model.component('comp1').selection('sel3').set([7]);
model.component('comp1').selection.create('sel4', 'Explicit');
model.component('comp1').selection('sel4').geom('geom1', 1);
model.component('comp1').selection('sel4').set([1]);
model.component('comp1').selection.create('sel5', 'Explicit');
model.component('comp1').selection('sel5').geom('geom1', 1);
model.component('comp1').selection('sel5').set([5]);
model.component('comp1').selection.create('sel6', 'Explicit');
model.component('comp1').selection('sel6').geom('geom1', 1);
model.component('comp1').selection('sel6').set([11]);
model.component('comp1').selection.create('sel7', 'Explicit');
model.component('comp1').selection('sel7').geom('geom1', 1);
model.component('comp1').selection('sel7').set([18]);
model.component('comp1').selection.create('sel8', 'Explicit');
model.component('comp1').selection('sel8').geom('geom1', 1);
model.component('comp1').selection('sel8').set([24]);
model.component('comp1').selection.create('sel9', 'Explicit');
model.component('comp1').selection('sel9').geom('geom1', 1);
model.component('comp1').selection('sel9').set([1 5 7 11 13 18 19 24]);

model.component('comp1').material.create('Electrode', 'Common');
model.component('comp1').material.create('Area', 'Common');
model.component('comp1').material.create('FOD', 'Common');
model.component('comp1').material.create('mat1', 'Common');
model.component('comp1').material('Electrode').selection.set([1 2 3 4 5 6 7 8]);
model.component('comp1').material('Area').selection.set([9]);
model.component('comp1').material('FOD').selection.set([10 11]);
model.component('comp1').material('mat1').selection.set([11]);

model.component('comp1').physics.create('es', 'Electrostatics', 'geom1');
model.component('comp1').physics('es').create('gnd1', 'Ground', 1);
model.component('comp1').physics('es').feature('gnd1').selection.named('sel9');
model.component('comp1').physics('es').create('pot1', 'ElectricPotential', 1);
model.component('comp1').physics('es').feature('pot1').selection.named('sel1');

model.component('comp1').view('view1').axis.set('xmin', -1.2351818084716797);
model.component('comp1').view('view1').axis.set('xmax', 1.2351818084716797);
model.component('comp1').view('view1').axis.set('ymin', -1.442724585533142);
model.component('comp1').view('view1').axis.set('ymax', 1.442724585533142);

model.component('comp1').material('Electrode').label('Metal');
model.component('comp1').material('Electrode').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('Area').label('Oil');
model.component('comp1').material('Area').propertyGroup('def').set('relpermittivity', {'2.2' '0' '0' '0' '2.2' '0' '0' '0' '2.2'});
model.component('comp1').material('FOD').label('MultiMetal');
model.component('comp1').material('FOD').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('mat1').label('Water');
model.component('comp1').material('mat1').propertyGroup('def').set('relpermittivity', {'80' '0' '0' '0' '80' '0' '0' '0' '80'});

model.component('comp1').physics('es').feature('pot1').set('V0', 1);

model.study.create('std1');
model.study('std1').create('stat', 'Stationary');

model.sol.create('sol1');
model.sol('sol1').study('std1');
model.sol('sol1').attach('std1');
model.sol('sol1').create('st1', 'StudyStep');
model.sol('sol1').create('v1', 'Variables');
model.sol('sol1').create('s1', 'Stationary');
model.sol('sol1').feature('s1').create('fc1', 'FullyCoupled');
model.sol('sol1').feature('s1').feature.remove('fcDef');

% model.result.create('pg1', 'PlotGroup2D');
% model.result.create('pg2', 'PlotGroup2D');
% model.result('pg1').create('surf1', 'Surface');
% model.result('pg1').create('str1', 'Streamline');
% model.result('pg1').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 49 50 51 52 53 54 55 56]);
% model.result('pg1').feature('str1').create('col1', 'Color');
% model.result('pg1').feature('str1').create('filt1', 'Filter');
% model.result('pg1').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');
% model.result('pg2').create('surf1', 'Surface');
% model.result('pg2').create('str1', 'Streamline');
% model.result('pg2').feature('surf1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 49 50 51 52 53 54 55 56]);
% model.result('pg2').feature('str1').create('col1', 'Color');
% model.result('pg2').feature('str1').create('filt1', 'Filter');
% model.result('pg2').feature('str1').feature('col1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');

model.sol('sol1').attach('std1');
model.sol('sol1').feature('st1').label([native2unicode(hex2dec({'7f' '16'}), 'unicode')  native2unicode(hex2dec({'8b' 'd1'}), 'unicode')  native2unicode(hex2dec({'65' 'b9'}), 'unicode')  native2unicode(hex2dec({'7a' '0b'}), 'unicode') ': ' native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode') ]);
model.sol('sol1').feature('v1').label([native2unicode(hex2dec({'56' 'e0'}), 'unicode')  native2unicode(hex2dec({'53' 'd8'}), 'unicode')  native2unicode(hex2dec({'91' 'cf'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').label([native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode')  native2unicode(hex2dec({'6c' '42'}), 'unicode')  native2unicode(hex2dec({'89' 'e3'}), 'unicode')  native2unicode(hex2dec({'56' '68'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').feature('dDef').label([native2unicode(hex2dec({'76' 'f4'}), 'unicode')  native2unicode(hex2dec({'63' 'a5'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('aDef').label([native2unicode(hex2dec({'9a' 'd8'}), 'unicode')  native2unicode(hex2dec({'7e' 'a7'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('fc1').label([native2unicode(hex2dec({'51' '68'}), 'unicode')  native2unicode(hex2dec({'80' '26'}), 'unicode')  native2unicode(hex2dec({'54' '08'}), 'unicode') ' 1.1']);
model.sol('sol1').runAll;

%% 求解空场电荷量(单电极电压激励)
N=8;
model.mesh('mesh1').getNumElem()
for i=1:N
    model.physics('es').feature('gnd1').selection.named('sel9'); %令所有电极接地
    model.component('comp1').physics('es').feature('pot1').selection.named(strcat('sel',num2str(i)));   %将电压分配给sel
    model.component('comp1').physics('es').feature('pot1').set('V0', 1);  %设置电压值

    % model.component('comp1').physics('es').feature(strcat('pot',num2str(i))).set('V0', 1);
    model.sol('sol1').runAll;
    fprintf('空场情况-当前完成第%d个电极的单电压激励\n',i);
    for j=1:N
        q_measure(j,i) = mphint2(model, 'es.nD', 'line', 'selection', strcat('sel', num2str(j)));%得到表面电荷密度（c/m^2）
    end
end

%% 弹窗并保存
% save Water2Electrode16.mat q_measure;
save('D:\桌面\Oil Debris Monitor\mat\MetalWater6Electrode8.mat','q_measure');
% 在代码最后添加弹窗提醒
msgbox('代码运行完成！', '完成提示', 'help');close all
clc
clear all
%
% MetalWater6Electrode16.m
%
% Model exported on Aug 12 2026, 13:49 by COMSOL 6.2.0.290.

import com.comsol.model.*
import com.comsol.model.util.*

model = ModelUtil.create('Model');

model.modelPath(['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mph']);

model.label('EmptyElectrode16.mph');

model.component.create('comp1', true);

model.component('comp1').geom.create('geom1', 2);

model.component('comp1').mesh.create('mesh1');

model.component('comp1').geom('geom1').create('imp1', 'Import');
model.component('comp1').geom('geom1').feature('imp1').set('type', 'native');
model.component('comp1').geom('geom1').feature('imp1').set('filename', ['D:\' native2unicode(hex2dec({'68' '4c'}), 'unicode')  native2unicode(hex2dec({'97' '62'}), 'unicode') '\Oil Debris Monitor\mphbin\Electrode16Model.mphbin']);
model.component('comp1').geom('geom1').create('c1', 'Circle');
model.component('comp1').geom('geom1').feature('c1').set('pos', [0.3 0.3]);
model.component('comp1').geom('geom1').feature('c1').set('r', 0.05);
model.component('comp1').geom('geom1').create('c2', 'Circle');
model.component('comp1').geom('geom1').feature('c2').set('pos', [0.3 -0.3]);
model.component('comp1').geom('geom1').feature('c2').set('r', 0.05);
model.component('comp1').geom('geom1').run;

model.component('comp1').selection.create('sel1', 'Explicit');
model.component('comp1').selection('sel1').geom('geom1', 1);
model.component('comp1').selection('sel1').set([43]);
model.component('comp1').selection.create('sel2', 'Explicit');
model.component('comp1').selection('sel2').geom('geom1', 1);
model.component('comp1').selection('sel2').set([37]);
model.component('comp1').selection.create('sel3', 'Explicit');
model.component('comp1').selection('sel3').geom('geom1', 1);
model.component('comp1').selection('sel3').set([31]);
model.component('comp1').selection.create('sel4', 'Explicit');
model.component('comp1').selection('sel4').geom('geom1', 1);
model.component('comp1').selection('sel4').set([25]);
model.component('comp1').selection.create('sel5', 'Explicit');
model.component('comp1').selection('sel5').geom('geom1', 1);
model.component('comp1').selection('sel5').set([19]);
model.component('comp1').selection.create('sel6', 'Explicit');
model.component('comp1').selection('sel6').geom('geom1', 1);
model.component('comp1').selection('sel6').set([13]);
model.component('comp1').selection.create('sel7', 'Explicit');
model.component('comp1').selection('sel7').geom('geom1', 1);
model.component('comp1').selection('sel7').set([7]);
model.component('comp1').selection.create('sel8', 'Explicit');
model.component('comp1').selection('sel8').geom('geom1', 1);
model.component('comp1').selection('sel8').set([1]);
model.component('comp1').selection.create('sel9', 'Explicit');
model.component('comp1').selection('sel9').geom('geom1', 1);
model.component('comp1').selection('sel9').set([5]);
model.component('comp1').selection.create('sel10', 'Explicit');
model.component('comp1').selection('sel10').geom('geom1', 1);
model.component('comp1').selection('sel10').set([11]);
model.component('comp1').selection.create('sel11', 'Explicit');
model.component('comp1').selection('sel11').geom('geom1', 1);
model.component('comp1').selection('sel11').set([17]);
model.component('comp1').selection.create('sel12', 'Explicit');
model.component('comp1').selection('sel12').geom('geom1', 1);
model.component('comp1').selection('sel12').set([23]);
model.component('comp1').selection.create('sel13', 'Explicit');
model.component('comp1').selection('sel13').geom('geom1', 1);
model.component('comp1').selection('sel13').set([30]);
model.component('comp1').selection.create('sel14', 'Explicit');
model.component('comp1').selection('sel14').geom('geom1', 1);
model.component('comp1').selection('sel14').set([36]);
model.component('comp1').selection.create('sel15', 'Explicit');
model.component('comp1').selection('sel15').geom('geom1', 1);
model.component('comp1').selection('sel15').set([42]);
model.component('comp1').selection.create('sel16', 'Explicit');
model.component('comp1').selection('sel16').geom('geom1', 1);
model.component('comp1').selection('sel16').set([48]);
model.component('comp1').selection.create('sel17', 'Explicit');
model.component('comp1').selection('sel17').geom('geom1', 1);
model.component('comp1').selection('sel17').set([1 5 7 11 13 17 19 23 25 30 31 36 37 42 43 48]);

model.component('comp1').material.create('Electrode', 'Common');
model.component('comp1').material.create('Area', 'Common');
model.component('comp1').material.create('mat1', 'Common');
model.component('comp1').material.create('mat2', 'Common');
model.component('comp1').material('Electrode').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16]);
model.component('comp1').material('Area').selection.set([17]);
model.component('comp1').material('mat1').selection.set([18]);
model.component('comp1').material('mat2').selection.set([19]);

model.component('comp1').physics.create('es', 'Electrostatics', 'geom1');
model.component('comp1').physics('es').create('gnd1', 'Ground', 1);
model.component('comp1').physics('es').feature('gnd1').selection.named('sel17');
model.component('comp1').physics('es').create('pot1', 'ElectricPotential', 1);
model.component('comp1').physics('es').feature('pot1').selection.named('sel1');

model.component('comp1').view('view1').axis.set('xmin', -1.648620367050171);
model.component('comp1').view('view1').axis.set('xmax', 1.648620367050171);
model.component('comp1').view('view1').axis.set('ymin', -1.9256316423416138);
model.component('comp1').view('view1').axis.set('ymax', 1.9256316423416138);

model.component('comp1').material('Electrode').label('Metal');
model.component('comp1').material('Electrode').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('Area').label('Oil');
model.component('comp1').material('Area').propertyGroup('def').set('relpermittivity', {'2.2' '0' '0' '0' '2.2' '0' '0' '0' '2.2'});
model.component('comp1').material('mat1').label('Multimetal');
model.component('comp1').material('mat1').propertyGroup('def').set('relpermittivity', {'1e7' '0' '0' '0' '1e7' '0' '0' '0' '1e7'});
model.component('comp1').material('mat2').label('Water');
model.component('comp1').material('mat2').propertyGroup('def').set('relpermittivity', {'80' '0' '0' '0' '80' '0' '0' '0' '80'});

model.component('comp1').physics('es').feature('pot1').set('V0', 1);

model.study.create('std1');
model.study('std1').create('stat', 'Stationary');

model.sol.create('sol1');
model.sol('sol1').study('std1');
model.sol('sol1').attach('std1');
model.sol('sol1').create('st1', 'StudyStep');
model.sol('sol1').create('v1', 'Variables');
model.sol('sol1').create('s1', 'Stationary');
model.sol('sol1').feature('s1').create('fc1', 'FullyCoupled');
model.sol('sol1').feature('s1').feature.remove('fcDef');

% model.result.create('pg1', 'PlotGroup2D');
% model.result.create('pg2', 'PlotGroup2D');
% model.result('pg1').create('surf1', 'Surface');
% model.result('pg1').create('str1', 'Streamline');
% model.result('pg1').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 81 82 87 88 89 90 91 92 93 94 95 96 97 98 99 100 101 102 103 104]);
% model.result('pg1').feature('str1').create('col1', 'Color');
% model.result('pg1').feature('str1').create('filt1', 'Filter');
% model.result('pg1').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');
% model.result('pg2').create('surf1', 'Surface');
% model.result('pg2').create('str1', 'Streamline');
% model.result('pg2').feature('surf1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').selection.set([1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 81 82 87 88 89 90 91 92 93 94 95 96 97 98 99 100 101 102 103 104]);
% model.result('pg2').feature('str1').create('col1', 'Color');
% model.result('pg2').feature('str1').create('filt1', 'Filter');
% model.result('pg2').feature('str1').feature('col1').set('expr', 'es.normE');
% model.result('pg2').feature('str1').feature('filt1').set('expr', '!isScalingSystemDomain');

model.sol('sol1').attach('std1');
model.sol('sol1').feature('st1').label([native2unicode(hex2dec({'7f' '16'}), 'unicode')  native2unicode(hex2dec({'8b' 'd1'}), 'unicode')  native2unicode(hex2dec({'65' 'b9'}), 'unicode')  native2unicode(hex2dec({'7a' '0b'}), 'unicode') ': ' native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode') ]);
model.sol('sol1').feature('v1').label([native2unicode(hex2dec({'56' 'e0'}), 'unicode')  native2unicode(hex2dec({'53' 'd8'}), 'unicode')  native2unicode(hex2dec({'91' 'cf'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').label([native2unicode(hex2dec({'7a' '33'}), 'unicode')  native2unicode(hex2dec({'60' '01'}), 'unicode')  native2unicode(hex2dec({'6c' '42'}), 'unicode')  native2unicode(hex2dec({'89' 'e3'}), 'unicode')  native2unicode(hex2dec({'56' '68'}), 'unicode') ' 1.1']);
model.sol('sol1').feature('s1').feature('dDef').label([native2unicode(hex2dec({'76' 'f4'}), 'unicode')  native2unicode(hex2dec({'63' 'a5'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('aDef').label([native2unicode(hex2dec({'9a' 'd8'}), 'unicode')  native2unicode(hex2dec({'7e' 'a7'}), 'unicode') ' 1']);
model.sol('sol1').feature('s1').feature('fc1').label([native2unicode(hex2dec({'51' '68'}), 'unicode')  native2unicode(hex2dec({'80' '26'}), 'unicode')  native2unicode(hex2dec({'54' '08'}), 'unicode') ' 1.1']);
model.sol('sol1').runAll;

%% 求解空场电荷量(单电极电压激励)
N=16;
model.mesh('mesh1').getNumElem()
for i=1:N
    model.physics('es').feature('gnd1').selection.named('sel17'); %令所有电极接地
    model.component('comp1').physics('es').feature('pot1').selection.named(strcat('sel',num2str(i)));   %将电压分配给sel
    model.component('comp1').physics('es').feature('pot1').set('V0', 1);  %设置电压值

    % model.component('comp1').physics('es').feature(strcat('pot',num2str(i))).set('V0', 1);
    model.sol('sol1').runAll;
    fprintf('空场情况-当前完成第%d个电极的单电压激励\n',i);
    for j=1:N
        q_measure(j,i) = mphint2(model, 'es.nD', 'line', 'selection', strcat('sel', num2str(j)));%得到表面电荷密度（c/m^2）
    end
end

%% 弹窗并保存
% save Water2Electrode16.mat q_measure;
save('D:\桌面\Oil Debris Monitor\mat\MetalWater6Electrode16.mat','q_measure');
% 在代码最后添加弹窗提醒
msgbox('代码运行完成！', '完成提示', 'help');
