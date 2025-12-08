from setuptools import setup, Extension
from Cython.Build import cythonize
import numpy as np

# 创建Cython扩展
extensions = [
    Extension(
        "crc32_cython",  # 模块名称
        ["crc32_cython.pyx"],  # 源文件
        include_dirs=[np.get_include()],  # 包含numpy头文件
        extra_compile_args=["-O3", "-march=native"],  # 优化选项
    )
]

setup(
    name="CRC32-C Cython Extension",
    ext_modules=cythonize(extensions),
    include_dirs=[np.get_include()],
)
