
# UniMart
### The University Commerce Network
One Campus. Endless Possibilities.

## Requirements
- Java JDK
- MySQL Server
- VS Code (or any Java IDE)

## Setup

1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```

2. Create the database:
   - Open MySQL Workbench.
   - Execute `backend/database/schema.sql`.

3. Configure MySQL credentials in:
   `backend/database/DatabaseConnection.java`

   Update the username and password according to your local MySQL setup.

4. Ensure MySQL Connector/J is available in:
   `backend/lib/`

## Compile

Run from the UniMart root directory:

```bash
mkdir -p out

javac -cp "backend/lib/mysql-connector-j-26.10.0.jar" \
-d out $(find backend -name "*.java")
```

## Run

```bash
java -cp "out:backend/lib/mysql-connector-j-26.10.0.jar" \
backend.main.UniMartApp
```

## Windows PowerShell

Run these commands from the UniMart root directory:

```powershell
New-Item -ItemType Directory -Force out | Out-Null
$javaFiles = Get-ChildItem backend -Recurse -Filter *.java |
    ForEach-Object { $_.FullName }
javac -cp "backend\lib\mysql-connector-j-26.10.0.jar" -d out $javaFiles
java -cp "out;backend\lib\mysql-connector-j-26.10.0.jar" backend.main.UniMartApp
```

## Concurrent purchase demonstration

After compiling, run the demo with an available product ID and two existing
buyer IDs. Both buyer threads attempt to purchase the same one-item listing;
the first purchase succeeds and the other is rejected.

```powershell
java -cp "out;backend\lib\mysql-connector-j-26.10.0.jar" `
    backend.main.PurchaseConcurrencyDemo 12 3 4
```

Replace `12`, `3`, and `4` with a product ID and two existing buyer IDs. The
demo writes to the database, so use records that are safe to test with.

## Notes
- Execute the schema before running the application.
- Each developer must configure their own MySQL credentials.
- The `out/` directory contains compiled files and should not be committed.
- Sample login credentials are available in `schema.sql`.
