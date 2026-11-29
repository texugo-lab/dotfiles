theme() {
    if [[ "${1}" == "-h" ]] ||
       [[ "${1}" == "--help" ]]; then
        echo "Usage:"
        echo "  theme -h -> show this help page"
        echo "  theme --help -> show this help page"
        echo
        echo "  theme set <THEME> <FLAGS>"
        echo "  theme reload <FLAGS>"
        echo "  theme pick <FLAGS>"
        echo "FLAGS:"
        echo "  -q -> be more quiet"
        echo "THEMES:"
        echo "  Catppuccin-Mocha"
        echo "  Catppuccin-Macchiato"
        echo "  Catppuccin-Frappe"
        echo "  Catppuccin-Latte"
        # echo "  Tokyonight-Day"
        # echo "  Tokyonight-Night"
        # echo "  Tokyonight-Storm"
        echo "  Dracula"
	    # echo "  Nord"
    elif [[ "${1}" == "set" ]]; then
        if   [[ "${2}" == "Catppuccin-Mocha"     ]]; then export ZTHEME="cpMocha"
        elif [[ "${2}" == "Catppuccin-Macchiato" ]]; then export ZTHEME="cpMacchiato"
        elif [[ "${2}" == "Catppuccin-Frappe"    ]]; then export ZTHEME="cpFrappe"
        elif [[ "${2}" == "Catppuccin-Latte"     ]]; then export ZTHEME="cpLatte"
        # elif [[ "${2}" == "Tokyonight-Day"       ]]; then export ZTHEME="tkLight"
        # elif [[ "${2}" == "Tokyonight-Night"     ]]; then export ZTHEME="tkNight"
        # elif [[ "${2}" == "Tokyonight-Storm"     ]]; then export ZTHEME="tkStorm"
        elif [[ "${2}" == "Dracula"              ]]; then export ZTHEME="dcDracula"
        # elif [[ "${2}" == "Nord"                 ]]; then export ZTHEME="ndNight"
        else
			if [[ "${3}" != "-q" ]]; then
				echo "Theme not found"
			fi
            return 1
        fi
        if [[ "${3}" != "-q" ]]; then
            echo "Changing Theme to ${2}"
        fi
        theme reload
    elif [[ "${1}" == "reload" ]]; then
        zAddFile "$HOME/.zthemes/$ZTHEME/load.zsh"
	elif [[ "${1}" == "pick" ]]; then
		local picked="$(echo 'Catppuccin-Mocha
Catppuccin-Macchiato
Catppuccin-Frappe
Catppuccin-Latte
Tokyonight-Day
Tokyonight-Night
Tokyonight-Storm
Dracula
Nord' | tv --input-header='Choose a theme')"
		if [[ "$?" == "0" ]]; then
			theme set '$picked' -q
		else
			printf "[0mSomething went wrong!\n"
			return 1
		fi
		if [[ "${2}" != "-q" ]]; then
			printf "[0mNow your default theme is: [1m$green$picked\n[0m"
			echo $picked > ~/.cache/ztheme/curTheme
		fi
    else
        echo "Use 'theme --help' or 'theme -h' to see the full help page"
    fi
}

mkdir -p ~/.cache/ztheme; test -f ~/.cache/ztheme/curTheme || { touch ~/.cache/ztheme/curTheme }
theme set "$(cat ~/.cache/ztheme/curTheme)" -q || theme pick
