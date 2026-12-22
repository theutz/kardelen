# Write Nix-pinned keys into an app-owned TOML config, keeping the rest.
#
# Keys in `pinned` (a JSON record; nested records recurse) are set; every
# other key keeps the value the app saved. A missing target is created
# (owner-only). A symlink at the target (e.g. an old home-manager link) is
# replaced by a regular file holding its contents, so the app can write it.
# The file is only rewritten when something changes. Comments are not
# preserved when it is rewritten (`to toml` drops them).

# Print each pinned leaf whose current value differs ("dotted.key: old -> new").
def report-drift [current: record, pinned: record, label: string, prefix: string = ""] {
  for key in ($pinned | columns) {
    let dotted = $"($prefix)($key)"
    let want = $pinned | get $key
    let have = $current | get -o $key
    if ($want | describe | str starts-with "record") {
      let sub = if ($have | describe | str starts-with "record") { $have } else { {} }
      report-drift $sub $want $label $"($dotted)."
    } else if $have != null and $have != $want {
      print $"mutableConfig: ($label): ($dotted): ($have | to nuon) -> ($want | to nuon)"
    }
  }
}

# Octal permission bits ("644") of `path`, read without platform-specific `stat`.
def octal-mode [path: path] {
  ls -l $path | get 0.mode | split chars | chunks 3 | each {|triplet|
    $triplet | enumerate | each {|c| if $c.item == "-" { 0 } else { [4 2 1] | get $c.index } } | math sum
  } | str join
}

def main [target: path, pinned: path, label: string] {
  let pins = open --raw $pinned | from json
  let is_link = ($target | path type) == "symlink"
  let current = if ($target | path exists) {
    open --raw $target | from toml
  } else {
    {}
  }

  report-drift $current $pins $label
  let merged = $current | merge deep $pins
  let fresh = not ($target | path exists)
  if $merged == $current and not $is_link and not $fresh {
    return
  }

  let dir = $target | path expand --no-symlink | path dirname
  mkdir $dir
  let tmp = $dir | path join $".mutable-config.(random chars --length 8)"
  $merged | to toml | save --force $tmp
  ^chmod (if $fresh or $is_link { "600" } else { octal-mode $target }) $tmp
  ^mv -f $tmp $target
}
