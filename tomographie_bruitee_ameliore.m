%% ÉTUDE DES PARAMÈTRES D'ACQUISITION ET RECONSTRUCTION TOMOGRAPHIQUE
% Objectif : 
%   Analyser l'impact des résolutions angulaires et méthodes de reconstruction 
%   sur la qualité d'image en tomographie par rétroprojection filtrée.
%
% Méthodologie :
%   1. Génération de l'image fantome
%   2. Acquisition simulée avec 3 protocoles angulaires différents
%   3. Ajout de bruit gaussien (σ=2) pour simulation réaliste
%   4. Reconstruction comparative avec 4 méthodes :
%      - Rétroprojection simple
%      - Filtre Ram-Lak (fc=0.3)
%      - Filtre Shepp-Logan (fc=0.3)
%      - Filtre Hamming (fc=0.5)
%
% Paramètres d'analyse :
%   - Densité angulaire des projections (10°, 5°, 2.5°)
%   - Robustesse au bruit
%   - Préservation des détails anatomiques
%   - Contrôle des artefacts


%%%%%%%% Generation de l'image fantome
% Création d'une image fantôme de taille 256x256 pour les tests
P = phantom(256);

% Angles considérés avec un pas plus fin
% Angles de projection à trois résolutions différentes
theta1 = 0:10:170;  % Pas de 10 degrés
theta2 = 0:5:175;   % Pas de 5 degrés
theta3 = 0:2.5:178; % Pas de 2.5 degrés

% Génération des projections Radon
% Calcul des projections Radon de l'image fantôme à ces trois ensembles d'angles
[R_theta1, ~] = radon(P, theta1);
[R_theta2, ~] = radon(P, theta2);
[R_theta3, ~] = radon(P, theta3);


% Ajout de bruit gaussien
% Génération de bruit gaussien avec une variance de bruit de 2
bruit = 2; 
R_theta1_b = R_theta1 + bruit * randn(size(R_theta1));  % Sinogramme bruité avec theta1
R_theta2_b = R_theta2 + bruit * randn(size(R_theta2));  % Sinogramme bruité avec theta2
R_theta3_b = R_theta3 + bruit * randn(size(R_theta3));  % Sinogramme bruité avec theta3


% Affichage des sinogrammes bruités
figure(9); 
subplot(2,2,1); 
imagesc(P); 
colormap(gray); 
title('Objet original') % Affichage de l'image originale
subplot(2,2,2); 
imagesc(R_theta1_b); 
colormap(gray); 
title('Sinogramme bruite \theta_1') % Sinogramme bruité pour theta1

subplot(2,2,3); 
imagesc(R_theta2_b); 
colormap(gray); 
title('Sinogramme bruite \theta_2') % Sinogramme bruité pour theta2

subplot(2,2,4); 
imagesc(R_theta3_b); 
colormap(gray); 
title('Sinogramme bruite \theta_3') % Sinogramme bruité pour theta3

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure


% Reconstruction de l'image à partir des projections avec 'iradon' sans filtre
figure(10); 
subplot(2,2,1); 
imagesc(P); 
colormap(gray); 
title('Objet original') % Affichage de l'image originale
I1 = iradon(R_theta1_b,theta1,'linear','none'); % Reconstruction sans filtre pour theta1
subplot(2,2,2); 
imagesc(I1); 
colormap(gray); 
title('Retroprojection iradon \theta_1') % Reconstruction pour theta1

I2 = iradon(R_theta2_b,theta2,'linear','none'); % Reconstruction sans filtre pour theta2
subplot(2,2,3); 
imagesc(I2); 
colormap(gray); 
title('Retroprojection iradon \theta_2') % Reconstruction pour theta2

I3 = iradon(R_theta3_b,theta3,'linear','none'); % Reconstruction sans filtre pour theta3
subplot(2,2,4); 
imagesc(I3); 
colormap(gray); 
title('Retroprojection iradon \theta_3') % Reconstruction pour theta3

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure


