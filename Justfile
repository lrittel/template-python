# The devshell exports the packages of its copier, which would shadow those of the
# generated projects.
unexport PYTHONPATH

[group("test")]
clean-test-projects:
    find test -mindepth 2 -maxdepth 2 -name files -type d -exec rm -rf {} +

[group("test")]
[positional-arguments]
_create-test-project name *EXTRA_ARGS:
    mkdir -p "test/{{ name }}/files"

    shift && \
        copier copy . "test/{{ name }}/files" --trust \
            "$@"

[group("test")]
create-test-projects: clean-test-projects
    # All features enabled.
    just _create-test-project all-features \
        --data description="Tests my template" \
        --data min_python_version='3.13' \
        --data project_name=all-features \
        --data root_module_name=all_features \
        --data use_commitizen=true \
        --data use_direnv=true \
        --data use_github_workflow=true \
        --data use_just=true \
        --data use_mkdocs=true \
        --data use_nix_flake=true \
        --data use_pre_commit=true \
        --data use_py_click=true \
        --data use_ruff=true \
        --data use_mypy=true \
        --data use_claude_code_hooks=true

    # No optional features enabled.
    just _create-test-project minimal-features \
        --data description="Tests my template" \
        --data min_python_version='3.10' \
        --data project_name=minimal-features \
        --data root_module_name=minimal_features \
        --data use_commitizen=false \
        --data use_direnv=false \
        --data use_github_workflow=false \
        --data use_just=true \
        --data use_mkdocs=false \
        --data use_nix_flake=false \
        --data use_pre_commit=false \
        --data use_py_click=false \
        --data use_ruff=false \
        --data use_mypy=false \
        --data use_claude_code_hooks=false

    # Newest Python version supported.
    just _create-test-project python-newest \
        --data description="Tests the newest Python version supported" \
        --data min_python_version='3.14' \
        --data project_name=python-newest \
        --data root_module_name=python_newest \
        --data use_commitizen=true \
        --data use_direnv=true \
        --data use_github_workflow=true \
        --data use_just=true \
        --data use_mkdocs=true \
        --data use_nix_flake=true \
        --data use_pre_commit=true \
        --data use_py_click=true \
        --data use_ruff=true \
        --data use_mypy=true \
        --data use_claude_code_hooks=true

    # Oldest Python version supported.
    just _create-test-project python-oldest \
        --data description="Tests the oldest Python version supported" \
        --data min_python_version='3.10' \
        --data project_name=python-oldest \
        --data root_module_name=python_oldest \
        --data use_commitizen=true \
        --data use_direnv=true \
        --data use_github_workflow=true \
        --data use_just=true \
        --data use_mkdocs=true \
        --data use_nix_flake=true \
        --data use_pre_commit=true \
        --data use_py_click=true \
        --data use_ruff=true \
        --data use_mypy=true \
        --data use_claude_code_hooks=true

[group("test")]
_run-test name:
    #!/usr/bin/env bash
    set -euxo pipefail

    test_dir="$(realpath "test/{{ name }}")"
    cd "$test_dir/files"

    # Keep just from falling back to this Justfile.
    export JUSTFILE_CEILING="$test_dir"
    "$test_dir/run_test.sh"

[group("test")]
run-tests: \
        clean-test-projects \
        create-test-projects
    #!/usr/bin/env bash
    set -euo pipefail

    status=0
    for d in test/*/; do
        name="$(basename "$d")"
        echo "=== $name"
        just _run-test "$name" || status=1
    done
    exit "$status"
