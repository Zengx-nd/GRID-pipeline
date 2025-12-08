import time
import numpy as np
import zlib
import binascii
import crc32c

def test_builtin_crc_libraries():
    """
    Test the performance of built-in CRC libraries in Python.
    """
    print("Testing performance of built-in CRC libraries in Python...")
    
    # Data sizes to test (rows, columns)
    data_sizes = [
        (1000, 100),
        (10000, 100),
        (100000, 100),
        (500000, 100)
    ]
    
    print("\nSingle CRC calculation for entire dataset:")
    print("Data size (rows, cols) | zlib.crc32 | binascii.crc32 | crc32c.crc32c | zlib time | binascii time | crc32c time")
    print("----------------------------------------------------------------------------------------------------------")
    
    for size in data_sizes:
        # Generate random data
        data = np.random.randint(0, 256, size=size, dtype=np.uint8)
        data_bytes = data.tobytes()
        
        # Test zlib.crc32
        start = time.time()
        zlib_crc = zlib.crc32(data_bytes)
        zlib_time = (time.time() - start) * 1000
        
        # Test binascii.crc32
        start = time.time()
        binascii_crc = binascii.crc32(data_bytes)
        binascii_time = (time.time() - start) * 1000
        
        # Test crc32c.crc32c
        start = time.time()
        crc32c_crc = crc32c.crc32c(data_bytes)
        crc32c_time = (time.time() - start) * 1000
        
        print(f"({size[0]}, {size[1]})    | {zlib_crc:08x} | {binascii_crc:08x} | {crc32c_crc:08x} | {zlib_time:9.3f} | {binascii_time:14.3f} | {crc32c_time:9.3f}")
    
    print("\nRow-by-row CRC calculation (comparable to our original implementation):")
    print("Data size (rows, cols) | zlib time | binascii time | crc32c time")
    print("------------------------------------------------------------------")
    
    for size in data_sizes:
        # Generate random data
        data = np.random.randint(0, 256, size=size, dtype=np.uint8)
        
        # Test zlib.crc32 row by row
        start = time.time()
        for row in data:
            zlib.crc32(row.tobytes())
        zlib_time = (time.time() - start) * 1000
        
        # Test binascii.crc32 row by row
        start = time.time()
        for row in data:
            binascii.crc32(row.tobytes())
        binascii_time = (time.time() - start) * 1000
        
        # Test crc32c.crc32c row by row
        start = time.time()
        for row in data:
            crc32c.crc32c(row)
        crc32c_time = (time.time() - start) * 1000
        
        print(f"({size[0]}, {size[1]})    | {zlib_time:9.3f} | {binascii_time:14.3f} | {crc32c_time:9.3f}")

if __name__ == "__main__":
    test_builtin_crc_libraries()
