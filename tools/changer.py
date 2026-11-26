from pathlib import Path

def run():
    # with Path("assets/BKsplash.attrmap").open("rb") as file:
    #     tiles = file.read()
    # tiles = bytearray(tiles)
    # for i in range(0, len(tiles)):
    #     tiles[i] |= 0b1000
    # with Path("assets/splash.attrmap").open("wb") as file:
    #     file.write(tiles)

    with Path("assets/BKtitle.tilemap").open("rb") as file:
        tiles = file.read()
    tiles = bytearray(tiles)
    for i in range(0, len(tiles)):
        tiles[i] += 128
    with Path("assets/title.tilemap").open("wb") as file:
        file.write(tiles)

run()