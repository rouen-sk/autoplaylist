# Auto-generated folder playlists

Navidrome does not use folder to navigate music. But we all have those folders full or "random songs", which we would like to have as playlists and keep them up-to-date when we add/remove songs. This simple script does exactly that.

## How it works

Navidrome does not recognize folders as playlists, but picks up any `m3u` files and present them as playlists. This script monitor your music library for changes (added or removed files) and automatically generates m3u playlists for marked folders. You mark folders you want represented as playlists by creating `autoplaylist.txt` file in them (contents of this file will be playlist title). Then you just keep adding songs to those folders, and Navidrome playlists will update automatically and almost instantly.

## How to use it

Download the script, and run it with single argument - parent folder of your playlist folders. Playlist folders don't need to be direct subfolders, they can be as deep as necessary. From performance point of view, it's better to monitor smaller directory tree, but unless you have tens of thousands of directories, it should not matter.

```
./autoplaylist.sh /mnt/music
```

To keep it running all the time, make it into systemd service. 
