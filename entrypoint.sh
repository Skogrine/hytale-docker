#!/bin/bash
set -e

HYTALE_DIR="/opt/hytale"
HYTALE_JAR="${HYTALE_DIR}/HytaleServer.jar"
ASSETS_ZIP="${HYTALE_DIR}/Assets.zip"
CONFIG_FILE="${HYTALE_DIR}/config.json"
AUTH_FILE="${HYTALE_DIR}/auth.enc"

echo "=================================================="
echo "🎮 Serveur Hytale Docker"
echo "=================================================="

wait_for_oauth() {
    echo "⚠️  OAuth Authentication required!"
    echo ""
    echo "📋 Authentication instructions:"
    echo "   The server will start in interactive console mode"
    echo "   Type the following command in the console:"
    echo "   > auth login device"
    echo ""
    echo "   Then follow the OAuth instructions displayed"
    echo ""
    echo "Starting server in console mode..."
    echo ""
    
    # Create a temporary file with the auth command
    cat > /tmp/auth_commands.txt <<EOF
auth login device
EOF
    
    # Start the server with pre-filled auth command via stdin
    cd "${HYTALE_DIR}"
    timeout 600 java -Xms${JAVA_XMS} -Xmx${JAVA_XMX} \
        -jar "${HYTALE_JAR}" \
        --asset "${ASSETS_ZIP}" < /tmp/auth_commands.txt 2>&1 | tee /tmp/auth_output.log
    
    EXIT_CODE=$?
    
    if [ -f "${AUTH_FILE}" ]; then
        echo ""
        echo "✅ Authentication successful!"
        echo "   The auth.enc file has been created"
        return 0
    else
        echo ""
        echo "❌ Authentication failed"
        echo "   The auth.enc file was not created"
        echo ""
        echo "Please try again manually:"
        echo "   docker-compose run --rm hytale-server auth"
        exit 1
    fi
}

check_auth() {
    # Vérifier si le fichier auth.enc existe
    if [ -f "${AUTH_FILE}" ]; then
        echo "✅ Authentication file found: ${AUTH_FILE}"
        return 0
    fi
    
    return 1
}

# Fonction pour configurer le serveur
configure_server() {
    echo "🔧 Server configuration..."
    
    /configure.sh
    
    echo "✅ Configuration applied"
}

# Fonction principale
main() {
    # Vérification de l'existence des fichiers requis
    if [ ! -f "${HYTALE_JAR}" ]; then
        echo "❌ HytaleServer.jar not found in ${HYTALE_DIR}"
        echo "   Please mount the file in the container"
        exit 1
    fi
    
    if [ ! -f "${ASSETS_ZIP}" ]; then
        echo "❌ Assets.zip not found in ${HYTALE_DIR}"
        echo "   Please mount the file in the container"
        exit 1
    fi
    
    # Configuration du serveur
    configure_server
    
    # Gestion de l'authentification
    if ! check_auth; then
        echo ""
        echo "🔐 No authentication found"
        echo ""
        
        if [ "${HYTALE_AUTO_AUTH}" = "true" ]; then
            echo "Auto-authentication mode enabled..."
            wait_for_oauth
        else
            echo "⚠️  REQUIRED AUTHENTICATION"
            echo ""
            echo "To authenticate yourself, you have two options:"
            echo ""
            echo "Option 1 - Interactive authentication (RECOMMENDED):"
            echo "  docker-compose run --rm hytale-server auth"
            echo "  puis suivez les instructions OAuth à l'écran"
            echo ""
            echo "Option 2 - Automatic authentication at startup:"
            echo "  Reboot with: -e HYTALE_AUTO_AUTH=true"
            echo ""
            echo "Option 3 - Manual authentication in the container:"
            echo "  docker exec -it hytale-server bash"
            echo "  java -jar /opt/hytale/HytaleServer.jar auth login device"
            echo ""
            exit 1
        fi
    fi
    
    # Affichage de la configuration
    echo ""
    echo "📊 Current configuration:"
    echo "   Server Name: ${SERVER_NAME}"
    echo "   Port: ${HYTALE_PORT}"
    echo "   Max Players: ${MAX_PLAYERS}"
    echo "   Default World: ${DEFAULT_WORLD}"
    echo "   Gamemode: ${DEFAULT_GAMEMODE}"
    echo "   Memory: ${JAVA_XMS} - ${JAVA_XMX}"
    
    # Démarrage du serveur
    echo ""
    echo "🚀 Starting the Hytale server..."
    echo "=================================================="
    echo ""
    
    cd "${HYTALE_DIR}"
    exec java -Xms${JAVA_XMS} -Xmx${JAVA_XMX} \
        -jar "${HYTALE_JAR}" \
        --asset "${ASSETS_ZIP}" \
        "$@"
}

# Point d'entrée
case "$1" in
    start)
        main "${@:2}"
        ;;
    auth)
        echo "🔐 Starting OAuth authentication..."
        cd "${HYTALE_DIR}"
        java -jar "${HYTALE_JAR}" auth login device
        ;;
    config)
        configure_server
        echo "Configuration updated. Restart the container to apply."
        ;;
    bash|sh)
        exec /bin/bash
        ;;
    *)
        exec "$@"
        ;;
esac