# Auto-generated folder playlists

Navidrome does not use folder to navigate music. But we all have those folders full or "random songs", which we would like to have as playlists and keep them up-to-date when we add/remove songs. This simple script does exactly that.

## How it works

Navidrome does not recognize folders as playlists, but picks up any `m3u` files and presents them as playlists. This script uses [`inotify`](https://linux.die.net/man/7/inotify) to monitor your music library for changes (added or removed files) and automatically generates m3u playlists for marked folders. You mark folders you want represented as playlists by creating `autoplaylist.txt` file in them (contents of this file will be playlist title). Then you just keep adding songs to those folders, and Navidrome playlists will update automatically and almost instantly.

## How to use it

1. Make sure you have `inotify-tools` installed
2. Download the script and make it executable
3. Run it with single argument - parent folder of your playlist folders. 

    Playlist folders don't need to be direct subdirectories of monitored directory, they can be as deep as necessary. From a performance point of view, it's better to monitor smaller directory tree, but unless you have tens of thousands of directories, it should not matter.

    ```
    ./autoplaylist.sh /mnt/music
    ```
4. In each folder you want to make into automatically updated playlist, create simple text file named `autoplaylist.txt` and insert desired playlist title as contents.

    While the script is running, copying/moving of music files (or creating `autoplaylist.txt`) will trigger refreshing `m3u` file in target directory, and that in turn triggers the refresh of Navidrome playlist. 
    
    If you are adding songs often and randomly, it is perfectly okay to keep the script running all the time - in that case, you probably want to create systemd service for it.
