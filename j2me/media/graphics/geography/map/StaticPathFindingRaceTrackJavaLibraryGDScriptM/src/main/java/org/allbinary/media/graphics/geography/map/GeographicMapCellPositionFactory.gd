# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellPositionFactory
extends GeographicMapCellPositionBaseFactory

const jinterfaces_GeographicMapCellPositionFactory = " "
const jclassname_GeographicMapCellPositionFactory = "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactory"
var logUtil = null
static var hashtable = null
static func jget_hashtable():
    jclinit_GeographicMapCellPositionFactory()
    return hashtable
static func jset_hashtable(value):
    jclinit_GeographicMapCellPositionFactory()
    hashtable = value
    return value

static var jclinitstate_GeographicMapCellPositionFactory = false
static func jclinit_GeographicMapCellPositionFactory():
    if jclinitstate_GeographicMapCellPositionFactory:
        return
    jclinitstate_GeographicMapCellPositionFactory = true
    hashtable = StdUtil.getInstance_0().createHashtable_0()

func jfields_GeographicMapCellPositionFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GeographicMapCellPositionFactory_0():
    jclinit_GeographicMapCellPositionFactory()
    super.jinit_GeographicMapCellPositionBaseFactory_0()
    self.jfields_GeographicMapCellPositionFactory()
    return self

func getInstance_1(geographicMapInterface):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPositionFactoryCanBeNull = GeographicMapCellPositionFactory.hashtable.get_1(allBinaryTiledLayer.getDataId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (geographicMapCellPositionFactoryCanBeNull == null):
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint_1(J.d_intValue_0(allBinaryTiledLayer.getDataId_0()))), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        geographicMapCellPositionFactoryCanBeNull = BasicGeographicMapCellPositionFactory.new().jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        GeographicMapCellPositionFactory.hashtable.put_2(allBinaryTiledLayer.getDataId_0(), geographicMapCellPositionFactoryCanBeNull)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return geographicMapCellPositionFactoryCanBeNull
    else:
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint_1(J.d_intValue_0(allBinaryTiledLayer.getDataId_0()))), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return geographicMapCellPositionFactoryCanBeNull
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getHashtable_0():
    jclinit_GeographicMapCellPositionFactory()
    return GeographicMapCellPositionFactory.hashtable

