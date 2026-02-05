#!/usr/bin/env python3
"""
Скрипт для анализа и извлечения хэшей из логов Responder
"""
import re
import sys
from pathlib import Path

def extract_hashes(log_file):
    """Извлекает NTLMv2 хэши из логов Responder"""
    pattern = r'(\S+::\S+:\d+:\S+:\S+:::\S+)'
    hashes = []
    
    with open(log_file, 'r', errors='ignore') as f:
        for line in f:
            match = re.search(pattern, line)
            if match:
                hashes.append({
                    'hash': match.group(1),
                    'line': line.strip()
                })
    
    return hashes

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(f"Использование: {sys.argv[0]} <лог-файл>")
        sys.exit(1)
    
    log_file = sys.argv[1]
    if not Path(log_file).exists():
        print(f"Файл {log_file} не найден")
        sys.exit(1)
    
    print(f"Анализ файла: {log_file}")
    print("=" * 60)
    
    hashes = extract_hashes(log_file)
    
    if hashes:
        print(f"Найдено хэшей: {len(hashes)}")
        for i, h in enumerate(hashes, 1):
            print(f"\n{i}. Хэш: {h['hash'][:50]}...")
            print(f"   Контекст: {h['line'][:100]}...")
        
        # Сохраняем хэши в файл
        output = f"hashes-{Path(log_file).stem}.txt"
        with open(output, 'w') as f:
            for h in hashes:
                f.write(h['hash'] + '\n')
        print(f"\nХэши сохранены в {output}")
    else:
        print("Хэши не найдены")