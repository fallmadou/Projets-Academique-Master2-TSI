%% Partie 1 : Chargement et visualisation des données hyperspectrales

hcube = hypercube('jasperRidge2_R198.img'); % Chargement du cube hyperspectral
hyperspectralViewer(hcube); % Visualisation interactive du cube hyperspectral


%% Partie 2 : Traitement et classification des données hyperspectrales


%%%
% 1. Génération et affichage d’une image RGB du cube hyperspectral
%hcube = hypercube('jasperRidge2_R198.img'); % Rechargement du cube hyperspectral(déjà fait)
rgbImg = colorize(hcube,'Method','rgb','ContrastStretching',true); % Conversion en RGB avec ajustement du contraste
figure
imagesc(rgbImg); % Affichage de l’image RGB
axis image off % Suppression des axes pour une meilleure lisibilité
title('RGB Image of Data Cube') % Ajout d’un titre

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure


%%%
% 2. Chargement des signatures spectrales de la bibliothèque ECOSTRESS
fileroot = matlabshared.supportpkg.getSupportPackageRoot(); % Obtention du chemin du support package
addpath(fullfile(fileroot,'toolbox','images','supportpackages','hyperspectral',...
                           'hyperdata','ECOSTRESSSpectraFiles')); % Ajout du chemin des fichiers spectraux
                       
% Liste des fichiers contenant les signatures spectrales de différentes classes de matériaux
filenames = ["water.seawater.none.liquid.tir.seafoam.jhu.becknic.spectrum.txt",...
"vegetation.tree.eucalyptus.maculata.vswir.jpl087.jpl.asd.spectrum.txt",...
"soil.utisol.hapludult.none.all.87p707.jhu.becknic.spectrum.txt",...
"soil.mollisol.cryoboroll.none.all.85p4663.jhu.becknic.spectrum.txt",...
"manmade.concrete.pavingconcrete.solid.all.0092uuu_cnc.jhu.becknic.spectrum.txt"];

lib = readEcostressSig(filenames); % Lecture des fichiers spectraux et stockage dans une structure
classNames = [lib.Class]; % Extraction des noms des classes associées


%%%
% 3. Affichage des signatures spectrales de la bibliothèque
figure
hold on
for idx = 1:numel(lib)
    plot(lib(idx).Wavelength,lib(idx).Reflectance,'LineWidth',2); % Tracé de chaque signature spectrale
end
axis tight
box on
title('Pure Spectral Signatures from ECOSTRESS Library'); % Ajout d’un titre
xlabel('Wavelength (\mum)'); % Étiquetage de l’axe des abscisses
ylabel('Reflectance (%)'); % Étiquetage de l’axe des ordonnées
legend(classNames,'Location','northeast'); % Affichage de la légende
title(legend,'Class Names'); % Titre de la légende
hold off

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure


%%%
% 4. Classification spectrale des pixels de l’image hyperspectrale
scoreMap = spectralMatch(lib,hcube); % Calcul des scores de correspondance spectrale pour chaque pixel

% Affichage des cartes de scores obtenues
figure
montage(scoreMap,'Size',[1 numel(lib)],'BorderSize',10); % Montage des cartes de scores pour chaque classe
title('Score Map Obtained for Each Pure Spectra','FontSize',14); % Ajout d’un titre
colormap(jet); % Application d’une palette de couleurs
colorbar; % Ajout d’une barre de couleur

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure


%%%
% 5. Génération de la carte de classification pixel par pixel
[~,classMap] = min(scoreMap,[],3); % Attribution de la classe ayant le score minimum pour chaque pixel

% Création d’un tableau associant les indices de classification aux signatures spectrales correspondantes
classTable = table((min(classMap(:)):max(classMap(:)))',classNames',...
'VariableNames',{'Classification map value','Matching library signature'});


%%%
% 6. Affichage de l’image RGB et de la carte de classification
fig = figure('Position',[0 0 900 500]); % Création d’une figure avec une taille définie

% Première sous-figure : Affichage de l’image RGB
axes1 = axes('Parent',fig,'Position',[0.04 0.11 0.4 0.82]);
imagesc(rgbImg,'Parent',axes1);
axis off
title('RGB Image of Data Cube');

% Deuxième sous-figure : Affichage de la carte de classification
axes2 = axes('Parent',fig,'Position',[0.47 0.11 0.45 0.82]);
imagesc(classMap,'Parent',axes2);
axis off
colormap(jet(numel(lib))); % Application d’une palette de couleurs adaptées au nombre de classes
title('Pixel-wise Classification Map');

% Ajout d’une barre de couleur avec étiquettes correspondant aux classes identifiées
ticks = linspace(1.4,4.8,numel(lib));
colorbar('Ticks',ticks,'TickLabels',classNames);

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure