import subprocess as subp
from pathlib import Path

LCC_PATH = "/home/eric/bin/gbdk/bin/lcc"
LCC_FLAGS = [
    "-Wm-yC",     # GBC only
    "-Wm-yt0x1B", # MBC5+SRAM_BATTERY
    "-Wm-yo2",    # ROM Banks
    "-Wm-ya1"     # RAM banks
    "-Wl-m",      # Output map file
    "-Wl-j",
    "-debug",     
    ]

def run():
    # Clear bin
    for file in Path("bin").rglob('*'):
        if file.is_file():
            file.unlink(True)

    # Create missing folders if they dont exist.
    Path("src").mkdir(parents=True, exist_ok=True)
    Path("assets").mkdir(parents=True, exist_ok=True)

    # Get the .asm and .c files
    SOURCE_FILES = list(filter(
        lambda x: x.suffix in [".asm", ".s", ".c"] and x.is_file(),
        Path("assets").rglob('*')
    )) + list(filter(
        lambda x: x.suffix in [".asm", ".s", ".c"] and x.is_file(),
        Path("src").rglob('*')
    ))
    if len(SOURCE_FILES) != len(set(SOURCE_FILES)):
        print("Error: There are multiple .asm files with the same name")
        return

    # Compile rom
    exec_result = subp.run([LCC_PATH, *LCC_FLAGS, "-o", "bin/snake.gbc", *SOURCE_FILES])
    if exec_result.returncode != 0:
        print(f"\n^ BUILD ERROR ^\n")
        print(exec_result.stdout, exec_result.stderr)
        return
    
    # Output asm files for inspections
    for src in SOURCE_FILES:
        asm_flags = LCC_FLAGS[0:2]
        exec_result = subp.run([LCC_PATH, *asm_flags, "-S", "-o", f"bin/{src.name}.asm", src])
        if exec_result.returncode != 0:
            print(f"\n^ BUILD ERROR ^\n")
            print(exec_result.stdout, exec_result.stderr)
            return

run()
