# 双簧管哨片风口夹

[Read in English](README.md)

一体式闭环风口夹，两端相连，中央是贯穿夹体的圆角长孔。从已泡湿的哨尖套入，让孔的两条弧边夹住簧片外侧，以减小风口。

![闭环风口夹结构示意](assets/reed-clamp-preview.png)

## 试配

一张 [试配 STL](3D_files/reed-clamp-fit-test.stl) 包含 25 个夹子，夹体宽度固定为 3 mm，壁厚固定为 1.4 mm。标尺上的 `L` 是长轴外长，分 8.4、9.4、10.4、11.4、12.4 mm 五列。`G` 是夹臂中央静止净距，分 1.4、1.8、2.2、2.6、3.0 mm 五行。每个夹子可单独取下，建议取下一件就记下一组 `L` / `G`。默认件对应 `L10.4` / `G2.2`，孔的中心净尺寸为 7.6 × 2.2 mm。

也可打开 [闭环单件 STL](3D_files/reed-clamp-closed.stl)，或用 [试配板 OpenSCAD 源文件](fit-tests/reed-clamp-fit-test.scad) 修改试配范围。

用泡湿的试验哨片，将簧片的宽边对准长孔长轴，从哨尖沿哨片长度方向轻轻套入。遇到明显阻力时，试更长或净距更宽的一档。沿哨片向绑线方向稍作移动，可以改变夹持位置和对风口的影响。取下时沿原路退出。

实际风口随哨片形状、湿度和夹持位置变化。STL 的网格和尺寸已检查，夹力和回弹待实物试配。

## 自定义尺寸

在 [reed-clamp.scad](reed-clamp.scad) 的 Customizer 中选择预设或直接修改参数。模型使用原生 OpenSCAD，尺寸单位为毫米。

- `MajorAxisLength`（10.4）控制两端之间的长轴外长。孔在中心线上的净长为 `MajorAxisLength − 2 × SpringThickness`。
- `BodyWidth`（3）控制沿哨片长度方向的夹体宽度。
- `SpringThickness`（1.4）控制夹臂中央和两端的壁厚，影响夹持刚度。
- `JawGap`（2.2）控制夹臂中央的短轴净距。

## 打印

STL 已按平放方向导出。试件可用 PETG、0.4 mm 喷嘴和 0.16–0.20 mm 层高，按 100% 比例无支撑打印。试夹前检查夹口有无毛刺。

用途参考 [Oboe Shop Reed Clamp](https://www.oboe-shop.de/en/reed-clamp-oboe.html)。
