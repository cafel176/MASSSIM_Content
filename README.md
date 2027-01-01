# MASSSIM_Content

将本仓库检出到主工程的 `Content/MASSSIM_Content`。地图和素材使用 UE 自带的 `/Game` 挂载点。

## Windows 首次使用

关闭编辑器，在主工程根目录打开 PowerShell，运行

```powershell
& .\Content\MASSSIM_Content\LinkWorldPartition.ps1
```

脚本以自身位置定位工程，重复运行会保留正确的目录联接。追加 `-CheckOnly` 可只检查当前状态。重新检出、迁移工程或从 ZIP 恢复后，请在打开 ShowMap 前检查一次。

## ShowMap 的分区文件

`Maps/ShowMap.umap` 的包名是 `/Game/MASSSIM_Content/Maps/ShowMap`。UE 在主工程的 `Content` 下查找外部包。下表中的联接让编辑器直接读写本仓库的文件。

| 主工程中的目录联接 | 本仓库内的实际目录 |
| --- | --- |
| `Content/__ExternalActors__/MASSSIM_Content` | `.WorldPartition/__ExternalActors__` |
| `Content/__ExternalObjects__/MASSSIM_Content` | `.WorldPartition/__ExternalObjects__` |

保留 `.WorldPartition` 的前导点，避免 UE 从普通内容目录再次扫描同一批包。提交地图修改时，请同时检查 `Maps` 和 `.WorldPartition`。目录联接仅在本机创建。

如果目标位置已有普通目录或联接指向旧工程，脚本会停止。先核对并备份其中的未提交文件，移开冲突目录或旧联接，再运行脚本。
