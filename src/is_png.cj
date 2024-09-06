package is_png_cj

import std.io.*

private let MAGIC_NUMBER_PNG: Array<Byte> = [
    0x89, 0x50, 0x4E, 0x47,
    0x0D, 0x0A, 0x1A, 0x0A
]

public func isPng(inputstream: InputStream): Bool {
    startsWith(inputstream, MAGIC_NUMBER_PNG)
}

public func isPng(arr: Iterable<Byte>): Bool {
    startsWith(arr, MAGIC_NUMBER_PNG)
}

