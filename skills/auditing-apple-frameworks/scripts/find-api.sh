#!/bin/bash
# Finds an Apple symbol in the installed SDK and shows where it is declared and since which OS version.
# Looks in all the places Xcode keeps interfaces: frameworks, cross-import overlays (_MapKit_SwiftUI),
# Swift overlays in usr/lib/swift, Objective-C headers, and the test frameworks outside the SDK.
#
#   bash find-api.sh <name> [sdk] [max hits per file]
#   bash find-api.sh replacePersistentStore iphonesimulator
#
# Search for the bare name, without its module (the interfaces write Foundation::URL). "func appending\(path:" misses
# "func appending<S>(path:", and short words also match parts of others: "func crop" is better than "crop".
# <name> may be an extended regular expression.
# sdk is iphonesimulator (default), macosx, watchsimulator, appletvsimulator or xrsimulator.
# No hit means "not in this SDK under this name", not "Apple has nothing".

pattern=$1 sdk=${2:-iphonesimulator} max=${3:-4}
[ -n "$pattern" ] || { sed -n '2,14p' "$0"; exit 2; }
root=$(xcrun --sdk "$sdk" --show-sdk-path) || exit 1
platform=$(xcrun --sdk "$sdk" --show-sdk-platform-path) || exit 1
echo "SDK: $sdk $(xcrun --sdk "$sdk" --show-sdk-version)"

# Without a path, mktemp on macOS ignores TMPDIR, and a sandbox may close the folder it picks.
list=$(mktemp "${TMPDIR:-/tmp}/find-api.XXXXXX") || exit 1
trap 'rm -f "$list"' EXIT
# One processor type is enough: the interfaces are the same. The slash behind each framework follows those that are links
# (WebKit and others); no -L, or macOS frameworks would show up three times.
search() {
    find "$root"/System/Library/Frameworks/*/ "$root/usr/lib/swift/" "$platform"/Developer/Library/Frameworks/*/ "$platform/Developer/usr/lib/" \
        \( -name 'arm64*.swiftinterface' ! -name '*.private.*' ! -name '*macabi*' -o -path '*/Headers/*.h' \) -type f -print0 2>/dev/null |
        xargs -0 -P 8 -n 200 grep -lE"$1" -- "$pattern" 2>/dev/null | sort -u > "$list"
}
search ""
case=""
if [ ! -s "$list" ]; then
    # Swift renames much of Objective-C: jpegRepresentation is JPEGRepresentationOfImage in the header.
    search i
    [ -s "$list" ] || { echo "No match for: $pattern"; exit 1; }
    case=i
    echo "No exact match. Ignoring upper and lower case:"
fi
while IFS= read -r file; do
    name=${file#"$root/"}; name=${name#"$platform/"}; name=${name//\/\//\/}
    # grep finds the lines, awk only adds the version: the two read regular expressions differently.
    awk -v name="$name" -v lines="$(grep -nE$case -- "$pattern" "$file" | cut -d: -f1 | tr '\n' ' ')" -v max="$max" '
        BEGIN { count = split(lines, list, " "); for (i = 1; i <= count; i++) wanted[list[i]] = 1 }
        FNR == 1 { isHeader = FILENAME ~ /\.h$/ }

        # Objective-C: the version stands behind the declaration, on its line or the next ones, or on a line before it;
        # else it is that of the class around it.
        isHeader {
            if (inComment) { if (/\*\//) inComment = 0; next }
            if (/\/\*/ && !/\*\//) { inComment = 1; next }
            if (/^[ \t]*(\/\/|\/\*)/) next
            version = macros($0)
            if (open && /^[-+@]/) { finish(""); open = 0 }
            if (open && (version != "" || /;/)) { finish(version); open = 0 }
            own = version != "" ? version : before
            if (/^@(interface|protocol)/ && !/;/) owner = own
            else if (/^@end/) owner = ""
            if (wanted[NR] && show($0)) { if (own != "") say("since", own); else if (/;/) finish(""); else open = NR }
            # It counts for the next lines as long as the declaration goes on.
            before = /;/ || /^@/ ? "" : own
            next
        }

        # Swift: it stands on the lines right before, or before the type around it.
        /@available/ { since = since " " $0; if (!wanted[NR]) next }
        /(class|struct|enum|protocol|actor|extension) .*\{/ && !/^[ \t]+.*func / {
            # A nested type without a version of its own has that of the type around it.
            if (since != "" || /^[^ \t]/) typeSince = since
            type = NR
        }
        wanted[NR] && show($0) {
            if (since != "") say("since", since)
            else if (typeSince != "" && type != NR) say("since (the type)", typeSince)
        }
        !/^[ \t]*@/ || /(func|var|let|class|struct|enum|init) / { since = "" }
        END { if (open) finish(""); if (!found) printf "\n== %s\nonly in comments\n", name; if (found > max) printf "... %d more\n", found - max }

        # The SDK writes some types twice, in both halves of an "#if"; one is enough.
        function show(line,    key) {
            gsub(/^[ \t]+/, "", line); key = line; gsub(/ *[,:] ~Swift(::|\.)Sendable/, "", key)
            if (line ~ /^(\*|\/[\/*])/ || seen[key]++ || ++found > max) return 0
            if (found == 1) printf "\n== %s\n", name
            printf "%d: %s\n", NR, substr(line, 1, 220)
            return 1
        }
        function finish(version) {
            if (version != "") say("since", version); else if (owner != "") say("since (the class)", owner)
        }
        function say(title, text) { gsub(/[ \t]+/, " ", text); sub(/^ /, "", text); printf "     %s: %s\n", title, substr(text, 1, 200) }
        function macros(text) { 
            if (match(text, /[A-Z]+_[A-Z_]*(AVAILAB|DEPRECATED)[A-Z_]*\(.*/)) return substr(text, RSTART)
            return match(text, /[A-Z]+_[A-Z_]*AVAILAB[A-Z_]*/) ? substr(text, RSTART, RLENGTH) " (see its #define in this framework)" : ""
        }
    ' "$file" 2>/dev/null
done < "$list"
