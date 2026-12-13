# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name Unit1DecalGameResources
extends BasicGameResources

const jinterfaces_Unit1DecalGameResources = " "
const jclassname_Unit1DecalGameResources = "org.allbinary.game.layer.unit.Unit1DecalGameResources"
static var instance = null
static func jget_instance():
    jclinit_Unit1DecalGameResources()
    return instance
static func jset_instance(value):
    jclinit_Unit1DecalGameResources()
    instance = value
    return value

static var jclinitstate_Unit1DecalGameResources = false
static func jclinit_Unit1DecalGameResources():
    if jclinitstate_Unit1DecalGameResources:
        return
    jclinitstate_Unit1DecalGameResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_Unit1DecalGameResources():
    return self

static func getInstance_0():
    jclinit_Unit1DecalGameResources()
    if J.jsame(Unit1DecalGameResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        Unit1DecalGameResources.instance = Unit1DecalGameResources.new().jinit_Unit1DecalGameResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return Unit1DecalGameResources.instance

func jinit_Unit1DecalGameResources_0():
    jclinit_Unit1DecalGameResources()
    super.jinit_BasicGameResources_0()
    self.jfields_Unit1DecalGameResources()
    var ROOT = "/unit_decal"
    var SMALL = "_20_by_20.png"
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

