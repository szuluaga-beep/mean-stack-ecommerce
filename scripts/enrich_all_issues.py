#!/usr/bin/env python3
"""
Script para enriquecer todos los 40 issues con formato de historias de usuario
Repositorio: szuluaga-beep/mean-stack-ecommerce
"""

import subprocess
import json
import os
import tempfile

OWNER = "szuluaga-beep"
REPO = "mean-stack-ecommerce"

def load_issues_data():
    """Carga datos de issues desde JSON"""
    with open('scripts/all_issues_data.json', 'r', encoding='utf-8') as f:
        return json.load(f)['issues']

def create_issue_body(data):
    """Crea el body de un issue en formato de historia de usuario"""
    body = f"# {data['title']}\n\n"
    body += "### 👤 Usuario\n"
    body += f"**Como** {data['role']}\n"
    body += f"**Quiero** {data['action']}\n"
    body += f"**Para** {data['value']}\n\n"
    body += "---\n\n"
    body += "### ✅ Criterios de Aceptación\n"
    
    for scenario in data['scenarios']:
        body += f"- **Escenario:** {scenario['name']}\n"
        body += f"  - **Dado que** {scenario['given']}\n"
        body += f"  - **Cuando** {scenario['when']}\n"
        body += f"  - **Entonces** {scenario['then']}\n\n"
    
    body += "---\n\n"
    body += "### 📋 Notas de Implementación\n"
    for note in data['notes']:
        body += f"* {note}\n"
    
    return body

def update_issue(issue_number, body):
    """Actualiza un issue con el body proporcionado"""
    try:
        # Crear archivo temporal
        with tempfile.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, encoding='utf-8') as f:
            f.write(body)
            temp_file = f.name
        
        # Ejecutar comando gh
        cmd = [
            'gh', 'issue', 'edit', str(issue_number),
            '--repo', f'{OWNER}/{REPO}',
            '--body-file', temp_file
        ]
        
        result = subprocess.run(cmd, capture_output=True, text=True)
        
        # Limpiar archivo temporal
        os.unlink(temp_file)
        
        if result.returncode == 0:
            print(f"✓ Issue #{issue_number} actualizado")
            return True
        else:
            print(f"✗ Error actualizando issue #{issue_number}: {result.stderr}")
            return False
    except Exception as e:
        print(f"✗ Error: {e}")
        return False

def main():
    print("Enriqueciendo todos los issues con formato de historias de usuario...")
    print()
    
    issues_data = load_issues_data()
    success_count = 0
    
    for issue_number, data in sorted(issues_data.items(), key=lambda x: int(x[0])):
        print(f"Actualizando issue #{issue_number}: {data['title']}")
        body = create_issue_body(data)
        if update_issue(issue_number, body):
            success_count += 1
    
    print()
    print(f"Completado! {success_count}/{len(issues_data)} issues actualizados")

if __name__ == "__main__":
    main()
