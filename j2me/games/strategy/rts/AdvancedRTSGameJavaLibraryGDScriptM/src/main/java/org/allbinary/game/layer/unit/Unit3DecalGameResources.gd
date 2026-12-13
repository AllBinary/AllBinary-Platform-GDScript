# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name Unit3DecalGameResources
extends BasicGameResources

const jinterfaces_Unit3DecalGameResources = " "
const jclassname_Unit3DecalGameResources = "org.allbinary.game.layer.unit.Unit3DecalGameResources"
static var instance = null
static func jget_instance():
    jclinit_Unit3DecalGameResources()
    return instance
static func jset_instance(value):
    jclinit_Unit3DecalGameResources()
    instance = value
    return value

static var jclinitstate_Unit3DecalGameResources = false
static func jclinit_Unit3DecalGameResources():
    if jclinitstate_Unit3DecalGameResources:
        return
    jclinitstate_Unit3DecalGameResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_Unit3DecalGameResources():
    return self

static func getInstance_0():
    jclinit_Unit3DecalGameResources()
    if J.jsame(Unit3DecalGameResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        Unit3DecalGameResources.instance = Unit3DecalGameResources.new().jinit_Unit3DecalGameResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return Unit3DecalGameResources.instance

func jinit_Unit3DecalGameResources_0():
    jclinit_Unit3DecalGameResources()
    super.jinit_BasicGameResources_0()
    self.jfields_Unit3DecalGameResources()
    var ROOT = "/unit_decal"
    var SMALL = "_40_by_40.png"
    var MEDIUM = SMALL
    var SIZE_FOUR = SMALL
    var SIZE_FIVE = SMALL
    var SIZE_SIX = SMALL
    var SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
    super.init_2(ROOT, SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func append_2(ROOT, sizeString):
    super.append_2(ROOT, sizeString)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getString_0():
    if AndroidUtil.isAndroid_0():
        return GameGraphicsResourceUtil.getInstance_0().getStringForFeature_1(GraphicsFeatureFactory.getInstance_0().SPRITE_QUARTER_ROTATION_GRAPHICS)
    else:
        return super.getString_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

