# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.platform
class_name BasicPlatormGeographicMapCellTypeFactory
extends GeographicMapCellTypeFactory

const jinterfaces_BasicPlatormGeographicMapCellTypeFactory = " "
const jclassname_BasicPlatormGeographicMapCellTypeFactory = "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory"
var enumerationUtil = null
var BLOCK_CELL_TYPE = null
var JUMP_THRU_CELL_TYPE = null
var LADDER_CELL_TYPE = null
var maxTileId = 0

func jfields_BasicPlatormGeographicMapCellTypeFactory():
    self.enumerationUtil = EnumerationUtil.getInstance_0()
    return self

func jinit_BasicPlatormGeographicMapCellTypeFactory_2(tileTypeToTileIdsMap, maxTileId):
    super.jinit_GeographicMapCellTypeFactory_0()
    self.jfields_BasicPlatormGeographicMapCellTypeFactory()
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(commonStrings.START, self, commonStrings.INIT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.maxTileId = maxTileId
    GeographicMapCellType.new().jinit_GeographicMapCellType_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType.createType_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE
    var LADDER_CELL_TYPE = BLOCK_CELL_TYPE
    var PLATFORM = "Platform"
    var JUMP_TRHU = "JumpThru"
    var LADDER = "Ladder"
    var enumeration = tileTypeToTileIdsMap.keys_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var idsWithTypeList = null
    var key = null
    var basicPlatormGeographicMapCellType = null
    while self.enumerationUtil.hasMoreElements_1(enumeration):
        key = self.enumerationUtil.nextElement_1(enumeration)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(key, self, commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        idsWithTypeList = tileTypeToTileIdsMap.get_1(key)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.new().jinit_BasicPlatormGeographicMapCellType_1(idsWithTypeList)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if J.s_equals_1(key, PLATFORM):
            BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if J.s_equals_1(key, JUMP_TRHU):
            JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if J.s_equals_1(key, LADDER):
            LADDER_CELL_TYPE = basicPlatormGeographicMapCellType
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
    self.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE
    self.LADDER_CELL_TYPE = LADDER_CELL_TYPE
    GeographicMapCellType.new().jinit_GeographicMapCellType_2((((int(self.maxTileId - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GeographicMapCellType.new().jinit_GeographicMapCellType_2((((int(self.maxTileId - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getStartType_0():
    return (((int(self.maxTileId - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getEndType_0():
    return (((int(self.maxTileId - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getEmptyType_0():
    return 0

func isPath_1(cellType):
    if (cellType.getType_0() == 0):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

