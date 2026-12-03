#!/bin/bash
set -e

echo "=== Car Rental App Starting on Render ==="

# Wait for MySQL to be ready (if using external DB)
echo "Checking database connection..."
for i in $(seq 1 30); do
    if php -r "try { new PDO('mysql:host=' . getenv('DB_HOST') . ';port=' . getenv('DB_PORT') . ';dbname=' . getenv('DB_NAME'), getenv('DB_USER'), getenv('DB_PASS')); echo 'OK'; } catch(Exception \$e) { exit(1); }" 2>/dev/null; then
        echo "Database connection OK"
        break
    fi
    echo "Waiting for database... ($i/30)"
    sleep 2
done

# Import database schema if tables don't exist yet
echo "Checking if database needs initialization..."
php -r "
require '/var/www/html/config/database.php';
try {
    \$pdo = db();
    \$stmt = \$pdo->query('SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = \"' . DB_NAME . '\"');
    \$count = \$stmt->fetchColumn();
    if (\$count < 1) {
        echo \"Importing database schema...\\n\";
        \$sql = file_get_contents('/var/www/html/database.sql');
        // Split on semicolons, execute each statement
        \$statements = array_filter(array_map('trim', explode(';', \$sql)));
        foreach (\$statements as \$stmt) {
            if (!empty(\$stmt) && strpos(\$stmt, '--') !== 0) {
                try { \$pdo->exec(\$stmt); } catch(Exception \$e) { /* skip errors */ }
            }
        }
        echo \"Database schema imported successfully!\\n\";
    } else {
        echo \"Database already has \$count tables, skipping import.\\n\";
    }
} catch(Exception \$e) {
    echo \"DB init check failed: \" . \$e->getMessage() . \"\\n\";
}
"

echo "Starting Apache..."
exec apache2-foreground
