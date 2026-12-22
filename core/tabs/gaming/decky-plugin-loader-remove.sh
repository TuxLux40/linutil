#!/bin/sh -e

. ../common-script.sh

# Decky Plugin Loader Removal Script
# Removes Decky Loader from Steam Deck

removeDeckyLoader() {
    printf "%b\n" "${YELLOW}Removing Decky Plugin Loader...${RC}"

    # Check if curl is available
    if ! command_exists curl; then
        printf "%b\n" "${RED}Error: curl is required but not installed.${RC}"
        exit 1
    fi

    # Download and execute the removal script
    tmp=$(mktemp)
    if curl -fsSL https://raw.githubusercontent.com/unlbslk/arch-deckify/refs/heads/main/remove_deckyloader.sh -o "$tmp" \
        && bash "$tmp"; then
        rm -f "$tmp"
        printf "%b\n" "${GREEN}Decky Plugin Loader removed successfully.${RC}"
    else
        rm -f "$tmp"
        printf "%b\n" "${RED}Error: Failed to remove Decky Plugin Loader.${RC}"
        exit 1
    fi
}

checkEnv
removeDeckyLoader