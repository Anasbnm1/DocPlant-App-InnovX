#!/usr/bin/env python
"""
Script de test pour vérifier que le backend répond correctement.
"""
import requests
import sys
from pathlib import Path

# Trouvez une image de test dans le dossier Kaggle_PlantVillage
test_image_path = None
for image_file in Path("Kaggle_PlantVillage").glob("*/*.jpg"):
    test_image_path = str(image_file)
    break

if not test_image_path:
    print("❌ Aucune image de test trouvée dans Kaggle_PlantVillage/")
    sys.exit(1)

print(f"🖼️  Image de test trouvée: {test_image_path}")

# Testez la connexion au backend
backend_url = "http://172.60.0.221:8000"
print(f"\n🔄 Test de connexion à {backend_url}...")

try:
    # Test 1: Vérifier que le serveur répond
    response = requests.get(f"{backend_url}/docs", timeout=5)
    print(f"✅ Serveur accessible (status: {response.status_code})")
except Exception as e:
    print(f"❌ Impossible de contacter le serveur: {e}")
    print(f"   Assurez-vous que uvicorn tourne: python -m uvicorn api:app --reload")
    sys.exit(1)

# Test 2: Envoyez une image pour diagnostic
print(f"\n🔍 Envoi de l'image pour diagnostic...")
try:
    with open(test_image_path, "rb") as f:
        files = {"file": f}
        response = requests.post(f"{backend_url}/predict", files=files, timeout=30)
    
    print(f"Status: {response.status_code}")
    print(f"Response body: {response.text[:500]}")  # Affiche les 500 premiers caractères
    
    if response.status_code == 200:
        data = response.json()
        print(f"✅ Diagnostic reçu:")
        print(f"   Classe: {data.get('primary_diagnosis', 'N/A')}")
        print(f"   Confiance: {data.get('confidence', 'N/A')}%")
        print(f"   Conseil: {data.get('advice', 'N/A')}")
    else:
        print(f"❌ Erreur serveur (status {response.status_code})")
        print(f"   Message: {response.text}")
        
except Exception as e:
    print(f"❌ Erreur lors de l'envoi: {e}")
    sys.exit(1)

print("\n✅ Test terminé avec succès!")
