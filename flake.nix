{
  description = "kubernetes cluster utils devshell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          system = system;
          config.allowUnfree = true;
        };

        opentofu = pkgs.stdenvNoCC.mkDerivation {
          name = "opentofu";
          src = pkgs.fetchurl (
            {
              x86_64-linux = {
                url = "https://github.com/opentofu/opentofu/releases/download/v1.13.11/tofu_1.13.11_linux_amd64.zip";
                sha256 = "3bbd03884e96daa05e11c94ae3d785ba4506d945993c636868eb9b847e3298ba";
              };
              aarch64-linux = {
                url = "https://github.com/opentofu/opentofu/releases/download/v1.13.11/tofu_1.13.11_linux_arm64.zip";
                sha256 = "9ac9aba534832edfa9d667a818841374ec04c3355dd22d746fc3ca66a50f4c6a";
              };
              x86_64-darwin = {
                url = "https://github.com/opentofu/opentofu/releases/download/v1.13.11/tofu_1.13.11_darwin_amd64.zip";
                sha256 = "52cb9745f7d2c0c60429afa2f775c5462345baed6888168c1df42b8ac32d873e";
              };
              aarch64-darwin = {
                url = "https://github.com/opentofu/opentofu/releases/download/v1.13.11/tofu_1.13.11_darwin_arm64.zip";
                sha256 = "4566b9368d342ea4761705f2b617a05af78fac37970aa9e7b572bd5027c50449";
              };
            }
            .${system}
          );
          nativeBuildInputs = [ pkgs.unzip ];
          sourceRoot = ".";
          installPhase = "install -Dm755 tofu $out/bin/tofu";
        };

        tofu = pkgs.writeShellApplication {
          name = "tofu";
          runtimeInputs = [
            pkgs.git
            pkgs.sops
          ];
          text = ''
            dir="$(git rev-parse --show-toplevel)/terraform"
            tfvars="$dir/terraform.sops.tfvars"
            chdir=("-chdir=$dir")
            for arg in "$@"; do
              case "$arg" in -chdir=*) chdir=() ;; esac
            done
            args=("$@")
            for i in "''${!args[@]}"; do
              case "''${args[i]}" in
                -*) ;;
                plan | apply | destroy | import | refresh | console)
                  exec ${opentofu}/bin/tofu "''${chdir[@]}" "''${args[@]:0:i+1}" -var-file=<(sops decrypt "$tfvars") "''${args[@]:i+1}"
                  ;;
                *) break ;;
              esac
            done
            exec ${opentofu}/bin/tofu "''${chdir[@]}" "$@"
          '';
        };

        talosctl = pkgs.stdenvNoCC.mkDerivation {
          name = "talosctl";
          src = pkgs.fetchurl (
            {
              x86_64-linux = {
                url = "https://github.com/siderolabs/talos/releases/download/v1.14.8/talosctl-linux-amd64";
                sha256 = "cb13f4841d9c41763bf5e95a8a069bfac5d5e914bb99d4d0f3d53ce3b63a7ece";
              };
              aarch64-linux = {
                url = "https://github.com/siderolabs/talos/releases/download/v1.14.8/talosctl-linux-arm64";
                sha256 = "8ccbb38dce92262f72f1f520b19c64c1f74cae9f21e3419f86aaf170cb0083b0";
              };
              x86_64-darwin = {
                url = "https://github.com/siderolabs/talos/releases/download/v1.14.8/talosctl-darwin-amd64";
                sha256 = "45f25aa82328709acdc8e7533bce798a978dc3bcc04776a42f1662fedb33f983";
              };
              aarch64-darwin = {
                url = "https://github.com/siderolabs/talos/releases/download/v1.14.8/talosctl-darwin-arm64";
                sha256 = "36d7d40bed75ce03e9a8e78b782b7d56b75d819fe2fe27447388149e4ab83c84";
              };
            }
            .${system}
          );
          dontUnpack = true;
          installPhase = "install -Dm755 $src $out/bin/talosctl";
        };

        kubectl = pkgs.stdenvNoCC.mkDerivation {
          name = "kubectl";
          src = pkgs.fetchurl (
            {
              x86_64-linux = {
                url = "https://dl.k8s.io/release/v1.37.4/bin/linux/amd64/kubectl";
                sha256 = "dbb78632a3ce9f64c5dbe98bf4200d3063ef67f806745cdf95caf0e1497f4ca8";
              };
              aarch64-linux = {
                url = "https://dl.k8s.io/release/v1.37.4/bin/linux/arm64/kubectl";
                sha256 = "266da77a984d697e61062c7e37ddfee81b95804913ea7e564a9188a04784d871";
              };
              x86_64-darwin = {
                url = "https://dl.k8s.io/release/v1.37.4/bin/darwin/amd64/kubectl";
                sha256 = "c05ca5243893c412800aae8f5fbec76408775bc4df5bff20c0d174cc8a51f410";
              };
              aarch64-darwin = {
                url = "https://dl.k8s.io/release/v1.37.4/bin/darwin/arm64/kubectl";
                sha256 = "8d1fa50cc2f7d4bce004a0fd91c3e4d25cb4f8af4ba72c0ca2f6087c594b4e70";
              };
            }
            .${system}
          );
          dontUnpack = true;
          installPhase = "install -Dm755 $src $out/bin/kubectl";
        };

        deadvalues = pkgs.stdenvNoCC.mkDerivation {
          name = "deadvalues";
          src = pkgs.fetchurl (
            {
              x86_64-linux = {
                url = "https://github.com/guarnz/deadvalues/releases/download/v0.1.9/deadvalues_linux_amd64.tar.gz";
                sha256 = "1505dd03d7f5c78b3f26f5008611e0735da149193489067452ff62d7a30326e0";
              };
              aarch64-linux = {
                url = "https://github.com/guarnz/deadvalues/releases/download/v0.1.9/deadvalues_linux_arm64.tar.gz";
                sha256 = "24bb2ec63fec652eadb350fa2313081f590bf49e117114e125cbe5be411aee9c";
              };
              x86_64-darwin = {
                url = "https://github.com/guarnz/deadvalues/releases/download/v0.1.9/deadvalues_darwin_amd64.tar.gz";
                sha256 = "6aa8913160161da1a0e6683f0d7bd47c2b6e8e21cca9f21b33ef8022e3c86450";
              };
              aarch64-darwin = {
                url = "https://github.com/guarnz/deadvalues/releases/download/v0.1.9/deadvalues_darwin_arm64.tar.gz";
                sha256 = "b2de8a2658b84eb8491e9d857a046a9a1b0562a353e28d4e4ea2377bf164cf57";
              };
            }
            .${system}
          );
          sourceRoot = ".";
          installPhase = "install -Dm755 deadvalues $out/bin/deadvalues";
        };
      in
      {
        formatter = pkgs.nixfmt;

        # for CI
        packages.opentofu = opentofu;
        packages.tflint = pkgs.tflint;
        packages.kubeconform = pkgs.kubeconform;
        packages.crane = pkgs.crane;

        devShells.default = pkgs.mkShell {
          env = {
            TF_CLI_ARGS_plan = "-parallelism=1";
            TF_CLI_ARGS_apply = "-parallelism=1";
          };

          buildInputs = with pkgs; [
            actionlint
            age
            awscli2
            bws # bitwarden cli
            cilium-cli
            cmctl # cert-manager
            crane
            deadvalues
            fluxcd
            hubble
            jq
            just
            kopia
            kube-linter
            kubecolor
            kubeconform
            kubectl
            kubectl-cnpg
            kubectl-df-pv
            kubectl-doctor
            kubectl-example
            kubectl-neat
            kubectl-node-shell
            kubectl-view-secret
            kubectl-tree
            kubernetes-helm
            kustomize
            tflint
            tofu
            sops
            talosctl
            yq-go
          ];
        };
      }
    );
}
