package is_png_cj

import std.unittest.*
import std.unittest.testmacro.*
import std.io.*
import encoding.base64.*

extend Array<Byte> {
    func toInputStream(): InputStream {
        let r = ByteArrayStream()
        r.write(this)
        r
    }
}

@Test
class TestInputStream {
    @TestCase
    func isPng_valid() {
        @Assert(isPng(Array<Byte>([
            0x89, 0x50, 0x4E, 0x47,
            0x0D, 0x0A, 0x1A, 0x0A
        ]).toInputStream()))
        @Assert(isPng(fromBase64String(
            "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAAFiUAABYlAUlSJPAAAAANSURBVBhXY/i5cct/AAhjA162NVWRAAAAAElFTkSuQmCC"
        ).getOrThrow().toInputStream()))
    }

    @TestCase
    func isPng_invalid() {
        @Assert(isPng(Array<Byte>([]).toInputStream()), false)
        @Assert(isPng(Array<Byte>([
            0x89, 0x50, 0x4E, 0x47
        ]).toInputStream()), false)
        @Assert(isPng(Array<Byte>([
            0x89, 0x50, 0x4E, 0x47,
            0x0D, 0x0A, 0x1A, 0x00
        ]).toInputStream()), false)
    }
}

@Test
class TestByteArray {
    @TestCase
    func isPng_valid() {
        @Assert(isPng(Array<Byte>([
            0x89, 0x50, 0x4E, 0x47,
            0x0D, 0x0A, 0x1A, 0x0A
        ])))
        @Assert(isPng(fromBase64String(
            "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAAFiUAABYlAUlSJPAAAAANSURBVBhXY/i5cct/AAhjA162NVWRAAAAAElFTkSuQmCC"
        ).getOrThrow()))
    }

    @TestCase
    func isPng_invalid() {
        @Assert(isPng(Array<Byte>([])), false)
        @Assert(isPng(Array<Byte>([
            0x89, 0x50, 0x4E, 0x47
        ])), false)
        @Assert(isPng(Array<Byte>([
            0x89, 0x50, 0x4E, 0x47,
            0x0D, 0x0A, 0x1A, 0x00
        ])), false)
    }
}