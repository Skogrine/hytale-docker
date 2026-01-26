#!/bin/bash
set -e

CONFIG_FILE="/opt/hytale/config.json"
CONFIG_TEMPLATE="/opt/hytale/config.json.template"

# Fonction pour créer le fichier de configuration initial si nécessaire
create_config_if_missing() {
    if [ ! -f "${CONFIG_FILE}" ]; then
        echo "📝 Creation of the initial config.json file..."
        cat > "${CONFIG_FILE}" <<'EOF'
{
  "Version": 3,
  "ServerName": "Hytale Server",
  "MOTD": "",
  "Password": "",
  "MaxPlayers": 100,
  "MaxViewRadius": 32,
  "LocalCompressionEnabled": false,
  "Defaults": {
    "World": "default",
    "GameMode": "Adventure"
  },
  "ConnectionTimeouts": {
    "JoinTimeouts": {}
  },
  "RateLimit": {},
  "Modules": {
    "PathPlugin": {
      "Modules": {}
    }
  },
  "LogLevels": {},
  "Mods": {},
  "DisplayTmpTagsInStrings": false,
  "PlayerStorage": {
    "Type": "Hytale"
  },
  "AuthCredentialStore": {
    "Type": "Encrypted",
    "Path": "auth.enc"
  }
}
EOF
    fi
}

# Fonction pour mettre à jour le config.json avec les variables d'environnement
update_config() {
    echo "🔧 Updated configuration with environment variables..."
    
    # Vérifier que jq est installé
    if ! command -v jq &> /dev/null; then
        echo "⚠️ jq is not installed, impossible to modify the configuration"
        return 1
    fi
    
    # Créer une copie temporaire
    TMP_CONFIG=$(mktemp)
    cp "${CONFIG_FILE}" "${TMP_CONFIG}"
    
    # Mettre à jour les valeurs avec jq
    jq --arg name "${SERVER_NAME}" \
       --arg motd "${MOTD}" \
       --arg pass "${PASSWORD}" \
       --argjson maxp "${MAX_PLAYERS}" \
       --argjson maxv "${MAX_VIEW_RADIUS}" \
       --arg world "${DEFAULT_WORLD}" \
       --arg mode "${DEFAULT_GAMEMODE}" \
       '
       .ServerName = $name |
       .MOTD = $motd |
       .Password = $pass |
       .MaxPlayers = $maxp |
       .MaxViewRadius = $maxv |
       .Defaults.World = $world |
       .Defaults.GameMode = $mode
       ' "${TMP_CONFIG}" > "${CONFIG_FILE}"
    
    rm -f "${TMP_CONFIG}"
    
    echo "✅ Updated Configuration:"
    echo "   - ServerName: ${SERVER_NAME}"
    echo "   - MOTD: ${MOTD:-"(vide)"}"
    if [ -n "${PASSWORD}" ]; then
        echo "   - Password: *****"
    else
        echo "   - Password: (None)"
    fi
    echo "   - MaxPlayers: ${MAX_PLAYERS}"
    echo "   - MaxViewRadius: ${MAX_VIEW_RADIUS}"
    echo "   - Default World: ${DEFAULT_WORLD}"
    echo "   - Default GameMode: ${DEFAULT_GAMEMODE}"
}

# Fonction pour créer les fichiers JSON manquants
create_default_files() {
    cd /opt/hytale
    
    # Créer bans.json s'il n'existe pas
    if [ ! -f "bans.json" ]; then
        echo "[]" > bans.json
        echo "✅ Bans.json file created"
    fi
    
    # Créer permissions.json s'il n'existe pas
    if [ ! -f "permissions.json" ]; then
        echo "{}" > permissions.json
        echo "✅ Created permissions.json file"
    fi
    
    # Créer whitelist.json s'il n'existe pas
    if [ ! -f "whitelist.json" ]; then
        echo "[]" > whitelist.json
        echo "✅ Created whitelist.json file"
    fi
}

# Exécution principale
main() {
    create_config_if_missing
    create_default_files
    update_config
}

main