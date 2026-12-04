{ config, lib, ... }:

{
  users = {
    users = {
      dietr1ch = {
        description = "Dietrich Daroch";

        # Generated with mkpasswd --method=sha-512
        initialHashedPassword = "$6$FL76CYUYPb0ZZpuY$3qDRdKMJfX2/4z1Ty6hCzWq/TmG4KkcPvu68buymIS39oENJVIF2KsN9Mo9sOdjbj5.77cTg3lhQY1ujgjOZn0";

        uid = 1337;
        isNormalUser = true;
        linger = true;

        extraGroups = [
          "wheel" # Enable ‘sudo’ for the user.
          "users" # Regular users
          "phys" # Users with physical access
        ]
        ++ lib.optionals config.hardware.i2c.enable [ "i2c" ]
        ++ lib.optionals config.hardware.openrazer.enable [ "openrazer" ] # Allow interacting with the openrazer daemon
        ++ lib.optionals config.services.pipewire.enable [ "audio" ] # Allow playing music
        ++ lib.optionals config.programs.gamemode.enable [ "gamemode" ] # Run games
        ++ lib.optionals config.programs.wireshark.enable [ "wireshark" ] # Allow capturing network traffic
        ++ lib.optionals config.virtualisation.libvirtd.enable [ "libvirtd" ] # Manage libvirt VMs
        ++ lib.optionals config.services.kubo.enable [ config.services.kubo.group ] # Allow using IPFS/kubo
        ++ lib.optionals config.networking.networkmanager.enable [ "networkmanager" ]
        ++ map (x: "netbird-${x}") (lib.attrNames config.services.netbird.clients);

        openssh.authorizedKeys.keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE9dq6A5RuKMN7aQkkaDU66DrHf+XYWM6Ligk2R8ufza dietr1ch@flock"
          "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDWm2ClFtmfxNJ3hzl5CsoiZK02TJImw1WGXibC+85wf1BXor7Vd0xaVNI+usAn1Kc1vogrfAc6P0wAh4GvUlmnNTk+gEsMR54nOHPQ9zE9Bl3u8136IMUX0uZy+TqdpCfCQC34MjroAtCEpNbwmPy0BvraTA8VXzX3B1UAA5brmNEJOCV3W4EooQMG3BLXI9KeGgsGQsAOp2j8utQ61OBZT92wOxAfymB7NZSJsd+kwpSehgYqk1gdugLWqU3np3UGy431KvUyxZ5Ou9PwAgEylhvnWEy9SMUnMlzVJZ1fuVqdxNVL//WS3/lflexTM8SxQuLx1H/dc9/O1pCbNH8VL2FsZAYM7XpZJU6hNux7Eq8WvqQcS/Wwz6koYYIn6CjYoUPgnsLqkwLOkuwPgeDWnBKHymclLKOuOcL9ljL7/1ph4/D2PjhDJ25h0OXUn0mzhUSMx9Zq04gEX3bAWQh59UX630T2L04vIwi3aofRXBNvL7u2MKEx7w6I3/v2ldXzi2ckmEQdsLGY96PkSL/bij40bXErPGo1dj9gLz2PRw1KRGcBWS3w4ibcg4IHT/A9xwwVljx/Vlk+iqLxileOu02vsegm/G25nRq1KKFUkRn2CgNUK4bMeIlplXRR8C+YuocvOsuJoYWD4MfKe8y5oJ8H3yKDSt4NIKhEIwDRtw== dietr1ch@flock"
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJwzvK1/wSXxLikDSrXZ23WEzDHv7koRbxuvt0czzocH dietr1ch@raft"
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKxM4zgsCOwr6J7Ci1PKyUoI2CL4eL4QSrR6LnfSILXz dietr1ch@nuerburgring"

          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA2DTbQTAQrBEH7mkRu2R9kZ7vwViKqUr7eYQsJV6203 dietr1ch@sigabrt"
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMtQhzl7ihtsn0LMXhcKcjLnqQpoGS+D2vwz4OMkTBck dietr1ch@sigterm"
          "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCL+nRz4CnpvikjCbOtyMpgczN47GfiwQZS3RbKvfxE+mlgmJ2dq3RUs+wHxFu4hKHuGK4XQBqyGofMPK5LmqOSJlgHJchL+m+zQ0qZAs2LmSmdqC7P4zUcloaqHXizQsfAsHPwLyFGgiT5QVUigDLeJXxCemEVCuJUS7+NXWZrRs1en3N9K2p4XiTp6a/Ck3GEGx+jBHtXYYWd3cffXX9lnpjCGE46GLQe+IQYrLuBeLNoTp2M9yKyyKFRtaG5TItj0AZ9pBdqBlqNYcMTCDcDvyzP0n/yT1ZaigjtaE1bSqf2fAL2WRe1o7cmuwwzkXHDlhbmTXO+Ye5wuNuUVhfh/37X5oNU9OujzaIsiOObkIdoU/JUxID3Gk7ntnw27U7qMgGITGCCR/YHDg1cd3jkSi3gKX8nmcFq81a4yvCo4kabsL1K72fTV1oRHYwF8EKhXWO8fWOKXey4EDRa3nPLu1XiIq/FhIJjkH+FCsxjaxHl69W0F0dLB0fIUNzPJKNokrdBx51a3p2kIHbjwyQSQcb1gdtMk2KptUWqonrFidhlBZX66qinGWajNaoTqoGiHU0hHoO7O7T9JoHcuUwOS4CjWw+pnA4HfpcmEnZIKF/S7nfxzZYdS4QqBqDYlhnhwblurGuAr/V+OrKCXX3VtQrMUJEwercFg7S7swfGyQ== dietr1ch@sigterm"
        ];
      };
    };
  };

  services = {
    # https://search.nixos.org/options?channel=unstable&query=services.postgresql
    postgresql = {
      ensureUsers = [
        {
          name = "dietr1ch";
          ensureDBOwnership = true;
          ensureClauses = {
            # Grants superuser permissions
            superuser = false;

            # Grants createrole permissions
            createrole = true;
            # Grants createdb permissions
            createdb = true;
          };
        }
      ];
      ensureDatabases = [ "dietr1ch" ];
    }; # ..services.postgresql

    postgresqlBackup = {
      databases = [ "dietr1ch" ];
    }; # ..services.postgresqlBackup

    nginx = {
      # /etc/nginx/nginx.conf
      virtualHosts = {
        # dietr1ch.$HOSTNAME.$DOMAIN
        "dietr1ch.${config.networking.hostName}.${config.networking.domain}" = {
          serverAliases =
            [ ]
            ++ lib.optionals (config.networking.domain != "local") [
              # dietr1ch.$HOSTNAME.local
              # TODO: Announce the dietr1ch.$MACHINE.local on avahi
              "dietr1ch.${config.networking.hostName}.local"
            ];

          root = "/srv/web/users/dietr1ch";

          extraConfig = ''
            # Id (~/Projects/id/users/dietr1ch.nix)
            # --
            keepalive_timeout 300;
            sendfile           on;
            sendfile_max_chunk 10000M;
            tcp_nodelay       on;
            tcp_nopush on;
          '';
        };
      };
    }; # ..services.nginx
  }; # ..services

  networking = {
    extraHosts = ''
      127.0.0.1 dietr1ch.${config.networking.hostName}.${config.networking.domain}
    '';
  }; # ..networking
}
