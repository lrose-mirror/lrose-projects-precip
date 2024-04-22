% Plot rhohv bias against velocity

clear all
close all

addpath(genpath('~/git/lrose-projects-precip/projDir/qc/'));

radar='NEXRAD';

if strcmp(radar,'SPOL')
    indir='/scr/cirrus3/rsfdata/projects/precip/grids/spol/radarPolar/qc2/moments/sband/test/sur/20220608/';
    infile='cfrad.20220608_000050.529_to_20220608_000650.587_SPOL_PrecipSur1_SUR.nc';
elseif strcmp(radar,'NEXRAD')
    indir='/scr/cirrus1/rsfdata/projects/nexrad/cfradial/fop1.longprt.cmd_bins/20120530/';
    infile='cfrad.20120530_020416_to_20120530_020433_FOP1_SUR_0.83.nc';
end

figdir='/scr/cirrus3/rsfdata/projects/precip/grids/spol/radarPolar/qc2/rate/plots/RHOHVvsSNR/';

data.RHOHV_TEST_IMPROV=[];
data.SNRHC=[];

data=read_spol([indir,infile],data);

if strcmp(radar,'SPOL')
    data=data(3);
end

data.RHOHV_TEST_IMPROV(data.RHOHV_TEST_IMPROV<1.1)=nan;

snrEdges=-25:1:90;
rhoEdges=0:0.01:3;
snrX=snrEdges(1:end-1)+(snrEdges(2)-snrEdges(1))/2;
rhoY=rhoEdges(1:end-1)+(rhoEdges(2)-rhoEdges(1))/2;

N=histcounts2(data.SNRHC,log10(data.RHOHV_TEST_IMPROV),snrEdges,rhoEdges);
N(N==0)=nan;

figure('Position',[200 500 600 600],'DefaultAxesFontSize',12);
h=imagesc(snrX,rhoY,N');
set(h,'alphadata',~isnan(N'))
set(gca,'YDir','normal');

xlim([snrEdges(1),snrEdges(end)]);

%ylim([rhoEdges(1),rhoEdges(end)]);
ylim([0.05,0.3]);

colormap('turbo');
colorbar

clim([0,700])

xlabel('SNR');
ylabel('log10(RHOHV IMPROVE)')

title(radar);

print([figdir,'rhoTestvsSNR_',radar,'.png'],'-dpng','-r0');