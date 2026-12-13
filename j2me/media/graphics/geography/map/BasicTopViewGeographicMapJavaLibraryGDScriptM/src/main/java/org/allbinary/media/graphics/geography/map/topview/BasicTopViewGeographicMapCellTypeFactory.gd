# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview
class_name BasicTopViewGeographicMapCellTypeFactory
extends GeographicMapCellTypeFactory

const jinterfaces_BasicTopViewGeographicMapCellTypeFactory = " "
const jclassname_BasicTopViewGeographicMapCellTypeFactory = "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory"
var BLOCK_CELL_TYPE = null
var OFF_MAP_CELL_TYPE = null
var FLOOR_CELL_TYPE = null
var DOOR_CELL_TYPE = null
var STAIRS_UP_CELL_TYPE = null
var STAIRS_DOWN_CELL_TYPE = null
var OTHER_CELL_TYPE = null
var maxTileId = 0

func jfields_BasicTopViewGeographicMapCellTypeFactory():
    return self

func jinit_BasicTopViewGeographicMapCellTypeFactory_2(tileTypeToTileIdsMap, maxTileId):
    super.jinit_GeographicMapCellTypeFactory_0()
    self.jfields_BasicTopViewGeographicMapCellTypeFactory()
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(commonStrings.START, self, commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.maxTileId = maxTileId
    var basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var type = 0
    if (geographicMapCellTypeArray[type] == null):
        RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4(CommonStrings.getInstance_0().UNKNOWN, type, 999, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType.createType_3(basicTopViewGeographicMapStrings.DEFAULT, 1, 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE
    var FLOOR_CELL_TYPE = BLOCK_CELL_TYPE
    var DOOR_CELL_TYPE = BLOCK_CELL_TYPE
    var STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE
    var STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE
    var OTHER_CELL_TYPE = BLOCK_CELL_TYPE
    var keyArray = HashtableUtil.getInstance_0().getKeysAsArray_1(tileTypeToTileIdsMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = J.jlen(keyArray)
    var idsWithTypeList = null
    var key = null
    var basicPlatormGeographicMapCellType = null
    if true:
        var index = 0
        while (index < size):
            key = keyArray[index]
            idsWithTypeList = tileTypeToTileIdsMap.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if J.s_equals_1(key, basicTopViewGeographicMapStrings.WALL):
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
            elif J.s_equals_1(key, basicTopViewGeographicMapStrings.OFF_MAP):
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType
            elif J.s_equals_1(key, basicTopViewGeographicMapStrings.FLOOR):
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            elif J.s_equals_1(key, basicTopViewGeographicMapStrings.DOOR):
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            elif J.s_equals_1(key, basicTopViewGeographicMapStrings.STAIRS_UP):
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType
            elif J.s_equals_1(key, basicTopViewGeographicMapStrings.STAIRS_DOWN):
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType
            elif J.s_equals_1(key, basicTopViewGeographicMapStrings.OTHER):
                basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
    self.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE
    self.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE
    self.DOOR_CELL_TYPE = DOOR_CELL_TYPE
    self.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE
    self.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE
    self.OTHER_CELL_TYPE = OTHER_CELL_TYPE
    type = (((int(self.maxTileId - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (geographicMapCellTypeArray[type] == null):
        RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4(commonStrings.START, type, 1, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return self
    type = (((int(self.maxTileId - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (geographicMapCellTypeArray[type] == null):
        RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4(commonStrings.START, type, 1, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getStartType_0():
    return (((int(self.maxTileId - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getEndType_0():
    return (((int(self.maxTileId - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getEmptyType_0():
    return self.FLOOR_CELL_TYPE.getTypes_0()[0]

func isPath_1(cellType):
    if self.FLOOR_CELL_TYPE.isType_1(cellType):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("key: WALL/BLOCK_CELL_TYPE: ").append_1(J.d_toString_0(self.BLOCK_CELL_TYPE)).append_1("key: FLOOR_CELL_TYPE: ").append_1(J.d_toString_0(self.FLOOR_CELL_TYPE)).append_1("key: OTHER_CELL_TYPE: ").append_1(J.d_toString_0(self.OTHER_CELL_TYPE)).append_1("key: OFF_MAP_CELL_TYPE: ").append_1(J.d_toString_0(self.OFF_MAP_CELL_TYPE)).append_1("key: DOOR_CELL_TYPE: ").append_1(J.d_toString_0(self.DOOR_CELL_TYPE)).append_1("key: STAIRS_DOWN_CELL_TYPE: ").append_1(J.d_toString_0(self.STAIRS_DOWN_CELL_TYPE)).append_1("key: STAIRS_UP_CELL_TYPE: ").append_1(J.d_toString_0(self.STAIRS_UP_CELL_TYPE)))

