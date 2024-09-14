package is_png_cj

import std.io.*

protected func startsWith(input: InputStream, target: Array<Byte>): Bool {
    let buf = Array<Byte>(target.size, repeat: 0)
    var pos = 0
    while (pos < target.size) {
        let n = input.read(buf)
        if (n == 0) {
            println("end?")
            return false
        }
        for (i in 0..n) {
            if (buf[i] != target[i + pos]) {
                return false
            }
        }
        pos += n
    }
   true
}

protected func startsWith(src: Iterable<Byte>, target: Array<Byte>): Bool {
    let iterator = src.iterator()

    for (i in 0..target.size) {
        if (let Some(next) <- iterator.next()) {
            if (next != target[i]) {
                return false
            }
        } else {
            return false
        }
    }
    return true
}