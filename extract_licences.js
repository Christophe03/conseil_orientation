const fs = require('fs');
const path = require('path');

const inputPath = path.join(__dirname, 'lib/datas/data.ts');
const outputPath = path.join(__dirname, 'lib/data/licence.json');

// Lire le fichier data.ts
const raw = fs.readFileSync(inputPath, 'utf8');

// Expression régulière plus robuste pour extraire tous les objets licence
const licenceRegex = /\{[\s\S]*?"nom"\s*:\s*"Licence[^"]*"[\s\S]*?\}[,\s]*/g;
const matches = raw.match(licenceRegex);

if (!matches) {
  console.error('Aucune licence trouvée.');
  process.exit(1);
}

// Nettoyer les objets pour enlever les virgules finales et les commentaires éventuels
const licences = matches.map(obj => {
  // Supprimer les commentaires JS/TS
  let clean = obj.replace(/\/\/.*$/gm, '');
  clean = clean.replace(/,\s*\}/g, '}'); // enlever virgule avant }
  return clean;
});

// Convertir chaque objet en JSON
const licencesJson = licences.map(str => {
  try {
    return JSON.parse(str);
  } catch (e) {
    // Si erreur, afficher l'objet problématique
    console.error('Erreur de parsing JSON pour :', str);
    return null;
  }
}).filter(Boolean);

// Écrire dans le fichier licence.json
fs.writeFileSync(outputPath, JSON.stringify(licencesJson, null, 2), 'utf8');
console.log(`Extraction terminée : ${licencesJson.length} licences écrites dans ${outputPath}`); 