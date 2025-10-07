<?php

/**
 * Exemple pratique montrant l'utilisation de xdebug
 * 
 * Ce script démontre que xdebug est bien installé et fonctionnel
 */

echo "=================================\n";
echo "  Démo PIE - Extension Xdebug  \n";
echo "=================================\n\n";

// Vérifier si xdebug est chargé
if (extension_loaded('xdebug')) {
    echo "✅ Xdebug est installé et activé !\n\n";
    
    // Afficher la version de xdebug
    echo "📦 Version de xdebug : " . phpversion('xdebug') . "\n\n";
    
    // Exemple de fonctionnalité xdebug : var_dump amélioré
    echo "📝 Exemple de var_dump avec xdebug :\n";
    echo "------------------------------------\n";
    
    $data = [
        'utilisateur' => 'Yoan',
        'extensions' => ['xdebug', 'opcache', 'pdo'],
        'config' => [
            'mode' => 'debug',
            'client_port' => 9003
        ]
    ];
    
    var_dump($data);
    
    echo "\n";
    echo "🎯 Xdebug fonctionne parfaitement !\n";
    
} else {
    echo "❌ Xdebug n'est pas installé.\n";
    exit(1);
}

echo "\n=================================\n";
echo "  Installation réussie avec PIE \n";
echo "=================================\n";

