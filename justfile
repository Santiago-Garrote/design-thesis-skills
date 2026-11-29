# Facade: the one calling interface for checking this repository, locally and in CI. Each check's own rules live
# in just/<check>.just; this file only composes them. (runtime/justfile is the one a thesis project gets.)

mod shell 'just/shell.just'
mod python 'just/python.just'
mod project 'just/project.just'
mod environment 'just/environment.just'

default:
    @just --list

# Every check: what CI runs
ci: shell::check python::check project::check environment::check
