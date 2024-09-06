package is_png_cj

import std.io.*

private let MAGIC_NUMBER_PNG: Array<Byte> = [
    0x89, 0x50, 0x4E, 0x47,
    0x0D, 0x0A, 0x1A, 0x0A
]

/**
 * 判断输入流是否为 PNG 文件
 * @param inputStream 待判断的输入流。执行后该函数会对传入输入流进行读取，需要注意处理。
 * @return 如果是 PNG 文件则返回 true，否则返回 false
 */
public func isPng(inputStream: InputStream): Bool {
    startsWith(inputStream, MAGIC_NUMBER_PNG)
}

/**
 * 判断输入流是否为 PNG 文件
 * @param iter 待判断的 Iterable 实例
 * @return 如果是 PNG 文件则返回 true，否则返回 false
 */
public func isPng(iter: Iterable<Byte>): Bool {
    startsWith(iter, MAGIC_NUMBER_PNG)
}

