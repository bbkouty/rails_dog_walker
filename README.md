# 🐕 Promenade de Chiens (Rails Project)

## 📌 Description

Ce projet est une application Rails simple qui modélise une plateforme de promenade de chiens :
- Des dogs (chiens)
- Des dogsitters (promeneurs)
- Des cities (villes, ici en Guinée)
- Des strolls (promenades reliant chiens ↔ dogsitters)
Chaque chien et dogsitter appartient à une seule ville, mais un dogsitter peut promener plusieurs chiens et inversement.
---

## 🚀 Installation du projet

1. Clone le projet :
```
git clone <GitHub Repo>
cd rails_dog_walker
```
2. Installe les dépendances :
```
bundle install
```
3. Crée la base de données et applique les migrations :
```
rails db:create
rails db:migrate
```
4. Remplis la base avec des données de test (villes de Guinée, dogsitters, dogs, strolls) :
```
rails db:seed
```
---

## 🐾 Exemple d’utilisation dans Rails Console

Lancer la console :
```
rails console
```
Quelques commandes utiles :
1. Villes disponibles
```
City.pluck(:city_name)
# => ["Conakry", "Labé", "Kankan", ...]
```
2. Un dogsitter et sa ville
```
dogsitter = Dogsitter.first
puts "#{dogsitter.name} habite à #{dogsitter.city.city_name}"
```
3. Un chien et sa ville
```
dog = Dog.first
puts "#{dog.name} est à #{dog.city.city_name}"
```
4. Les chiens promenés par un dogsitter
```
Dogsitter.first.dogs
```
5. Les dogsitters d’un chien
```
Dog.first.dogsitter
```
6. Afficher toutes les promenades
```
Stroll.all.each do |stroll|
  puts "#{stroll.dogsitter.name} promène #{stroll.dog.name} à #{stroll.dog.city.city_name}"
end
```
---

## ✅ Conclusion

Ce projet est un exercice pour :
- comprendre les **relations**  <mark>has_many :through</mark>
- travailler avec des **données réelles** (villes de Guinée)
- manipuler les associations en **Rails Console**
---