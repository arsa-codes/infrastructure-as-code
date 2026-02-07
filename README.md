# 🎯 Infrastructure as Code (IaC) avec Terraform

## Description
Ce projet illustre le provisionnement automatisé d'une infrastructure Cloud (AWS) via Terraform.
L'objectif est de déployer un serveur web sécurisé de manière reproductible.

## Structure du projet
- **terraform/main.tf** : Définition des ressources (Instance EC2, Security Group).
- **terraform/variables.tf** : Paramétrage flexible (Région, Type d'instance).
- **terraform/outputs.tf** : Récupération des informations utiles après déploiement (IP).

## Concepts Clés (Bloc RNCP)

### 🏗️ Provisionnement
Plutôt que de cliquer manuellement dans la console AWS, nous décrivons l'état désiré dans `main.tf`.
Terraform se charge de créer, modifier ou détruire les ressources pour atteindre cet état via la commande :
`terraform apply`

### 🔄 Reproductibilité
Le code garantit que l'infrastructure est identique à chaque déploiement (Idempotence).
Si nous relançons ce code dans une autre région ou pour un autre client, nous obtiendrons exactement la même architecture.

### 🔒 Sécurité
La sécurité est définie "as code" (dans `aws_security_group`).
- Cela permet d'auditer les règles de pare-feu (Git history).
- Cela évite les erreurs humaines (ex: oublier de fermer un port).
- Exemple ici : Le port SSH (22) est restreint à une seule IP, et le HTTP (80) est ouvert à tous.

## Utilisation
```bash
cd terraform
terraform init
terraform plan
terraform apply
```
