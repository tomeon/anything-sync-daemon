## services\.asd

Configuration for anything-sync-daemon (` asd `)\.



*Type:*
submodule



*Default:*

```nix
{ }
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.enable



Whether to enable the ` anything-sync-daemon ` service\.



*Type:*
boolean



*Default:*

```nix
false
```



*Example:*

```nix
true
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.package



Package providing the ` anything-sync-daemon ` executable\.



*Type:*
package



*Default:*
The ` anything-sync-daemon ` package from this flake\.

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.backupLimit



Number of crash-recovery archives to keep\.  When non-null, it
will be injected into the ` anything-sync-daemon `
configuration file as the value of the ` BACKUP_LIMIT `
variable\.



*Type:*
null or (unsigned integer, meaning >=0)



*Default:*

```nix
null
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.configFile



The generated ` anything-sync-daemon ` configuration
file used as ` ASDCONF ` in the generated
` anything-sync-daemon ` services\.



*Type:*
absolute path *(read only)*



*Default:*

```nix
<derivation asd.conf>
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.debug



Whether to enable debugging output for the ` asd.service `
and ` asd-resync.service ` services\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.extraConfig



Additional contents for the ` anything-sync-daemon `
configuration file\.



*Type:*
strings concatenated with “\\n”



*Default:*

```nix
""
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.resyncTimer



The amount of time to wait before syncing back to the disk\.

Takes a [` systemd.time(7) `](https://www.freedesktop.org/software/systemd/man/systemd.time.html) time span\. The time unit defaults
to seconds if omitted\.



*Type:*
non-empty string



*Default:*

```nix
"1h"
```



*Example:*

```nix
"1h 30min"
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.sudoRules



Rules appropriate for inclusion in the NixOS
` security.sudo.extraRules ` list when ` useOverlayFS ` is in
effect\.



*Type:*
list of unspecified value *(read only)*



*Default:*

```nix
[
  {
    commands = [
      {
        command = "/nix/store/2vvyfqlfyci6bv93nd1dfxj2q1k6hgaj-anything-sync-daemon-6.0.0/bin/asd-mount-helper";
        options = [
          "NOPASSWD"
          "SETENV"
        ];
      }
    ];
    users = [
      "ignored"
    ];
  }
]
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.sudoUsers



List of users that are allowed commands matching those specified in
` sudoRules.commands `\.



*Type:*
(list of non-empty string) or non-empty string convertible to it



*Default:*

```nix
[ ]
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.useOverlayFS



Enable the use of overlayfs to improve sync speed even further
and use a smaller memory footprint\.

When enabled, the ` USE_OVERLAYFS ` variable will be set to
` 1 ` in the ` anything-sync-daemon ` configuration file;
otherwise it will be set to ` 0 `\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)



## services\.asd\.whatToSync



List of paths to synchronize from volatile to durable storage\.
Will be injected into the ` anything-sync-daemon `
configuration file as the value of the ` WHATTOSYNC ` array
variable\.

**Note:** The ` anything-sync-daemon ` configuration file is a Bash
script\.  Please ensure that you appropriately shell-quote entries
in the ` whatToSync ` list\.



*Type:*
list of absolute path



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  "\"\${XDG_CACHE_HOME}/something-or-other\""
  "~/.stuff"
]
```

*Declared by:*
 - [nix/home-modules\.nix](/nix/home-modules.nix)


