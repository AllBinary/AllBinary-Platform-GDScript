# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name UnitItemArrayFactory
extends JObject

const jinterfaces_UnitItemArrayFactory = " ItemArraySingletonFactoryInterface "
const jclassname_UnitItemArrayFactory = "org.allbinary.game.layer.unit.UnitItemArrayFactory"
var commonSeps = null
var basicColor = null
var resources = null
static var ITEMS = null
static func jget_ITEMS():
    jclinit_UnitItemArrayFactory()
    return ITEMS
static func jset_ITEMS(value):
    jclinit_UnitItemArrayFactory()
    ITEMS = value
    return value

static var jclinitstate_UnitItemArrayFactory = false
static func jclinit_UnitItemArrayFactory():
    if jclinitstate_UnitItemArrayFactory:
        return
    jclinitstate_UnitItemArrayFactory = true
    ITEMS = CustomItemUtil.getInstance_0().CUSTOM_ITEM_ARRAY

func jfields_UnitItemArrayFactory():
    self.commonSeps = CommonSeps.getInstance_0()
    self.basicColor = BasicColorFactory.getInstance_0().WHITE
    return self

func jinit_UnitItemArrayFactory_1(resources):
    jclinit_UnitItemArrayFactory()
    super.jinit_JObject_0()
    self.jfields_UnitItemArrayFactory()
    self.resources = resources
    return self

func createFlagItem_2(flagResources, layerInterfaceFactoryInterface):
    var name = flagResources.NAME
    var index = J.s_indexOf_1(name, self.commonSeps.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (index >= 0):
        name = J.s_substring_1(name, index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return createNamedFlagItem_3(flagResources, name, layerInterfaceFactoryInterface)

func createNamedFlagItem_3(flagResources, name, layerInterfaceFactoryInterface):
    var IMAGE_CACHE = GameFeatureImageCacheFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = IMAGE_CACHE.getWithKey_1(flagResources.RESOURCE_ICON)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var item = LayerInterfaceFactoryImageItem.new().jinit_LayerInterfaceFactoryImageItem_7(name, image, LcduiImageItem.jget_LAYOUT_DEFAULT(), flagResources.NAME, self.basicColor, [RTSLayerTextAnimation.new().jinit_RTSLayerTextAnimation_2(RTSGameStrings.getInstance_0().DRAGGABLE, image)], layerInterfaceFactoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return item

func getItems_0():
    return UnitItemArrayFactory.ITEMS

func getResources_0():
    return self.resources

func indexOf_1(basicGameResources):
    if true:
        var index = (((int(J.jlen(self.resources) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            if J.jsame(self.resources[index], basicGameResources):
                return index
            index = J.jint(index - 1)
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

