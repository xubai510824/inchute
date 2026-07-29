clear;
curveObj=f.run('fun/make3DCurve.m',[0.0,3.4,7.1,10.4,14.2,17.5,21.2,24.5,28.2,31.5,34.8,38.4,41.7,45.3,48.6,52.2,70.1],[22.6,20.3,17.9,15.9,13.8,12.1,10.4,9.0,7.5,6.3,5.3,4.2,3.4,2.7,2.1,1.6,0.0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],0.25,0.25);
%fs.showObj(curveObj);
height=25;ballR=0.25;
curveObj3D=mfs.make3Dfrom2D(curveObj,height,ballR);
curveLeftObj=f.run('fun/make3DCurve.m',[0,2.27,4.96,7.18,9.80,11.95,14.50,16.60,19.08,23.53,27.87,32.09,34.34,36.57,40.19,44.08,47.87,51.55,53.84,56.40,70.34],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0.02,0.08,0.18,0.34,0.50,0.75,0.99,1.32,2.04,2.91,3.93,4.54,5.20,6.39,7.83,9.41,11.12,12.28,13.68,21.72],0.25,0.25);
curveLeftWallObj=mfs.intervalObj(curveLeftObj, 0, 0, 0.125, 240);
curveRightObj=f.run('fun/make3DCurve.m',[0,2.27,4.96,7.18,9.80,11.95,14.50,16.60,19.08,23.53,27.87,32.09,34.34,36.57,40.19,44.08,47.87,51.55,53.84,56.40,70.34],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0.02,0.08,0.18,0.34,0.50,0.75,0.99,1.32,2.04,2.91,3.93,4.54,5.20,6.39,7.83,9.41,11.12,12.28,13.68,21.72],0.25,0.25);
curveRightWallObj=mfs.intervalObj(curveRightObj, 0, 0, 0.125, 240);

fs.randSeed(1);
B=obj_Box;
B.name='BoxChute';
%--------------initial model------------
B.GPUstatus='auto';
B.ballR=10;
B.isShear=0;
B.isClump=0;
B.distriRate=0.2; 
B.sampleW=800;
B.sampleL=200;
B.sampleH=500;
B.type='normal';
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

