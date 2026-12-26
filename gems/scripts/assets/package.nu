#!/usr/bin/env nu

source ./live.nu

def resolve_latest_version [repo: string, prefix?: string, --retries: int = 3]: nothing -> any {
    let url = $"https://api.github.com/repos/($repo)/releases/latest"
    mut last_error = ""

    for attempt in 1..$retries {
        $last_error = try {
            let tag = (http get $url | get tag_name)
            if ($tag | is-empty) {
                error make {msg: "tag_name is empty"}
            }
            return $"($prefix | default '')($tag)"
        } catch {|e|
            $e.msg
        }

        print --stderr $"attempt ($attempt)/($retries) failed: ($last_error)"
        if $attempt < $retries { sleep 2sec }
    }

    error make {msg: $"no version for ($repo) after ($retries) attempts: ($last_error)"}
}

def pkgin [ package: list<string> ] {
    DEBIAN_FRONTEND=noninteractive x apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y --allow-downgrades ...$package
}

def pkgrm [ package: list<string> ] {
    DEBIAN_FRONTEND=noninteractive x apt remove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y ...$package
}

def pkgarm [] {
    DEBIAN_FRONTEND=noninteractive x apt autoremove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y
}

def pkgpurge [ package: list<string> ] {
    DEBIAN_FRONTEND=noninteractive x apt purge -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y ...$package
}

def pkgup [] {
    x apt update
}

def pkgupg [] {
    DEBIAN_FRONTEND=noninteractive x apt upgrade -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y --allow-downgrades
}

def pkgclean [] {
    x apt clean -y
}
