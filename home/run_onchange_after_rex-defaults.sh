#!/bin/sh
set -eu

domain=com.superlogical.rex

# Appearance
defaults write "$domain" Workspace.darkThemeID -string merino-dark
defaults write "$domain" Workspace.lightThemeID -string merino-light
defaults write "$domain" Workspace.terminalFontName -string "UDEV Gothic 35NF"
defaults write "$domain" Workspace.terminalFontPointSize -float 13
defaults write "$domain" Workspace.paneDensity -string compact
defaults write "$domain" Workspace.animationStyle -string snappy

# Layout
defaults write "$domain" Workspace.tabStyle -string vertical
defaults write "$domain" Workspace.tabBarEdge -string bottom
defaults write "$domain" Workspace.tabIconTintMode -string off
defaults write "$domain" Workspace.sidebarPosition -string left
defaults write "$domain" Workspace.sidebarCollapsed -bool false
defaults write "$domain" Workspace.sidebarShowsActivity -bool true
defaults write "$domain" Workspace.toolbarBehavior -string onHover
defaults write "$domain" Workspace.activityGrouping -string priority
defaults write "$domain" Workspace.quickTerminalPin -string off

# Behavior
defaults write "$domain" rex.client.remoteControl -bool true
defaults write "$domain" rex.agents.names-sessions -bool false
defaults write "$domain" rex.server.automatic-restart-enabled -bool true
defaults write "$domain" SUAutomaticallyUpdate -bool true
