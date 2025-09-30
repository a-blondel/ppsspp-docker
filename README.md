# PPSSPP in Docker

Run mutiple PPSSPP instances in Docker on the same machine, allowing to isolate their network (one IP each, each one can use the same ports).  
Mostly useful as a dev tool to test multiplayer games on a single PC.  

Preconfigured for the [EA Nation Server](https://github.com/a-blondel/ea-nation-server).  
You may want to adjust the `docker-compose.yml` file to change the number of clients, the ports and the game's domain (current example is for NFS Most Wanted 5-1-0).  

The current configuration mounts :
- A `ppsspp` folder from the host to `/opt/ppsspp` in the containers containing the PPSSPP binary and assets, so you can update PPSSPP without rebuilding the images
- A `memstick` folder from the host to `/root/.config/ppsspp` in the containers to keep your PSP settings (ppsspp.ini, PPSSPP_STATE, SAVEDATA, GAME, Cheats, ...)  

Tested on Windows 11 with WSL2, VcXsrv and PPSSPP 1.19.3.  

## Requirements

- Docker (Linux or Windows with WSL2)
- VcXsrv (Windows only)


## Setup

1 - Apply the changes you want to test to the EA Nation Server, then build it using Docker :
```
docker build --tag ea-nation-server:latest .
```

2 - Setup PPSSPP
- Go to https://github.com/hrydgard/ppsspp/actions
- Find a linux build pipeline, download `ubuntu-latest build.zip` and extract it
- Put the `PPSSPPSDL` file and the `asset` folder inside a `ppsspp` folder at the root of this project
- To use your own PSP configs (`PSP` folder from PPSSPP), put it inside a `memstick` folder at the root of this project
- Put your games inside the `memstick\PSP\GAME` folder (can be done at any time)

3 - Install VcXsrv and run the X server on Windows :
```
"C:\Program Files\VcXsrv\vcxsrv.exe" :0 -multiwindow -clipboard -wgl -ac
```

4 - Build ppsspp clients :
```
docker-compose build
```

5 - Start ppsspp clients and EA Nation Server :
```
docker-compose up -d
```

To stop all containers :
```
docker-compose down
```
