#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    echo "Usage: $0 <folder> [output-file]" >&2
    exit 1
fi

folder="${1%/}"
output="${2:-combined_knowledge.txt}"

if [ ! -d "$folder" ]; then
    echo "Error: folder does not exist: $folder" >&2
    exit 1
fi

# Resolve the input folder to a physical absolute path.
folder_path="$(
    cd "$folder"
    pwd -P
)"

# Resolve the output file to a physical absolute path so it can be excluded
# even when generated inside the input folder.
output_directory="$(dirname "$output")"
output_filename="$(basename "$output")"

if [ ! -d "$output_directory" ]; then
    echo "Error: output directory does not exist: $output_directory" >&2
    exit 1
fi

output_path="$(
    cd "$output_directory"
    printf '%s/%s\n' "$(pwd -P)" "$output_filename"
)"

is_supported_text_file() {
    local file="$1"
    local basename
    local extension

    basename="$(basename "$file")"

    # Include common text files without an extension.
    case "$basename" in
        Dockerfile|Containerfile|Jenkinsfile|Makefile|Procfile|README|LICENSE|NOTICE)
            return 0
            ;;
    esac

    # Bash 3.2 on macOS does not support ${variable,,}.
    extension="${basename##*.}"
    extension="$(printf '%s' "$extension" | tr '[:upper:]' '[:lower:]')"

    case "$extension" in
        txt|text|md|markdown|csv|tsv|\
        json|jsonl|ndjson|xml|yaml|yml|toml|\
        ini|cfg|conf|config|properties|env|\
        tf|tfvars|hcl|\
        sh|bash|zsh|fish|\
        py|js|jsx|ts|tsx|java|groovy|gradle|go|rs|rb|php|\
        sql|graphql|gql|\
        html|htm|css|scss|less|vue|svelte|\
        tmpl|template|j2|jinja|jinja2|mustache|\
        log|rst|adoc)
            return 0
            ;;
        *)
            return 1
            ;;
    esac
}

: > "$output_path"

find "$folder_path" \
    \( -type d \( \
        -name .git -o \
        -name .svn -o \
        -name .hg -o \
        -name .terraform -o \
        -name .idea -o \
        -name .vscode -o \
        -name .vs -o \
        -name .venv -o \
        -name venv -o \
        -name env -o \
        -name .env -o \
        -name .direnv -o \
        -name node_modules -o \
        -name bower_components -o \
        -name vendor -o \
        -name __pycache__ -o \
        -name .pytest_cache -o \
        -name .mypy_cache -o \
        -name .ruff_cache -o \
        -name .hypothesis -o \
        -name .tox -o \
        -name .nox -o \
        -name .cache -o \
        -name .gradle -o \
        -name .m2 -o \
        -name .next -o \
        -name .nuxt -o \
        -name .svelte-kit -o \
        -name .angular -o \
        -name .parcel-cache -o \
        -name .turbo -o \
        -name dist -o \
        -name build -o \
        -name target -o \
        -name coverage -o \
        -name htmlcov \
    \) -prune \) -o \
    -type f -print |
    LC_ALL=C sort |
    while IFS= read -r file; do
        file_path="$(
            cd "$(dirname "$file")"
            printf '%s/%s\n' "$(pwd -P)" "$(basename "$file")"
        )"

        # Do not include the generated output file in itself.
        if [ "$file_path" = "$output_path" ]; then
            continue
        fi

        # Skip common generated and operating-system metadata files.
        case "$(basename "$file_path")" in
            .DS_Store|Thumbs.db|desktop.ini|.terraform.lock.hcl|.coverage)
                continue
                ;;
        esac

        if ! is_supported_text_file "$file_path"; then
            continue
        fi

        relative_path="${file_path#"$folder_path"/}"

        printf '\n===== BEGIN FILE: %s =====\n\n' \
            "$relative_path" >> "$output_path"

        cat "$file_path" >> "$output_path"

        printf '\n\n===== END FILE: %s =====\n' \
            "$relative_path" >> "$output_path"
    done

echo "Combined file created: $output_path"
echo "Excluded common VCS, IDE, cache, dependency, virtual-environment, and build directories."
echo "Included .github content."
echo "Only supported text-file types were included."
