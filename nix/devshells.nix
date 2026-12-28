{
  lib,
  inputs,
  ...
}: {
  perSystem = {
    config,
    inputs',
    pkgs,
    system,
    ...
  }: {
    devshells.default = {
      commands =
        [
          {
            # Local GitHub Actions runner.  Run the `nix` job with `act -j
            # nix`.
            category = "testing";
            package = pkgs.act;
          }

          {
            name = "act-privileged";
            category = "testing";
            help = "Run `act` with sufficient privileges to launch systemd and create bind mounts";
            command = ''
              declare -a container_options=(
                -v /sys/fs/cgroup:/sys/fs/cgroup:ro
                --tmpfs /tmp
                --tmpfs /run
                --cap-add SYS_ADMIN
                --security-opt 'unmask=/proc/*'
                --entrypoint /sbin/init
              );

              if [[ -c /dev/kvm ]]; then
                container_options+=(--device /dev/kvm)
              fi

              DOCKER_HOST="''${DOCKER_HOST:-unix:///run/podman/podman.sock}" \
                exec -a "$0" act --container-options "''${container_options[*]@Q}" "$@"
            '';
          }

          {
            name = "fmt";
            category = "linting";
            help = "Lint and format this project's shell and Nix code";
            command = ''
              exec ${config.treefmt.build.wrapper}/bin/treefmt "$@"
            '';
          }

          {
            name = "mkoptdocs";
            category = "maintenance";
            help = "Generate NixOS and Home Manager module options documentation";
            command = ''
              install_docs() {
                local pkgname="$1"
                shift

                local output="$1"
                shift

                docs="$(${pkgs.nix}/bin/nix "$@" build --print-out-paths --no-link "''${PRJ_ROOT}#''${pkgname}")" || exit

                local path
                local seen=0
                while read -r path; do
                  seen="$((seen + 1))"
                  if [ "$seen" -gt 1 ]; then
                    printf 1>&2 -- 'error: more than one output path...\n'
                    exit 1
                  fi
                  install -Dm0644 "$path" "$output"
                done <<DOCS
              $docs
              DOCS
              }

              install_docs nixosDocs "''${PRJ_ROOT}/doc/nixos-modules.md"
              install_docs homeManagerDocs "''${PRJ_ROOT}/doc/home-modules.md"
            '';
          }
        ]
        ++ lib.optional (lib.hasAttr system inputs.nixos-shell.packages) {
          category = "dev";
          package = inputs'.nixos-shell.packages.nixos-shell;
          help = "Spawn lightweight NixOS VMs in a shell";
        };

      devshell = {
        packages = with pkgs; [gnumake gzip];
        packagesFrom = [config.packages.anything-sync-daemon];
      };
    };

    treefmt = {
      programs.alejandra.enable = true;
      programs.shellcheck.enable = true;

      settings.formatter.shellcheck = {
        includes = [
          "common/anything-sync-daemon.in"
          "common/asd-mount-helper"
        ];

        options = [
          # Follow `source` statements even when the file is not specified as
          # input.
          "-x"
        ];
      };

      flakeFormatter = true;
      projectRootFile = "flake.nix";
    };
  };
}
