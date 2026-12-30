plugin := "dean"
version := `jq -r .version dean/plugin.json`
zip_file := "dist/" + plugin + "-" + version + ".zip"

# List the commands
default:
    @just --list

# Check the package against ChatGPT's rules
check:
    @./scripts/check {{ plugin }}

# Build the ZIP to upload at https://platform.openai.com/plugins
zip: check
    @rm -rf dist && mkdir -p dist
    @cd {{ plugin }} && zip -q -r -X ../{{ zip_file }} . -x '.*' -x '*/.*'
    @echo "Built {{ zip_file }}:" && unzip -Z1 {{ zip_file }}
