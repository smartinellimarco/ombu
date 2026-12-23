; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(group_name) @markup.heading

(entry
  key: (identifier) @variable.other.member)

[
  (country)
  (encoding)
  (language)
  (modifier)
] @string.special

; Values
(string) @string

[
  (escape_sequence)
  (field_code)
] @constant.character.escape

[
  (false)
  (true)
] @constant.builtin.boolean

((entry
  key: (identifier) @_key
  value: (string) @constant.builtin)
  (#eq? @_key "Type")
  (#any-of? @constant.builtin "Application" "Directory" "Link"))

; A name that is all digits is still text.
((entry
  key: (identifier) @_key
  value: (string) @constant.numeric.integer)
  (#match? @constant.numeric.integer "^-?[0-9]+$")
  (#not-any-of? @_key "Comment" "GenericName" "Name"))

((entry
  key: (identifier) @_key
  value: (string) @constant.numeric.float)
  (#match? @constant.numeric.float "^-?[0-9]*[.][0-9]+$")
  (#not-any-of? @_key "Comment" "GenericName" "Name"))

((entry
  key: (identifier) @_key
  value: (string) @string.special.path)
  (#any-of? @_key "Path" "TryExec"))

((entry
  key: (identifier) @_key
  value: (string) @string.special.path)
  (#eq? @_key "Icon")
  (#match? @string.special.path "/"))

((entry
  key: (identifier) @_key
  value: (string) @string.special.url)
  (#eq? @_key "URL"))

; https://specifications.freedesktop.org/menu-spec/latest/category-registry.html
((entry
  key: (identifier) @_key
  value: [
    (string) @constant.builtin
    (list
      (string) @constant.builtin)
  ])
  (#eq? @_key "Categories")
  (#any-of? @constant.builtin "AudioVideo" "Audio" "Video" "Development" "Education" "Game" "Graphics"
    "Network" "Office" "Science" "Settings" "System" "Utility" "Building" "Debugger" "IDE" "GUIDesigner"
    "Profiling" "RevisionControl" "Translation" "Calendar" "ContactManagement" "Database" "Dictionary" "Chart"
    "Email" "Finance" "FlowChart" "PDA" "ProjectManagement" "Presentation" "Spreadsheet" "WordProcessor"
    "2DGraphics" "VectorGraphics" "RasterGraphics" "3DGraphics" "Scanning" "OCR" "Photography" "Publishing"
    "Viewer" "TextTools" "DesktopSettings" "HardwareSettings" "Printing" "PackageManager" "Dialup"
    "InstantMessaging" "Chat" "IRCClient" "Feed" "FileTransfer" "HamRadio" "News" "P2P" "RemoteAccess"
    "Telephony" "TelephonyTools" "VideoConference" "WebBrowser" "WebDevelopment" "Midi" "Mixer" "Sequencer"
    "Tuner" "TV" "AudioVideoEditing" "Player" "Recorder" "DiscBurning" "ActionGame" "AdventureGame"
    "ArcadeGame" "BoardGame" "BlocksGame" "CardGame" "KidsGame" "LogicGame" "RolePlaying" "Shooter"
    "Simulation" "SportsGame" "StrategyGame" "Art" "Construction" "Music" "Languages" "ArtificialIntelligence"
    "Astronomy" "Biology" "Chemistry" "ComputerScience" "DataVisualization" "Economy" "Electricity"
    "Geography" "Geology" "Geoscience" "History" "Humanities" "ImageProcessing" "Literature" "Maps" "Math"
    "NumericalAnalysis" "MedicalSoftware" "Physics" "Robotics" "Spirituality" "Sports" "ParallelComputing"
    "Amusement" "Archiving" "Compression" "Electronics" "Emulator" "Engineering" "FileTools" "FileManager"
    "TerminalEmulator" "Filesystem" "Monitor" "Security" "Accessibility" "Calculator" "Clock" "TextEditor"
    "Documentation" "Adult" "Core" "KDE" "COSMIC" "GNOME" "XFCE" "DDE" "GTK" "Qt" "Motif" "Java" "ConsoleOnly"
    "Screensaver" "TrayIcon" "Applet" "Shell"))

; https://specifications.freedesktop.org/menu-spec/latest/onlyshowin-registry.html
((entry
  key: (identifier) @_key
  value: [
    (string) @constant.builtin
    (list
      (string) @constant.builtin)
  ])
  (#any-of? @_key "NotShowIn" "OnlyShowIn")
  (#any-of? @constant.builtin "Budgie" "Cinnamon" "COSMIC" "DDE" "EDE" "Endless" "Enlightenment" "GNOME"
    "GNOME-Classic" "GNOME-Flashback" "KDE" "LXDE" "LXQt" "MATE" "Old" "Pantheon" "Razor" "ROX" "TDE" "Unity"
    "XFCE"))

; Signs
"=" @operator

[
  "."
  ";"
  "@"
  "_"
] @punctuation.delimiter

[
  "["
  "]"
] @punctuation.bracket
