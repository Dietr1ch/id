{ ... }:

# Generate keys with,
#
#    ```fish
#    begin
#      sudo mkdir -p /root/.secrets/ssh
#      sudo ssh-keygen \
#          -a '128' \
#          -t 'rsa' \
#          -b '4096' \
#          -C "nix_remote@$(hostname)" \
#          -f /root/.secrets/ssh/nix_remote
#    end
#    ```
{
  programs = {
    ssh = {
      knownHosts = {
        "flock" = {
          extraHostNames = [
            "flock.m.daroch.dev"
            "flock.local"
          ];
          publicKey = "";
        }; # ..programs.ssh.knownHosts."flock"
      }; # ..programs.ssh.knownHosts
    }; # ..programs.ssh
  }; # ..programs

  services = {
    openssh = {
      knownHosts = {
        "flock" = {
          extraHostNames = [
            "flock.m.daroch.dev"
            "flock.local"
          ];
          publicKey = "";
        }; # ..services.openssh.knownHosts."flock"
      }; # ..services.openssh.knownHosts
    }; # ..services.openssh
  }; # ..services
}
