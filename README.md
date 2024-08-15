<div align="center">
<h1>is-png</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.53.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-100.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/readme-image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

### 1.1 项目特性

1. 判断文件类型是否为 PNG 图片。
2. 支持输入流与字节数组。


### 1.2 项目计划

1. 2024 年 9 月发布 0.1.0 版本。

## <img alt="" src="./doc/readme-image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── README.md
├── LICENSE
├── CHANGELOG
├── cjpm.toml
├── doc
|   └── readme-image
|
└── src
    ├── is_png.cj           # 核心代码
    ├── is_png_test.cj      # 测试代码
    └── util.cj             # 工具代码
```

### 2.2 接口说明

## <img alt="" src="./doc/readme-image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）

```shell
cjpm build
```

### 3.2 功能示例

#### 3.2.1 判断文件是否为 PNG
```cangjie
import is_png
import std.io.*
import std.fs.*

main() {
    let f = File("test.png", Open(true, false))
    println(if (isPng(f)) {
        "该文件是 PNG 格式"
    } else {
        "该文件不是 PNG 格式"
    })
    f.close()
}
```

#### 3.2.2 判断字节数组是否为 PNG
```cangjie
import is_png
import std.io.*
import encoding.base64.*

main() {
    let image = fromBase64String(
        "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAAFiUAABYlAUlSJPAAAAANSURBVBhXY/i5cct/AAhjA162NVWRAAAAAElFTkSuQmCC"
    ).getOrThrow()
    println(if (isPng(image)) {
        "该文件是 PNG 格式"
    } else {
        "该文件不是 PNG 格式"
    })
}
```

## <img alt="" src="./doc/readme-image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目commiter：[@PermissionDog](https://gitcode.com/PermissionDog)

This project is supervised by [@zhangyin-gitcode](https://gitcode.com/zhangyin_gitcode) ([Microsoft Developer Technologies MVP](https://mvp.microsoft.com/zh-CN/MVP/profile/47ae1d7f-1cb4-ed11-b596-000d3a1ad36b?wt.mc_id=studentamb_401116)).

![MVP_Logo_Horizontal_Preferred_Cyan300_RGB_300ppi.png](https://raw.gitcode.com/SIGCANGJIE/homepage/attachment/uploads/5269e881-5dd3-425c-980f-2a96e8361c4d/MVP_Logo_Horizontal_Preferred_Cyan300_RGB_300ppi.png 'MVP_Logo_Horizontal_Preferred_Cyan300_RGB_300ppi.png')