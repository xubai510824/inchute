clear;
curveObj=f.run('fun/make3DCurve.m',[0.0,3.4,7.1,10.4,14.2,17.5,21.2,24.5,28.2,31.5,34.8,38.4,41.7,45.3,48.6,52.2,70.1],[22.6,20.3,17.9,15.9,13.8,12.1,10.4,9.0,7.5,6.3,5.3,4.2,3.4,2.7,2.1,1.6,0.0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],0.25,0.25);
%fs.showObj(curveObj);
height=25;ballR=0.25;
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
d.delElement('botB');%remove top wall


%长斜槽
slopeW=372.4;slopeL=25;slopeH=1.2;
slope=mfs.denseModel(0.8,@mfs.makeBox,slopeW,slopeL,slopeH,1.2);
slopeId=d.addElement(1,slope,'wall');
d.addGroup('slope',slopeId);
rotateX=72.4;rotateZ=0;
d.rotateGroup('slope','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('slope',0,0,400);

%长斜槽的左侧板
leftWallW=300;leftWallL=1.2;leftWallH=30;
leftWall=mfs.denseModel(0.8,@mfs.makeBox,leftWallW,leftWallL,leftWallH,1.2);
leftWallId=d.addElement(1,leftWall,'wall');
d.addGroup('leftWall',leftWallId);
d.moveGroup('leftWall',72,0,0);
rotateX=72;rotateZ=0;
d.rotateGroup('leftWall','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('leftWall',0,0,400);

%长斜槽的右侧板
rightWallW=300;rightWallL=1.2;rightWallH=30;
rightWall=mfs.denseModel(0.8,@mfs.makeBox,rightWallW,rightWallL,rightWallH,1.2);
rightWallId=d.addElement(1,rightWall,'wall');
d.addGroup('rightWall',rightWallId);
d.moveGroup('rightWall',72.4,24.8392,0);
rotateX=72.4;rotateZ=0;
d.rotateGroup('rightWall','XZ',-35,rotateX,24.8392,rotateZ);
d.moveGroup('rightWall',0,0,400);
d.show('aR');

%弧段槽
curveId=d.addElement(1,curveObj3D,'wall');
d.addGroup('curve',curveId);
rotateY=max(d.aY(d.GROUP.curve));rotateZ=0;
d.rotateGroup('curve','YZ',90,0,rotateY,rotateZ); 
d.moveGroup('curve',318.15,-9.5,229.66);

%最顶部的物料箱子的顶部横板
topWallW=1.2;topWallL=25;topWallH=50;
topWall=mfs.denseModel(0.8,@mfs.makeBox,topWallW,topWallL,topWallH,1.2);%make a box struct
topWallId=d.addElement(1,topWall,'wall');%add a slope wall
d.addGroup('topWall',topWallId);%add a new group
rotateX=0;rotateZ=0;
d.rotateGroup('topWall','XZ',-35,rotateX,0,rotateZ); 
d.moveGroup('topWall',13.09339,0,441.52693);

%物料箱子的左侧板
leftTopWallW=72.4;leftTopWallL=1.2;leftTopWallH=50;
leftTopWall=mfs.denseModel(0.8,@mfs.makeBox,leftTopWallW,leftTopWallL,leftTopWallH,1.2);
leftTopWallId=d.addElement(1,leftTopWall,'wall');
d.addGroup('leftTopWall',leftTopWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('leftTopWall','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('leftTopWall',13.09339,0,441.52693);

%物料箱子的右侧板
rightWallW=72.4;rightWallL=1.2;rightWallH=50;
rightWall=mfs.denseModel(0.8,@mfs.makeBox,rightWallW,rightWallL,rightWallH,1.2);
rightWallId=d.addElement(1,rightWall,'wall');
d.addGroup('rightWall',rightWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('rightWall','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('rightWall',13.09339,25,441.52693);
d.show('aR');
