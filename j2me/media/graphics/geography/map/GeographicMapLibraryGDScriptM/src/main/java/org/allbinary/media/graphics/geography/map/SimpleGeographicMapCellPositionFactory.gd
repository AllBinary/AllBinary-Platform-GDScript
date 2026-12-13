# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name SimpleGeographicMapCellPositionFactory
extends JObject

const jinterfaces_SimpleGeographicMapCellPositionFactory = " GeographicMapCellPositionFactoryInterface "
const jclassname_SimpleGeographicMapCellPositionFactory = "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"
static var NULL_GEOGRAPHIC_MAP_CELL_POSITION = null
static func jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION():
    jclinit_SimpleGeographicMapCellPositionFactory()
    return NULL_GEOGRAPHIC_MAP_CELL_POSITION
static func jset_NULL_GEOGRAPHIC_MAP_CELL_POSITION(value):
    jclinit_SimpleGeographicMapCellPositionFactory()
    NULL_GEOGRAPHIC_MAP_CELL_POSITION = value
    return value

static var jclinitstate_SimpleGeographicMapCellPositionFactory = false
static func jclinit_SimpleGeographicMapCellPositionFactory():
    if jclinitstate_SimpleGeographicMapCellPositionFactory:
        return
    jclinitstate_SimpleGeographicMapCellPositionFactory = true
    NULL_GEOGRAPHIC_MAP_CELL_POSITION = GeographicMapCellPosition.new().jinit_GeographicMapCellPosition_6((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func jfields_SimpleGeographicMapCellPositionFactory():
    return self

func jinit_SimpleGeographicMapCellPositionFactory_0():
    jclinit_SimpleGeographicMapCellPositionFactory()
    super.jinit_JObject_0()
    self.jfields_SimpleGeographicMapCellPositionFactory()
    return self

func getInstance_7(geographicMapInterface, i_column, i_row, columns, rows, width, height):
    return GeographicMapCellPosition.new().jinit_GeographicMapCellPosition_6(i_column, i_row, columns, rows, width, height)

