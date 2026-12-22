#!/usr/bin/env bash

_export () { export $1="$2" ; }

_user () {
    case $1. in 
       .|-.) echo ec2-user ;;
       *)    echo $1 ;;
    esac
}

_launch () {
    local s
    case $1. in 
       .|-.) s=$SCRIPTS/launch.default ;;
       *)    s=$SCRIPTS/launch.$1 ;;
    esac
    [ ! -f $s ] && echo >&2 "missing file: [$s]"
    [ ! -f $s ] && return 1
    echo $s
}

_bless () {
    local s
    case $1. in 
       .|-.) s=$SCRIPTS/bless.default ;;
       *)    s=$SCRIPTS/bless.$1 ;;
    esac
    [ ! -f $s ] && echo >&2 "missing file: [$s]"
    [ ! -f $s ] && return 1
    echo $s
}

_pemname () {
    case $1. in 
       .|-.) echo hope ;;
       *)    echo $1  ;;
    esac
}
_pem () {
    echo $PEMS/$(_pemname $1).pem
}

