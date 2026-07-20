clear;
curveObj=f.run('fun/make3DCurve.m',[0.0,3.4,7.1,10.4,14.2,17.5,21.2,24.5,28.2,31.5,34.8,38.4,41.7,45.3,48.6,52.2,70.1],[22.6,20.3,17.9,15.9,13.8,12.1,10.4,9.0,7.5,6.3,5.3,4.2,3.4,2.7,2.1,1.6,0.0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],0.5,0.5);
%fs.showObj(curveObj);
height=25;ballR=0.5;
curveObj3D=mfs.make3Dfrom2D(curveObj,height,ballR);

%make a big box for the simulation
fs.randSeed(1);%random model seed, 1,2,3...
B=obj_Box;%declare a box object
B.name='BoxChute';
%--------------initial model------------
B.GPUstatus='auto';%program will test the CPU and GPU speed, and choose the quicker one
B.ballR=10;
B.isShear=0;
B.isClump=0;%if isClump=1, particles are composed of several balls
B.distriRate=0.2;%define distribution of ball radius, 
B.sampleW=800;%width, length, height, average radius
B.sampleL=200;%when L is zero, it is a 2-dimensional model
B.sampleH=500;
%B.PexpandRate=0;
B.type='normal';%add a top platen to compact model
B.isSample=0;
B.setType();
B.buildInitialModel();
B.setUIoutput();


d=B.d;
d.mo.setGPU('off');%close GPU when modifing the model
d.showB=3;
d.delElement('botB');%remove top boundary

matBoxW=72;matBoxL=25;matBoxH=60;
matBox=mfs.denseModel(0.8,@mfs.makeBox,matBoxW,matBoxL,matBoxH,1.2);%make a box struct
matBoxId=d.addElement(1,matBox,'boundary');%add a slope boundary
d.addGroup('matBox',matBoxId);%add a new group
%matBoxId=d.GROUP.matBox;
%matBoxZ=d.aZ(matBoxId); 
% maxmatBoxZ=max(matBoxZ);
% tol=1.0;
% matBoxSurfaceId=matBoxId(matBoxZ>maxmatBoxZ-tol);
% d.show('matBoxSurfaceId');
% d.delElement(matBoxSurfaceId);
% d.moveGroup('matBox',0,0,86)
rotateX=max(d.aX(d.GROUP.matBox));
rotateZ=max(d.aZ(d.GROUP.matBox));
d.rotateGroup('matBox','XZ',-35,rotateX,0,rotateZ);%rotate the group along XZ plane
d.moveGroup('matBox',138,0,246);

slopeW=300;slopeL=25;slopeH=1.2;
slope=mfs.denseModel(0.8,@mfs.makeBox,slopeW,slopeL,slopeH,1.2);%make a pile struct
slopeId=d.addElement(1,slope,'boundary');%add a slope boundary
d.addGroup('slope',slopeId);%add a new group
d.moveGroup('slope',72,0,0);
rotateX=72;rotateZ=0;
d.rotateGroup('slope','XZ',-35,rotateX,0,rotateZ);%rotate the group along XZ plane
d.moveGroup('slope',0,0,400);

curveId=d.addElement(1,curveObj3D,'boundary');%用函数建结构体需要在生成BOX之前，否则将结构体导入到BOX中会出错，识别不了d.addElement.
d.addGroup('curve',curveId);%add a new group    
rotateY=mean(d.aY(d.GROUP.curve));rotateZ=mean(d.aZ(d.GROUP.curve));
d.rotateGroup('curve','YZ',90,0,rotateY,rotateZ); 
d.moveGroup('curve',417,0,74);
%d.show('aR');return;

slope1W=150;slope1L=25;slope1H=1.2;
slope1=mfs.denseModel(0.8,@mfs.makeBox,slope1W,slope1L,slope1H,0.6);
slope1Id=d.addElement(1,slope1,'boundary');
d.addGroup('slope1',slope1Id);
rotateX=max(d.aX(d.GROUP.slope1));rotateZ=max(d.aZ(d.GROUP.slope1));
d.rotateGroup('slope1','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('slope1',476.1,0,51.9);

leftWallSlopeW=300,leftWallSlopeL=1.2,leftWallSlopeH=30;
leftWallSlope=mfs.denseModel(0.8,@mfs.makeRectw,300,30,1.2);
leftWallSlopeId=d.addElement(1,leftWallSlope,'boundary');
d.addGroup('leftWallSlope',leftWallSlopeId);
rotateX=mean(d.aX(d.GROUP.leftWallSlope));rotateY=mean(d.aY(d.GROUP.leftWallSlope));
d.rotateGroup('leftWallSlope','XY',-90,rotateX,rotateY,0);
d.moveGroup('leftWallSlope',)