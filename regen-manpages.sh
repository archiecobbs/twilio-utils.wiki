#!/bin/sh

# Sanity check
if [ `uname -s` = 'Darwin' ]; then
    echo "This doesn't work on Mac OS" 1>&2
    exit 1
fi

SRCDIR="../twilio-utils"

for MANPAGE in twimsg twiping twils twirm smslen twilog; do

    if [ ! -f "${SRCDIR}"/"${MANPAGE}".1 ]; then
        echo ""${SRCDIR}"/${MANPAGE}.1 not found" 1>&2
        exit 1
    fi

    printf '```\n' "${MANPAGE}" > ManPage_"${MANPAGE}".md
    groff -r LL=100n -r LT=100n -Tlatin1 -man "${SRCDIR}"/"${MANPAGE}".1 | sed -r -e 's/.\x08(.)/\1/g' -e 's/[[0-9]+m//g' >> ManPage_"${MANPAGE}".md
    echo '```' >> ManPage_"${MANPAGE}".md

done
