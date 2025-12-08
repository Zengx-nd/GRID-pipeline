import numpy as np
cimport numpy as np
from libc.stdint cimport uint32_t, uint8_t

# CRC32-C table (same as in parity_check.py)
cdef uint32_t crc32_c_table[256]

# Initialize the table
crc32_c_table[0] = 0x00000000
crc32_c_table[1] = 0xF26B8303
crc32_c_table[2] = 0xE13B70F7
crc32_c_table[3] = 0x1350F3F4
crc32_c_table[4] = 0xC79A971F
crc32_c_table[5] = 0x35F1141C
crc32_c_table[6] = 0x26A1E7E8
crc32_c_table[7] = 0xD4CA64EB
crc32_c_table[8] = 0x8AD958CF
crc32_c_table[9] = 0x78B2DBCC
crc32_c_table[10] = 0x6BE22838
crc32_c_table[11] = 0x9989AB3B
crc32_c_table[12] = 0x4D43CFD0
crc32_c_table[13] = 0xBF284CD3
crc32_c_table[14] = 0xAC78BF27
crc32_c_table[15] = 0x5E133C24
crc32_c_table[16] = 0x105EC76F
crc32_c_table[17] = 0xE235446C
crc32_c_table[18] = 0xF165B798
crc32_c_table[19] = 0x030E349B
crc32_c_table[20] = 0xD7C45070
crc32_c_table[21] = 0x25AFD373
crc32_c_table[22] = 0x36FF2087
crc32_c_table[23] = 0xC494A384
crc32_c_table[24] = 0x9A879FA0
crc32_c_table[25] = 0x68EC1CA3
crc32_c_table[26] = 0x7BBCEF57
crc32_c_table[27] = 0x89D76C54
crc32_c_table[28] = 0x5D1D08BF
crc32_c_table[29] = 0xAF768BBC
crc32_c_table[30] = 0xBC267848
crc32_c_table[31] = 0x4E4DFB4B
crc32_c_table[32] = 0x20BD8EDE
crc32_c_table[33] = 0xD2D60DDD
crc32_c_table[34] = 0xC186FE29
crc32_c_table[35] = 0x33ED7D2A
crc32_c_table[36] = 0xE72719C1
crc32_c_table[37] = 0x154C9AC2
crc32_c_table[38] = 0x061C6936
crc32_c_table[39] = 0xF477EA35
crc32_c_table[40] = 0xAA64D611
crc32_c_table[41] = 0x580F5512
crc32_c_table[42] = 0x4B5FA6E6
crc32_c_table[43] = 0xB93425E5
crc32_c_table[44] = 0x6DFE410E
crc32_c_table[45] = 0x9F95C20D
crc32_c_table[46] = 0x8CC531F9
crc32_c_table[47] = 0x7EAEB2FA
crc32_c_table[48] = 0x30E349B1
crc32_c_table[49] = 0xC288CAB2
crc32_c_table[50] = 0xD1D83946
crc32_c_table[51] = 0x23B3BA45
crc32_c_table[52] = 0xF779DEAE
crc32_c_table[53] = 0x05125DAD
crc32_c_table[54] = 0x1642AE59
crc32_c_table[55] = 0xE4292D5A
crc32_c_table[56] = 0xBA3A117E
crc32_c_table[57] = 0x4851927D
crc32_c_table[58] = 0x5B016189
crc32_c_table[59] = 0xA96AE28A
crc32_c_table[60] = 0x7DA08661
crc32_c_table[61] = 0x8FCB0562
crc32_c_table[62] = 0x9C9BF696
crc32_c_table[63] = 0x6EF07595
crc32_c_table[64] = 0x417B1DBC
crc32_c_table[65] = 0xB3109EBF
crc32_c_table[66] = 0xA0406D4B
crc32_c_table[67] = 0x522BEE48
crc32_c_table[68] = 0x86E18AA3
crc32_c_table[69] = 0x748A09A0
crc32_c_table[70] = 0x67DAFA54
crc32_c_table[71] = 0x95B17957
crc32_c_table[72] = 0xCBA24573
crc32_c_table[73] = 0x39C9C670
crc32_c_table[74] = 0x2A993584
crc32_c_table[75] = 0xD8F2B687
crc32_c_table[76] = 0x0C38D26C
crc32_c_table[77] = 0xFE53516F
crc32_c_table[78] = 0xED03A29B
crc32_c_table[79] = 0x1F682198
crc32_c_table[80] = 0x5125DAD3
crc32_c_table[81] = 0xA34E59D0
crc32_c_table[82] = 0xB01EAA24
crc32_c_table[83] = 0x42752927
crc32_c_table[84] = 0x96BF4DCC
crc32_c_table[85] = 0x64D4CECF
crc32_c_table[86] = 0x77843D3B
crc32_c_table[87] = 0x85EFBE38
crc32_c_table[88] = 0xDBFC821C
crc32_c_table[89] = 0x2997011F
crc32_c_table[90] = 0x3AC7F2EB
crc32_c_table[91] = 0xC8AC71E8
crc32_c_table[92] = 0x1C661503
crc32_c_table[93] = 0xEE0D9600
crc32_c_table[94] = 0xFD5D65F4
crc32_c_table[95] = 0x0F36E6F7
crc32_c_table[96] = 0x61C69362
crc32_c_table[97] = 0x93AD1061
crc32_c_table[98] = 0x80FDE395
crc32_c_table[99] = 0x72966096
crc32_c_table[100] = 0xA65C047D
crc32_c_table[101] = 0x5437877E
crc32_c_table[102] = 0x4767748A
crc32_c_table[103] = 0xB50CF789
crc32_c_table[104] = 0xEB1FCBAD
crc32_c_table[105] = 0x197448AE
crc32_c_table[106] = 0x0A24BB5A
crc32_c_table[107] = 0xF84F3859
crc32_c_table[108] = 0x2C855CB2
crc32_c_table[109] = 0xDEEEDFB1
crc32_c_table[110] = 0xCDBE2C45
crc32_c_table[111] = 0x3FD5AF46
crc32_c_table[112] = 0x7198540D
crc32_c_table[113] = 0x83F3D70E
crc32_c_table[114] = 0x90A324FA
crc32_c_table[115] = 0x62C8A7F9
crc32_c_table[116] = 0xB602C312
crc32_c_table[117] = 0x44694011
crc32_c_table[118] = 0x5739B3E5
crc32_c_table[119] = 0xA55230E6
crc32_c_table[120] = 0xFB410CC2
crc32_c_table[121] = 0x092A8FC1
crc32_c_table[122] = 0x1A7A7C35
crc32_c_table[123] = 0xE811FF36
crc32_c_table[124] = 0x3CDB9BDD
crc32_c_table[125] = 0xCEB018DE
crc32_c_table[126] = 0xDDE0EB2A
crc32_c_table[127] = 0x2F8B6829
crc32_c_table[128] = 0x82F63B78
crc32_c_table[129] = 0x709DB87B
crc32_c_table[130] = 0x63CD4B8F
crc32_c_table[131] = 0x91A6C88C
crc32_c_table[132] = 0x456CAC67
crc32_c_table[133] = 0xB7072F64
crc32_c_table[134] = 0xA457DC90
crc32_c_table[135] = 0x563C5F93
crc32_c_table[136] = 0x082F63B7
crc32_c_table[137] = 0xFA44E0B4
crc32_c_table[138] = 0xE9141340
crc32_c_table[139] = 0x1B7F9043
crc32_c_table[140] = 0xCFB5F4A8
crc32_c_table[141] = 0x3DDE77AB
crc32_c_table[142] = 0x2E8E845F
crc32_c_table[143] = 0xDCE5075C
crc32_c_table[144] = 0x92A8FC17
crc32_c_table[145] = 0x60C37F14
crc32_c_table[146] = 0x73938CE0
crc32_c_table[147] = 0x81F80FE3
crc32_c_table[148] = 0x55326B08
crc32_c_table[149] = 0xA759E80B
crc32_c_table[150] = 0xB4091BFF
crc32_c_table[151] = 0x466298FC
crc32_c_table[152] = 0x1871A4D8
crc32_c_table[153] = 0xEA1A27DB
crc32_c_table[154] = 0xF94AD42F
crc32_c_table[155] = 0x0B21572C
crc32_c_table[156] = 0xDFEB33C7
crc32_c_table[157] = 0x2D80B0C4
crc32_c_table[158] = 0x3ED04330
crc32_c_table[159] = 0xCCBBC033
crc32_c_table[160] = 0xA24BB5A6
crc32_c_table[161] = 0x502036A5
crc32_c_table[162] = 0x4370C551
crc32_c_table[163] = 0xB11B4652
crc32_c_table[164] = 0x65D122B9
crc32_c_table[165] = 0x97BAA1BA
crc32_c_table[166] = 0x84EA524E
crc32_c_table[167] = 0x7681D14D
crc32_c_table[168] = 0x2892ED69
crc32_c_table[169] = 0xDAF96E6A
crc32_c_table[170] = 0xC9A99D9E
crc32_c_table[171] = 0x3BC21E9D
crc32_c_table[172] = 0xEF087A76
crc32_c_table[173] = 0x1D63F975
crc32_c_table[174] = 0x0E330A81
crc32_c_table[175] = 0xFC588982
crc32_c_table[176] = 0xB21572C9
crc32_c_table[177] = 0x407EF1CA
crc32_c_table[178] = 0x532E023E
crc32_c_table[179] = 0xA145813D
crc32_c_table[180] = 0x758FE5D6
crc32_c_table[181] = 0x87E466D5
crc32_c_table[182] = 0x94B49521
crc32_c_table[183] = 0x66DF1622
crc32_c_table[184] = 0x38CC2A06
crc32_c_table[185] = 0xCAA7A905
crc32_c_table[186] = 0xD9F75AF1
crc32_c_table[187] = 0x2B9CD9F2
crc32_c_table[188] = 0xFF56BD19
crc32_c_table[189] = 0x0D3D3E1A
crc32_c_table[190] = 0x1E6DCDEE
crc32_c_table[191] = 0xEC064EED
crc32_c_table[192] = 0xC38D26C4
crc32_c_table[193] = 0x31E6A5C7
crc32_c_table[194] = 0x22B65633
crc32_c_table[195] = 0xD0DDD530
crc32_c_table[196] = 0x0417B1DB
crc32_c_table[197] = 0xF67C32D8
crc32_c_table[198] = 0xE52CC12C
crc32_c_table[199] = 0x1747422F
crc32_c_table[200] = 0x49547E0B
crc32_c_table[201] = 0xBB3FFD08
crc32_c_table[202] = 0xA86F0EFC
crc32_c_table[203] = 0x5A048DFF
crc32_c_table[204] = 0x8ECEE914
crc32_c_table[205] = 0x7CA56A17
crc32_c_table[206] = 0x6FF599E3
crc32_c_table[207] = 0x9D9E1AE0
crc32_c_table[208] = 0xD3D3E1AB
crc32_c_table[209] = 0x21B862A8
crc32_c_table[210] = 0x32E8915C
crc32_c_table[211] = 0xC083125F
crc32_c_table[212] = 0x144976B4
crc32_c_table[213] = 0xE622F5B7
crc32_c_table[214] = 0xF5720643
crc32_c_table[215] = 0x07198540
crc32_c_table[216] = 0x590AB964
crc32_c_table[217] = 0x90321367
crc32_c_table[218] = 0xB831C993
crc32_c_table[219] = 0x4A5A4A90
crc32_c_table[220] = 0x9E902E7B
crc32_c_table[221] = 0x6CFBAD78
crc32_c_table[222] = 0x7FAB5E8C
crc32_c_table[223] = 0x8DC0DD8F
crc32_c_table[224] = 0xE330A81A
crc32_c_table[225] = 0x115B2B19
crc32_c_table[226] = 0x020BD8ED
crc32_c_table[227] = 0xF0605BEE
crc32_c_table[228] = 0x24AA3F05
crc32_c_table[229] = 0xD6C1BC06
crc32_c_table[230] = 0xC5914FF2
crc32_c_table[231] = 0x37FACCF1
crc32_c_table[232] = 0x69E9F0D5
crc32_c_table[233] = 0x9B8273D6
crc32_c_table[234] = 0x88D28022
crc32_c_table[235] = 0x7AB90321
crc32_c_table[236] = 0xAE7367CA
crc32_c_table[237] = 0x5C18E4C9
crc32_c_table[238] = 0x4F48173D
crc32_c_table[239] = 0xBD23943E
crc32_c_table[240] = 0xF36E6F75
crc32_c_table[241] = 0x0105EC76
crc32_c_table[242] = 0x12551F82
crc32_c_table[243] = 0xE811FF36
crc32_c_table[244] = 0x3CDB9BDD
crc32_c_table[245] = 0xCEB018DE
crc32_c_table[246] = 0xDDE0EB2A
crc32_c_table[247] = 0x2F8B6829
crc32_c_table[248] = 0x82F63B78
crc32_c_table[249] = 0x709DB87B
crc32_c_table[250] = 0x63CD4B8F
crc32_c_table[251] = 0x91A6C88C
crc32_c_table[252] = 0x456CAC67
crc32_c_table[253] = 0xB7072F64
crc32_c_table[254] = 0xA457DC90
crc32_c_table[255] = 0x563C5F93

