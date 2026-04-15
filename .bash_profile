# ~/.bash_profile

# User file creation mask
umask 022

# Get the aliases and functions
if [ -n "$BASH_VERSION" ]; then
    if [ -f "$HOME/.bashrc" ]; then
        source $HOME/.bashrc
    fi
fi
