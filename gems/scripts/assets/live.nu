#!/usr/bin/env nu

export def --wrapped x [cmd: string, ...args] {
    let cmd = ($cmd | str trim --left --char '^')
    print -e $"+ ($cmd) ($args | str join ' ')"
    run-external $cmd ...$args
}