def crc32_c_cython(np.ndarray[np.uint8_t, ndim=2] data):
    """
    Fast CRC32-C implementation using Cython.
    
    Parameters:
    data: numpy array of uint8, shape (n, m)
        Input data, each row is a separate buffer to compute CRC for.
        
    Returns:
    numpy array of uint32, shape (n,)
        CRC32-C checksum for each row in data.
    """
    cdef np.ndarray[np.uint32_t, ndim=1] crc_result
    cdef uint32_t crc
    cdef int n, m, i, j
    
    n = data.shape[0]
    m = data.shape[1]
    
    crc_result = np.zeros(n, dtype=np.uint32)
    
    for i in range(n):
        crc = 0xffffffff
        for j in range(m):
            crc = (crc >> 8) ^ crc32_c_table[(crc ^ data[i, j]) & 0xff]
        crc_result[i] = crc ^ 0xffffffff
    
    return crc_result

# Also provide a version that accepts 1D arrays
def crc32_c_cython_1d(np.ndarray[np.uint8_t, ndim=1] data):
    """
    Fast CRC32-C implementation for 1D arrays using Cython.
    
    Parameters:
    data: numpy array of uint8, shape (m,)
        Input data buffer.
        
    Returns:
    uint32
        CRC32-C checksum for the data.
    """
    cdef uint32_t crc = 0xffffffff
    cdef int m, j
    
    m = data.shape[0]
    
    for j in range(m):
        crc = (crc >> 8) ^ crc32_c_table[(crc ^ data[j]) & 0xff]
    
    return crc ^ 0xffffffff