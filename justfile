set windows-shell := ["cmd.exe", "/c"]

build configuration="debug":
    swift build --configuration {{ configuration }} --package-path swift/

[unix]
export preset configuration="debug": (build configuration)
    mkdir -p godot/export/{{preset}}
    godot --path godot/ --export-{{configuration}} {{preset}} --headless

[windows]
export preset configuration="debug": (build configuration)
    mkdir godot/export/{{preset}}
    godot --path godot/ --export-{{configuration}} {{preset}} --headless


clean:
    swift package clean --package-path swift/
