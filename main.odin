package main

import "core:os"
import "core:fmt"

import "data"

main :: proc() {
    writer := data.new_writer()
    data.writer_string(&writer, "BAK") //file identifier
    data.writer_string(&writer, "by Kelvi, made using what I learned creating my own bytecode.") //file content

    data.writer_make_file(&writer, "data.bak") //produce file with bytes as content

    content, ok := os.read_entire_file("data.bak")
    if !ok {fmt.print("read file failed");return}

    reader := data.new_reader(content)
    if data.reader_string(&reader) != "BAK" {fmt.print("unknown file"); return} //check if file has BAK identifier
}