; inherits: _shell
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  ";|"
  "&!"
  "&|"
] @punctuation.delimiter

[
  "&>!"
  "&>>!"
  "&>>|"
  "&>|"
  ">!"
  ">&!"
  ">&|"
  ">>!"
  ">>&"
  ">>&!"
  ">>&|"
  ">>|"
] @operator

[
  "end"
  "foreach"
  "repeat"
] @keyword.control.repeat

"always" @keyword.control.exception

[
  "@setup"
  "@teardown"
] @keyword.function

"coproc" @keyword

[
  "float"
  "integer"
] @keyword.storage.type

"private" @keyword.storage.modifier

(command_name
  (word) @function.builtin
  (#any-of? @function.builtin
    "-" "." ":" "add-zsh-hook" "alias" "autoload" "bashcompinit" "bg" "bindkey" "builtin" "bye"
    "cap" "cd" "chdir" "clone" "command" "compadd" "comparguments" "compcall" "compctl" "compdef"
    "compdescribe" "compfiles" "compgroups" "compinit" "compquote" "compset" "comptags" "comptry"
    "compvalues" "dirs" "disable" "disown" "echo" "echotc" "echoti" "emulate" "enable" "eval" "exec"
    "false" "fc" "fg" "functions" "getcap" "getln" "getopts" "hash" "history" "jobs" "kill" "let"
    "limit" "log" "logout" "nocorrect" "noglob" "pcre_compile" "pcre_match" "pcre_study" "popd"
    "print" "printf" "promptinit" "pushd" "pushln" "pwd" "r" "read" "rehash" "sched" "set" "setcap"
    "setopt" "shift" "source" "stat" "strftime" "suspend" "syserror" "sysopen" "sysread" "sysseek"
    "syswrite" "test" "times" "trap" "true" "ttyctl" "type" "typeset" "ulimit" "umask" "unalias"
    "unfunction" "unhash" "unlimit" "unsetopt" "vared" "wait" "whence" "where" "which" "zcompile"
    "zcurses" "zdelattr" "zf_chgrp" "zf_chmod" "zf_chown" "zf_ln" "zf_mkdir" "zf_mv" "zf_rm"
    "zf_rmdir" "zf_sync" "zformat" "zftp" "zgetattr" "zle" "zlistattr" "zmodload" "zmv" "zparseopts"
    "zprof" "zpty" "zregexparse" "zselect" "zsetattr" "zsocket" "zstat" "zstyle" "zsystem" "ztcp"))

