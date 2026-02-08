#!/bin/bash -e

MONITOR_DIR=$1
PLAYLIST_MARKER="autoplaylist.txt"
PLAYLIST_FILE="autoplaylist.m3u"
AUDIOFILE_REGEX="^.*(\.mp3|\.flac|\.alac|\.aac|\.ogg)$"

declare -A playlistTimes

function processEvent {

        watched_filename=$1
        event_names=$2
        event_filename=$3
        event_timestamp=$4

        echo "Event: $watched_filename / $event_names / $event_filename / $event_timestamp"

        if [[ ! "$event_filename" =~ "$AUDIOFILE_REGEX" ]] && [[ "$event_filename" != "$PLAYLIST_MARKER" ]]; then
                #echo "Not audio file"
                return
        fi

        if [[ ! -f "$watched_filename/$PLAYLIST_MARKER" ]]; then
                #echo "$watched_filename is not playlist directory, skipping event"
                return
        fi

        playlistTimestamp=${playlistTimes[$watched_filename]}
        #echo "Timestamp for $watched_filename: $playlistTimestamp"

        if  (( playlistTimestamp > $event_timestamp )) ; then
                echo "Skipping old event"
        else
                # Wait for possible multiple file copy to finish
                sleep 3

                echo "Generating playlist $watched_filename/$PLAYLIST_FILE"
                title=$(cat $watched_filename/$PLAYLIST_MARKER)
                cd $watched_filename
                echo "#EXTM3U" > $PLAYLIST_FILE
                echo "#PLAYLIST:$title" >> $PLAYLIST_FILE
                find . -type f \( -name "*.mp3" -o -name "*.flac" -o -name "*.alac" -o -name "*.aac" -o -name "*.ogg" \) >> $PLAYLIST_FILE
                playlistTimes[$watched_filename]=$EPOCHSECONDS
        fi
}

inotifywait -m -r -e move -e create -e delete --format "%w;%e;%f;%T" --timefmt "%s" "${MONITOR_DIR}" | while IFS=";" read -r watched_filename event_names event_filename event_timestamp; do
        processEvent "$watched_filename" "$event_names" "$event_filename" "$event_timestamp"
done
