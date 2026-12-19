{
  description = "infra_techsolutions devShell (Ansible, Docker, Vagrant)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            ansible
            sshpass
            docker-client
            docker-compose
            vagrant
            jq
            yq-go
          ];

          shellHook = ''
            export ANSIBLE_HOST_KEY_CHECKING="False"
            echo "Ansible: $(ansible --version 2>/dev/null | head -n 1)"
          '';
        };
      });
}