; https://zsh.sourceforge.io/Doc/Release/Parameters.html
((variable_name) @variable.builtin
  (#any-of? @variable.builtin
    "ARGC" "ARGV0" "BAUD" "BUFFER" "BUFFERLINES" "CDPATH" "COLUMNS" "CONTEXT" "CORRECT_IGNORE"
    "CORRECT_IGNORE_FILE" "CPUTYPE" "CURRENT" "CURSOR" "CUTBUFFER" "DIRSTACKSIZE" "EDITOR" "EGID"
    "ENV" "EPOCHREALTIME" "EPOCHSECONDS" "ERRNO" "EUID" "FCEDIT" "FIGNORE" "FPATH" "FUNCNEST" "GID"
    "HISTCHARS" "HISTCMD" "HISTFILE" "HISTNO" "HISTORY_IGNORE" "HISTSIZE" "HOME" "HOST" "IFS"
    "IPREFIX" "ISEARCHMATCH_ACTIVE" "ISEARCHMATCH_END" "ISEARCHMATCH_START" "ISUFFIX"
    "KEYBOARD_HACK" "KEYMAP" "KEYS" "KEYS_QUEUED_COUNT" "KEYTIMEOUT" "LANG" "LASTABORTEDSEARCH"
    "LASTSEARCH" "LASTWIDGET" "LBUFFER" "LC_ALL" "LC_COLLATE" "LC_CTYPE" "LC_MESSAGES" "LC_NUMERIC"
    "LC_TIME" "LINENO" "LINES" "LISTMAX" "LISTPROMPT" "LOGCHECK" "LOGNAME" "MACHTYPE" "MAIL"
    "MAILCHECK" "MAILPATH" "MANPATH" "MARK" "MATCH" "MBEGIN" "MEND" "MENUMODE" "MENUPROMPT"
    "MENUSCROLL" "MENUSELECT" "MODULE_PATH" "NULLCMD" "NUMERIC" "OLDPWD" "OPTARG" "OPTIND" "OSTYPE"
    "PATH" "PENDING" "POSTDISPLAY" "POSTEDIT" "PPID" "PREBUFFER" "PREDISPLAY" "PREFIX" "PROMPT"
    "PROMPT2" "PROMPT3" "PROMPT4" "PROMPTCHARS" "PS1" "PS2" "PS3" "PS4" "PSVAR" "PWD" "QIPREFIX"
    "QISUFFIX" "RANDOM" "RBUFFER" "READNULLCMD" "REGION_ACTIVE" "REPLY" "RPROMPT" "RPROMPT2" "RPS1"
    "RPS2" "SAVECURSOR" "SAVEHIST" "SECONDS" "SHELL" "SHLVL" "SPROMPT" "STTY" "SUFFIX" "TERM"
    "TIMEFMT" "TMOUT" "TMPPREFIX" "TRY_BLOCK_ERROR" "TRY_BLOCK_INTERRUPT" "TTY" "TTYIDLE" "UID"
    "UNDO_CHANGE_NO" "UNDO_LIMIT_NO" "USERNAME" "VENDOR" "VISUAL" "WATCH" "WATCHFMT" "WIDGET"
    "WIDGETFUNC" "WIDGETSTYLE" "WORDCHARS" "YANK_ACTIVE" "YANK_END" "YANK_START" "ZBEEP" "ZDOTDIR"
    "ZLE_LINE_ABORTED" "ZLE_RECURSIVE" "ZLE_REMOVE_SUFFIX_CHARS" "ZLE_RPROMPT_INDENT"
    "ZLE_SPACE_SUFFIX_CHARS" "ZLE_STATE" "ZLS_COLORS" "ZLS_COLOURS" "ZSH_ARGZERO" "ZSH_EVAL_CONTEXT"
    "ZSH_EXECUTION_STRING" "ZSH_NAME" "ZSH_PATCHLEVEL" "ZSH_SCRIPT" "ZSH_SUBSHELL" "ZSH_VERSION"
    "aliases" "argv" "builtins" "cdpath" "commands" "compstate" "dirstack" "dis_aliases"
    "dis_builtins" "dis_functions" "dis_functions_source" "dis_galiases" "dis_patchars"
    "dis_reswords" "dis_saliases" "epochtime" "errnos" "fignore" "fpath" "funcfiletrace"
    "funcsourcetrace" "funcstack" "functions" "functions_source" "functrace" "galiases" "histchars"
    "history" "historywords" "jobdirs" "jobstates" "jobtexts" "keymaps" "killring" "langinfo"
    "mailpath" "manpath" "mapfile" "match" "mbegin" "mend" "module_path" "modules" "nameddirs"
    "options" "parameters" "patchars" "path" "pipestatus" "prompt" "psvar" "region_highlight"
    "registers" "reply" "reswords" "saliases" "signals" "status" "sysparams" "termcap" "terminfo"
    "userdirs" "usergroups" "watch" "widgets" "words" "zle_bracketed_paste" "zle_highlight"
    "zsh_eval_context" "zsh_scheduled_events"))

; The names of the values of a loop are a word more to its `in`
(for_statement
  "in" @keyword.control.repeat)

(foreach_statement
  "in" @keyword.control.repeat)

(foreach_statement
  value: (word) @string)

; ${(f)a} and ${a:t}
[
  (expansion_flags)
  (expansion_modifier)
] @attribute

(simple_expansion
  operator: _ @punctuation.special)

(subscript
  index: (concatenation
    (word) @string))

(array_entry
  key: (concatenation
    (word) @variable.other.member))

(arithmetic_call
  name: (variable_name) @function)

; $a[(r)[ab]*]
(word
  [
    "["
    "]"
  ] @string)
