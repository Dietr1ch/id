{ config, ... }:

let
  user = "dietr1ch";
  bot = "${user}-bot";
  shared_group = "${user}-shared";
  uid_bot_offset = 10000;
  uid_shared_offset = 20000;
in
{
  users = {
    users = {
      "${user}" = {
        extraGroups = [
          "agents" # Users with agents (and their agents)
          shared_group
        ]; # ..users.users."${user}".extraGroups
      }; # ..users.users."${user}"

      "${bot}" = {
        description = "${user}'s bot";

        uid = config.users.users.${user}.uid + uid_bot_offset;
        isSystemUser = true;

        # NOTE: This pretends that $USER is homed at /home/$USER
        home = "/home/.${user}";
        createHome = true;
        homeMode = "750";

        group = bot;
        extraGroups = [
          "agents"
          shared_group
        ];

        openssh.authorizedKeys.keys = [
          # "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCoOE3o8GYRARDQiTHy9+oeGnWCJh2iwwMuOuoufJawn36cqTVMnnd0JNL89XN0RlJTbY8WzlHrr9vZ3cc0VMF+dumi80ki99Pw2wlb946STy2GvSckS5IJvkkwoIHGSPJJObkGMEfTCHHWilST9ckQ5RUpcI54mcxmx0hYthWwE2B6I+Cojf8PiFPh7kt3G+5Flgt0Kgy2PuXPsbHV9PRmR64wRno71zW3ZbLJL/giExEUir1+o6WTubEIR+4DTakxJMWG6clO2pjxrsZSIhsvmJkrSifI2X9NthbzDsXHL8pjp+W0MgHkRAsNtzt4vcLlo77xt3SB28jtXKf6sZKAsgWMXFktm8XvKNk9E0zqSPl6PtG1Gj9Swh10j2btUrO016DtpiBVuHdQ5TGgNOkLBD9HblZ7k+L83+nDNtY7Xtnhiy0ExfgrSUEnevLZwkxJPF0/jFu8bY96sfcNTsoiMjWWxPaLSNPrzzbd6ZnXCs2NEiyO/gYkgLDGqzXKxAQgNk4S2MJQAVSgA6PviTSkrGBZdBLZtsx9BknBqaiU81/7noMzDZisU4lShg/QZhsmSq7fqzhzYOJq4GbS1eJMABzBfokPjiRQWLPjlkqgobS++ZLnP6Z7EZIbQpEdUeWLWO2bg1NdRFOUj6rAX6K5i5uzTUUBUt1GJcFBIi5RjQ== dietr1ch-bot@flock"
        ];
      }; # ..users.users."${bot}"
    }; # ..users.users

    groups = {
      "${bot}" = {
        gid = config.users.users.${user}.uid + uid_bot_offset;

        members = [
          user
          bot
        ]; # ..users.groups."${bot}".members
      }; # ..users.groups."${bot}"

      "${shared_group}" = {
        gid = config.users.users.${user}.uid + uid_shared_offset;

        members = [
          user
          bot
        ]; # ..users.groups."${bot}".members
      }; # ..users.groups."${shared_group}"
    }; # ..users.groups

  }; # ..users

  systemd = {
    # https://search.nixos.org/options?channel=unstable&query=systemd.tmpfiles
    tmpfiles = {
      settings = {
        # /etc/tmpfiles.d/
        "11-agents" = {
          "/agents/${user}" = {
            d = {
              mode = "2770";
              user = bot;
              group = shared_group;
            };
          }; # ..systemd.tmpfiles.settings."11-agents"."/agents/${user}"
        }; # ..systemd.tmpfiles.settings."11-agents"
      }; # ..systemd.tmpfiles.settings
    }; # ..systemd.tmpfiles

    # https://search.nixos.org/options?channel=unstable&query=systemd.slices
    slices = {
      # user-$BOT_UID.slice
      "user-${toString config.users.users.${bot}.uid}" = {

        # https://www.freedesktop.org/software/systemd/man/systemd.slice.html
        # https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html
        sliceConfig = {
          # https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html#MemoryMax=bytes
          MemoryMax = "70%";
          # https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html#CPUWeight=weight
          CPUWeight = 60;
          # https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html#IOWeight=weight
          IOWeight = 60;
        }; # ..systemd.slices."$BOT-$BOT_UID".sliceConfig
      }; # ..systemd.slices."$BOT-$BOT_UID"
    }; # ..systemd.slices
  }; # ..systemd

  security = {
    sudo = {
      # https://search.nixos.org/options?channel=unstable&query=security.sudo.extraRules
      extraRules = [
        {
          users = [ "${user}" ];
          runAs = "${bot}";
          commands = [ "ALL" ];
          options = [ "NOPASSWD" ];
        }
      ]; # ..security.sudo.extraRules
    }; # ..security.sudo

    sudo-rs = {
      # https://search.nixos.org/options?channel=unstable&query=security.sudo-rs.extraRules
      extraRules = [
        {
          users = [ "${user}" ];
          runAs = "${bot}";
          commands = [
            {
              command = "ALL";
              options = [ "NOPASSWD" ];
            }
          ];
        }
      ]; # ..security.sudo-rs.extraRules
    }; # ..security.sudo-rs
  }; # ..security
}
