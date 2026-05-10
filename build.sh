#!/bin/bash

set -e

echo "=========================================="
echo "开始处理 freedos_v1/ 目录"
echo "=========================================="

cd freedos_v1/

echo "解压 blkfiles.tar.gz..."
tar -xzf blkfiles.tar.gz

echo "解压所有 .bin.en.gz 文件..."
for i in $(seq -w 0 2047); do
    file="blk${i}.bin.en.gz"
    if [ -f "$file" ]; then
        gunzip -k "$file"
        echo "已解压: $file"
    else
        echo "警告: 文件 $file 不存在"
    fi
done

echo "创建软链接..."
for i in $(seq -w 0 2047); do
    source="blk${i}.bin.en"
    target="blk${i}.bin"
    if [ -f "$source" ]; then
        ln -sf "$source" "$target"
        echo "已创建链接: $source -> $target"
    else
        echo "警告: 源文件 $source 不存在"
    fi
done

echo "freedos_v1/ 处理完成！"

echo ""
echo "=========================================="
echo "开始处理 win2k_v2/ 目录"
echo "=========================================="

cd ../win2k_v2

echo "解压 blkfiles.tar.gz..."
tar -xzf blkfiles.tar.gz

echo "解压所有 .bin.en.gz 文件..."
for i in $(seq -w 0 4095); do
    file="blk${i}.bin.en.gz"
    if [ -f "$file" ]; then
        gunzip -k "$file"
        echo "已解压: $file"
    else
        echo "警告: 文件 $file 不存在"
    fi
done

echo "创建软链接..."
for i in $(seq -w 0 4095); do
    source="blk${i}.bin.en"
    target="blk${i}.bin"
    if [ -f "$source" ]; then
        ln -sf "$source" "$target"
        echo "已创建链接: $source -> $target"
    else
        echo "警告: 源文件 $source 不存在"
    fi
done

echo "blk 文件处理完成！"

echo ""
echo "开始处理 grpfiles.tar.gz..."
echo "解压 grpfiles.tar.gz..."
tar -xzf grpfiles.tar.gz

echo "解压所有 .bin.en.gz 文件..."
for i in $(seq -w 0 15); do
    file="grp${i}.bin.en.gz"
    if [ -f "$file" ]; then
        gunzip -k "$file"
        echo "已解压: $file"
    else
        echo "警告: 文件 $file 不存在"
    fi
done

echo "创建软链接..."
for i in $(seq -w 0 15); do
    source="grp${i}.bin.en"
    target="grp${i}.bin"
    if [ -f "$source" ]; then
        ln -sf "$source" "$target"
        echo "已创建链接: $source -> $target"
    else
        echo "警告: 源文件 $source 不存在"
    fi
done

cd ..

echo ""
echo "=========================================="
echo "所有操作完成！当前目录: $(pwd)"
echo "=========================================="