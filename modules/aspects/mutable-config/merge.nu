# Write Nix-pinned keys into an app-owned config file, keeping the rest.
#
# Usage: merge <format> <target> <pinned.json> <label>
#
# Keys in `pinned` (a JSON record) are set; every other key keeps the value the
# app saved. A missing target is created (owner-only). A symlink at the target
# (e.g. an old home-manager link) is replaced by a regular file holding its
# contents, so the app can write it. The file is only rewritten when something
# changes, and each pinned key that drifted is reported.

# Report a pinned key whose value differs; `have`/`want` are already rendered.
def drift [label: string, key: string, have: string, want: string] {
  print $"mutableConfig: ($label): ($key): ($have) -> ($want)"
}

# Octal permission bits ("644") of `path`, read without platform-specific `stat`.
def octal-mode [path: path] {
  ls -l $path | get 0.mode | split chars | chunks 3 | each {|triplet|
    $triplet | enumerate | each {|c| if $c.item == "-" { 0 } else { [4 2 1] | get $c.index } } | math sum
  } | str join
}

# Atomically replace `target` with `text` when `changed`, or when the target is
# missing or a symlink.
def write-if-needed [target: path, text: string, changed: bool] {
  let is_link = ($target | path type) == "symlink"
  let fresh = not ($target | path exists)
  if not ($changed or $is_link or $fresh) {
    return
  }
  let dir = $target | path expand --no-symlink | path dirname
  mkdir $dir
  let tmp = $dir | path join $".mutable-config.(random chars --length 8)"
  $text | save --force $tmp
  ^chmod (if $fresh or $is_link { "600" } else { octal-mode $target }) $tmp
  ^mv -f $tmp $target
}

# TOML: nested records recurse. Comments are not preserved when the file is
# rewritten (`to toml` drops them).
def "main toml" [target: path, pinned: path, label: string] {
  let pins = open --raw $pinned | from json
  let current = if ($target | path exists) { open --raw $target | from toml } else { {} }
  report-toml-drift $current $pins $label
  let merged = $current | merge deep $pins
  write-if-needed $target ($merged | to toml) ($merged != $current)
}

def report-toml-drift [current: record, pinned: record, label: string, prefix: string = ""] {
  for key in ($pinned | columns) {
    let dotted = $"($prefix)($key)"
    let want = $pinned | get $key
    let have = $current | get -o $key
    if ($want | describe | str starts-with "record") {
      let sub = if ($have | describe | str starts-with "record") { $have } else { {} }
      report-toml-drift $sub $want $label $"($dotted)."
    } else if $have != null and $have != $want {
      drift $label $dotted ($have | to nuon) ($want | to nuon)
    }
  }
}

# btop.conf: flat `key = value` lines; strings quoted, booleans lowercase.
# Only pinned lines are rewritten, so btop's comments and order survive.
def btop-value [value: any] {
  match ($value | describe) {
    "string" => $"\"($value)\""
    "bool" => ($value | into string)
    _ => ($value | into string)
  }
}

def "main btop" [target: path, pinned: path, label: string] {
  let pins = open --raw $pinned | from json | transpose key value
    | update value {|row| btop-value $row.value }
  let lines = if ($target | path exists) { open --raw $target | lines } else { [] }

  let updated = $lines | each {|line|
    let parsed = $line | parse --regex '^(?<key>[A-Za-z0-9_]+) = (?<value>.*)$'
    let pin = if ($parsed | is-empty) { null } else {
      $pins | where key == $parsed.0.key | get -o 0
    }
    if $pin == null or $parsed.0.value == $pin.value {
      $line
    } else {
      drift $label $pin.key $parsed.0.value $pin.value
      $"($pin.key) = ($pin.value)"
    }
  }
  let present = $lines | parse --regex '^(?<key>[A-Za-z0-9_]+) = ' | get key
  let added = $pins | where key not-in $present | each {|p| $"($p.key) = ($p.value)" }
  let result = $updated | append $added

  write-if-needed $target ($result | str join "\n" | $in + "\n") ($result != $lines)
}

# JSON: records merge key by key, recursively; any other pinned value replaces
# the app's. With `match_by` set (e.g. "name"), a pinned list of records whose
# items all carry that key is merged item by item instead: each pinned item
# merges into the app's item with the same key value (or is appended), and
# the app's other items stay. Without it, pinned lists replace wholesale.
def merge-json [have: any, pin: any, match_by: string, path: string, label: string]: nothing -> any {
  let is_record = {|v| $v | describe | str starts-with "record" }
  let is_list = {|v| ($v | describe) =~ "^(list|table)" }
  let child = {|key| if $path == "" { $key } else { $"($path).($key)" } }

  if (do $is_record $have) and (do $is_record $pin) {
    mut out = $have
    for key in ($pin | columns) {
      $out = $out | upsert $key (merge-json ($have | get -o $key) ($pin | get $key) $match_by (do $child $key) $label)
    }
    return $out
  }

  let keyed = $match_by != "" and (do $is_list $have) and (do $is_list $pin) and ($pin | all {|item| (do $is_record $item) and ($match_by in ($item | columns)) })
  if $keyed {
    mut out = $have
    for item in $pin {
      let id = $item | get $match_by
      let index = $out | enumerate | where {|row| (do $is_record $row.item) and ($row.item | get -o $match_by) == $id } | get -o 0.index
      $out = if $index == null {
        $out | append $item
      } else {
        $out | update $index (merge-json ($out | get $index) $item $match_by $"($path)[($id)]" $label)
      }
    }
    return $out
  }

  if $have != null and $have != $pin {
    let render = {|v| if (do $is_record $v) or (do $is_list $v) { "(changed)" } else { $v | to nuon } }
    drift $label $path (do $render $have) (do $render $pin)
  }
  $pin
}

def "main json" [target: path, pinned: path, label: string, match_by: string = ""] {
  let pins = open --raw $pinned | from json
  let current = if ($target | path exists) { open --raw $target | from json } else { {} }
  let merged = merge-json $current $pins $match_by "" $label
  write-if-needed $target ($merged | to json --indent 4) ($merged != $current)
}

def main [] {
  print "usage: merge (toml|btop|json) <target> <pinned.json> <label>"
  exit 1
}
