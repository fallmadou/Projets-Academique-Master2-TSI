%% Reconstruction d'image avec différents filtres et fréquences de coupure

% Ce script effectue une reconstruction d'image à partir des projections
% radon de l'objet, en utilisant différents filtres et fréquences de coupure.
% Les filtres utilisés sont 'Ram-Lak', 'Shepp-Logan', et 'Hamming', et
% trois fréquences de coupure sont testées : faible (0.1), moyenne (0.5) et élevée (0.9).

% Définition des fréquences de coupure à tester
cutoff_frequencies = [0.1, 0.5, 0.9]; % Faible, moyenne, et haute fréquence de coupure
num_cutoffs = length(cutoff_frequencies); % Nombre de fréquences de coupure à tester

% Listes des filtres à tester
filters = {'Ram-Lak', 'Shepp-Logan', 'Hamming'}; % Filtres à tester
num_filters = length(filters); % Nombre de filtres à tester

% Reconstruction pour chaque filtre et chaque fréquence de coupure
figure(1); % Créer une nouvelle figure pour afficher les résultats
for f = 1:num_filters % Boucle sur chaque filtre
    filter_type = filters{f}; % Sélectionner le filtre actuel

    for i = 1:num_cutoffs % Boucle sur chaque fréquence de coupure
        cutoff_frequency = cutoff_frequencies(i); % Sélectionner la fréquence de coupure actuelle

        % Reconstruction de l'image à partir des projections avec le filtre et la fréquence de coupure choisis
        I1 = iradon(R_theta3, theta3, filter_type, cutoff_frequency); % Reconstruction avec le filtre et la fréquence de coupure
        subplot(num_filters, num_cutoffs, (f - 1) * num_cutoffs + i); % Positionner l'image dans le sous-graphique
        imagesc(I1); colormap(gray); % Afficher l'image avec la palette de couleurs grises
        title(['Filtre ', filter_type, ', fc = ', num2str(cutoff_frequency)]); % Titre de l'image avec le filtre et la fréquence
    end
end

% Ajouter un titre global à la figure
sgtitle('Reconstruction avec \theta_3 pour différents filtres et fréquences de coupure (fc)');

% Ajuster la taille du texte dans la figure
fontsize(gcf, 18, 'points');