%最顶部的物料箱子的顶部横板
topWallW=1.2;topWallL=slopeL;topWallH=50;
topWall=mfs.denseModel(0.8,@mfs.makeBox,topWallW,topWallL,topWallH,1.2);
topWallId=d.addElement(1,topWall,'wall');
d.addGroup('topWall',topWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('topWall','XZ',-35,rotateX,0,rotateZ); 
d.moveGroup('topWall',min(d.aX(d.GROUP.slope)),0,max(d.aZ(d.GROUP.slope)));

%物料箱子的左侧板
leftTopWallW=72.4;leftTopWallL=1.2;leftTopWallH=topWallH;
leftTopWall=mfs.denseModel(0.8,@mfs.makeBox,leftTopWallW,leftTopWallL,leftTopWallH,1.2);
leftTopWallId=d.addElement(1,leftTopWall,'wall');
d.addGroup('leftTopWall',leftTopWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('leftTopWall','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('leftTopWall',min(d.aX(d.GROUP.slope)),0,max(d.aZ(d.GROUP.slope)));

%物料箱子的右侧板
rightWallW=72.4;rightWallL=1.2;rightWallH=topWallH;
rightWall=mfs.denseModel(0.8,@mfs.makeBox,rightWallW,rightWallL,rightWallH,1.2);
rightWallId=d.addElement(1,rightWall,'wall');
d.addGroup('rightWall',rightWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('rightWall','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('rightWall',min(d.aX(d.GROUP.slope)),max(d.aY(d.GROUP.slope)),max(d.aZ(d.GROUP.slope)));

%长斜槽的左侧板
leftWallW=300;leftWallL=1.2;leftWallH=30;
leftWall=mfs.denseModel(0.8,@mfs.makeBox,leftWallW,leftWallL,leftWallH,1.2);
leftWallId=d.addElement(1,leftWall,'wall');
d.addGroup('leftWall',leftWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('leftWall','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('leftWall',72.4,0,min(d.aZ(d.GROUP.leftTopWall)));

%长斜槽的右侧板
rightWallW=300;rightWallL=1.2;rightWallH=30;
rightWall=mfs.denseModel(0.8,@mfs.makeBox,rightWallW,rightWallL,rightWallH,1.2);
rightWallId=d.addElement(1,rightWall,'wall');
d.addGroup('rightWall',rightWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('rightWall','XZ',-35,rotateX,0,rotateZ);
d.moveGroup('rightWall',72.4,max(d.aY(d.GROUP.slope)),min(d.aZ(d.GROUP.leftTopWall)));

%弧段槽
curveId=d.addElement(1,curveObj3D,'wall');
d.addGroup('curve',curveId);
rotateY=max(d.aY(d.GROUP.curve));rotateZ=0;
d.rotateGroup('curve','YZ',90,0,rotateY,rotateZ); 
d.moveGroup('curve',max(d.aX(d.GROUP.slope)),-9.5,min(d.aZ(d.GROUP.slope)));

%弧段槽的左侧板
curveLeftWallObjId=d.addElement(1,curveLeftWallObj,'wall');
d.addGroup('curveLeftWallObj',curveLeftWallObjId);
rotateX=0;rotateZ=0;
d.rotateGroup('curveLeftWallObj','XZ',-35,rotateX,0,rotateZ); 
d.moveGroup('curveLeftWallObj',max(d.aX(d.GROUP.slope)),min(d.aY(d.GROUP.curve)),min(d.aZ(d.GROUP.slope)));

%弧段槽的右侧板
curveRightWallObjId=d.addElement(1,curveRightWallObj,'wall');
d.addGroup('curveRightWallObj',curveRightWallObjId);
rotateX=0;rotateZ=0;
d.rotateGroup('curveRightWallObj','XZ',-35,rotateX,0,rotateZ); 
d.moveGroup('curveRightWallObj',max(d.aX(d.GROUP.slope)),slopeL,min(d.aZ(d.GROUP.slope)));

%下伏层前板
underFrontW=1.2;underFrontL=slopeL;underFrontH=7.5
underFront=mfs.denseModel(0.8,@mfs.makeBox,underFrontW,underFrontL,underFrontH,1.2);
underFrontId=d.addElement(1,underFront,'wall');
d.addGroup('underFront',underFrontId);
rotateX=0;rotateZ=0;
d.rotateGroup('underFront','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('underFront',max(d.aX(d.GROUP.curve))-0.6,0,min(d.aZ(d.GROUP.curve))-7);

%下伏层斜槽底板
slope1W=81.2;slope1L=slopeL;slope1H=1.2;
slope1=mfs.denseModel(0.8,@mfs.makeBox,slope1W,slope1L,slope1H,1.2);
slope1Id=d.addElement(1,slope1,'wall');
d.addGroup('slope1',slope1Id);
rotateX=0;rotateZ=0;
d.rotateGroup('slope1','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('slope1',min(d.aX(d.GROUP.underFront)),0,min(d.aZ(d.GROUP.underFront)));

%下伏层后板
underBackW=1.2;underBackL=slope1L;underBackH=7.5;
underBack=mfs.denseModel(0.8,@mfs.makeBox,underBackW,underBackL,underBackH,1.2);
underBackId=d.addElement(1,underBack,'wall');
d.addGroup('underBack',underBackId);
rotateX=0;rotateZ=0;
d.rotateGroup('underBack','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('underBack',max(d.aX(d.GROUP.slope1)),0,min(d.aZ(d.GROUP.slope1)));

%下伏层左侧挡板
LeftWall2W=slope1W;LeftWall2L=1.2;LeftWall2H=leftWallH+underBackH;
LeftWall2=mfs.denseModel(0.8,@mfs.makeBox,LeftWall2W,LeftWall2L,LeftWall2H,1.2);
LeftWall2Id=d.addElement(1,LeftWall2,'wall');
d.addGroup('LeftWall2',LeftWall2Id);
rotateX=0;rotateZ=0;
d.rotateGroup('LeftWall2','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('LeftWall2',min(d.aX(d.GROUP.underFront)),0,max(d.aZ(d.GROUP.slope1)));

%下伏层右侧挡板
RightWall2W=slope1W;RightWall2L=1.2;RightWall2H=LeftWall2H;
RightWall2=mfs.denseModel(0.8,@mfs.makeBox,RightWall2W,RightWall2L,RightWall2H,1.2);
RightWall2Id=d.addElement(1,RightWall2,'wall');
d.addGroup('RightWall2',RightWall2Id);
rotateX=0;rotateZ=0;
d.rotateGroup('RightWall2','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('RightWall2',min(d.aX(d.GROUP.underFront)),max(d.aY(d.GROUP.slope1)),max(d.aZ(d.GROUP.slope1)));

%最后一段斜槽slope
lastSlopeW=150;lastSlopeL=slopeL;lastSlopeH=1.2;
lastSlope=mfs.denseModel(0.8,@mfs.makeBox,lastSlopeW,lastSlopeL,lastSlopeH,1.2);
lastSlopeId=d.addElement(1,lastSlope,'wall');
d.addGroup('lastSlope',lastSlopeId);
rotateX=0;rotateZ=0;
d.rotateGroup('lastSlope','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('lastSlope',max(d.aX(d.GROUP.underBack)),0,max(d.aZ(d.GROUP.underBack)));  %当Y为O时，底板的会与左边侧板单元重叠所以这里Y向右平移了一个单元半径

%最后一段斜槽左侧板
lastLeftWallW=150;lastLeftWallL=1.2;lastLeftWallH=leftWallH;
lastLeftWall=mfs.denseModel(0.8,@mfs.makeBox,lastLeftWallW,lastLeftWallL,lastLeftWallH,1.2);
lastLeftWallId=d.addElement(1,lastLeftWall,'wall');
d.addGroup('lastLeftWall',lastLeftWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('lastLeftWall','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('lastLeftWall',max(d.aX(d.GROUP.underBack)),0,max(d.aZ(d.GROUP.underBack)));

%最后一段斜槽右侧板
lastRightWallW=150;lastRightWallL=1.2;lastRightWallH=leftWallH;
lastRightWall=mfs.denseModel(0.8,@mfs.makeBox,lastRightWallW,lastRightWallL,lastRightWallH,1.2);
lastRightWallId=d.addElement(1,lastRightWall,'wall');
d.addGroup('lastRightWall',lastRightWallId);
rotateX=0;rotateZ=0;
d.rotateGroup('lastRightWall','XZ',-5,rotateX,0,rotateZ);
d.moveGroup('lastRightWall',max(d.aX(d.GROUP.underBack)),max(d.aY(d.GROUP.lastSlope)),max(d.aZ(d.GROUP.underBack)));
d.show('aR');