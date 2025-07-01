package is_png_cj

import std.unittest.*
import std.unittest.testmacro.*
import std.io.*
import stdx.encoding.base64.*

extend Array<Byte> {
    func toInputStream(): InputStream {
        let r = ByteBuffer()
        r.write(this)
        return r
    }
}

@Test
class InputStreamTest {
    @TestCase
    func isPng_valid() {
        @Assert(isPng([
            0x89u8, 0x50u8, 0x4Eu8, 0x47u8,
            0x0Du8, 0x0Au8, 0x1Au8, 0x0Au8
        ].toInputStream()))
        @Assert(isPng(fromBase64String(
            "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAAFiUAABYlAUlSJPAAAAANSURBVBhXY/i5cct/AAhjA162NVWRAAAAAElFTkSuQmCC"
        ).getOrThrow().toInputStream()))
    }

    @TestCase
    func isPng_invalid() {
        @Assert(isPng(Array<Byte>().toInputStream()), false)
        @Assert(isPng([
            0x89u8, 0x50u8, 0x4Eu8, 0x47u8
        ].toInputStream()), false)
        @Assert(isPng([
            0x89u8, 0x50u8, 0x4Eu8, 0x47u8,
            0x0Du8, 0x0Au8, 0x1Au8, 0x00u8
        ].toInputStream()), false)
    }
}

@Test
class ByteArrayTest {
    @TestCase
    func isPng_valid() {
        @Assert(isPng([
            0x89u8, 0x50u8, 0x4Eu8, 0x47u8,
            0x0Du8, 0x0Au8, 0x1Au8, 0x0Au8
        ]))
        @Assert(isPng(fromBase64String(
            "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAAFiUAABYlAUlSJPAAAAANSURBVBhXY/i5cct/AAhjA162NVWRAAAAAElFTkSuQmCC"
        ).getOrThrow()))
    }

    @TestCase
    func isPng_invalid() {
        @Assert(isPng([]), false)
        @Assert(isPng([
            0x89u8, 0x50u8, 0x4Eu8, 0x47u8
        ]), false)
        @Assert(isPng([
            0x89u8, 0x50u8, 0x4Eu8, 0x47u8,
            0x0Du8, 0x0Au8, 0x1Au8, 0x00u8
        ]), false)
    }
}