%%%%%%%%%%%%%%%%%%%%%%% Fonction iradon MATLAB
%%% Reconstruction avec le filtre Ram-Lak et une fréquence de coupure fc = 0.3
figure(11); 
subplot(2,2,1); 
imagesc(P); 
colormap(gray); 
title('Objet original') % Affichage de l'image originale
I1 = iradon(R_theta1_b,theta1,'Ram-Lak', 0.3); % Reconstruction avec le filtre Ram-Lak pour theta1
subplot(2,2,2); 
imagesc(I1, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_1 filtre Ram-Lak, fc = 0.3') % Reconstruction filtrée avec Ram-Lak

I2 = iradon(R_theta2_b,theta2,'Ram-Lak', 0.3); % Reconstruction avec le filtre Ram-Lak pour theta2
subplot(2,2,3); 
imagesc(I2, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_2 filtre Ram-Lak, fc = 0.3') % Reconstruction filtrée avec Ram-Lak

I3 = iradon(R_theta3_b,theta3,'Ram-Lak', 0.3); % Reconstruction avec le filtre Ram-Lak pour theta3
subplot(2,2,4); 
imagesc(I3, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_3 filtre Ram-Lak, fc = 0.3') % Reconstruction filtrée avec Ram-Lak

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure


%%%%%%%%%%%%%%%%%%%%%%% Fonction iradon MATLAB
%%% Reconstruction avec le filtre Shepp-Logan et une fréquence de coupure fc = 0.3
figure(12); 
subplot(2,2,1); 
imagesc(P); 
colormap(gray); 
title('Objet original') % Affichage de l'image originale
I1 = iradon(R_theta1_b,theta1,'Shepp-Logan', 0.3); % Reconstruction avec le filtre Shepp-Logan pour theta1
subplot(2,2,2); 
imagesc(I1, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_1 filtre Shepp-Logan, fc = 0.3') % Reconstruction filtrée avec Shepp-Logan

I2 = iradon(R_theta2_b,theta2,'Shepp-Logan', 0.3); % Reconstruction avec le filtre Shepp-Logan pour theta2
subplot(2,2,3); 
imagesc(I2, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_2 filtre Shepp-Logan, fc = 0.3') % Reconstruction filtrée avec Shepp-Logan

I3 = iradon(R_theta3_b,theta3,'Shepp-Logan', 0.3); % Reconstruction avec le filtre Shepp-Logan pour theta3
subplot(2,2,4); 
imagesc(I3, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_3, Shepp-Logan, fc = 0.3') % Reconstruction filtrée avec Shepp-Logan

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure


%%%%%%%%%%%%%%%%%%%%%%% Fonction iradon MATLAB
%%% Reconstruction avec le filtre Hamming et une fréquence de coupure fc = 0.5
figure(13); 
subplot(2,2,1); 
imagesc(P); 
colormap(gray); 
title('Objet original') % Affichage de l'image originale
I1 = iradon(R_theta1_b,theta1,'Hamming', 0.5); % Reconstruction avec le filtre Hamming pour theta1
subplot(2,2,2); 
imagesc(I1, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_1 filtre Hamming, fc = 0.5') % Reconstruction filtrée avec Hamming

I2 = iradon(R_theta2_b,theta2,'Hamming', 0.5); % Reconstruction avec le filtre Hamming pour theta2
subplot(2,2,3); 
imagesc(I2, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_2, Hamming, fc = 0.5') % Reconstruction filtrée avec Hamming

I3 = iradon(R_theta3_b,theta3,'Hamming', 0.5); % Reconstruction avec le filtre Hamming pour theta3
subplot(2,2,4); 
imagesc(I3, [0 1]); 
colormap(gray); 
title('Reconstruction avec \theta_3, Hamming, fc = 0.5') % Reconstruction filtrée avec Hamming

fontsize(gcf, 18, 'points') % Ajustement de la taille de la police pour la figure
