# claude-plugin justfile

# Default recipe - list available commands
default:
    @just --list

# Dry-run the plugin tag (shows what would be tagged without creating it)
release-dry:
    claude plugin tag --dry-run ./cli

# Create and push the release tag (cli--v{version})
release:
    claude plugin tag --push ./cli
