# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name StaticPathGenerator
extends JObject

const jinterfaces_StaticPathGenerator = " PathGeneratorInterface "
const jclassname_StaticPathGenerator = "org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator"
var logUtil = null
var basicArrayListUtil_pStaticPathGenerator = null

func jfields_StaticPathGenerator():
    self.logUtil = LogUtil.getInstance_0()
    self.basicArrayListUtil_pStaticPathGenerator = BasicArrayListUtil.getInstance_0()
    return self

func jinit_StaticPathGenerator_0():
    super.jinit_JObject_0()
    self.jfields_StaticPathGenerator()
    PreLogUtil.put_3("Using Static Path Finding", self, CommonStrings.getInstance_0().CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_2(geographicMapInterface, totalPaths):
    pass

func getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2(geographicMapCellPositionFactory, pathList):
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = pathList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var basicGeographicMapCellPosition = null
    var geographicMapCellPosition = null
    if true:
        var index = 0
        while (index < size):
            basicGeographicMapCellPosition = pathList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(basicGeographicMapCellPosition.getColumn_0(), basicGeographicMapCellPosition.getRow_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            list.add_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return list

func createList_4(geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var pathCacheFactory = PathCacheFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var mapIdInteger = geographicMapInterface.getAllBinaryTiledLayer_0().getDataId_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = pathCacheFactory.getOrCreate_1(mapIdInteger)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(list, self.basicArrayListUtil_pStaticPathGenerator.getImmutableInstance_0()):
            list = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var id = (((int(PathData.getInstance_0().OFFSET + J.d_intValue_0(mapIdInteger)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var basicList = pathCacheFactory.getOrCreate_1(smallIntegerSingletonFactory.getAt_1(id))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = basicList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var pathList = null
            if true:
                var index = 0
                while (index < size):
                    pathList = getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2(geographicMapCellPositionFactory, basicList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    list.add_1(pathList)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            pathCacheFactory.add_2(mapIdInteger, list)
            if JThrowable.any_pending and JThrowable.pending != null: break
            pathCacheFactory.remove_1(smallIntegerSingletonFactory.getAt_1(id))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Using Cached Path(s): ").append_1(StringUtil.getInstance_0().toString_1(list))), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return list
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

