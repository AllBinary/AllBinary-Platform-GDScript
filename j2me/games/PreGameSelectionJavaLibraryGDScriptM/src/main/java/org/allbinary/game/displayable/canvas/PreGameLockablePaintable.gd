# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
class_name PreGameLockablePaintable
extends LockablePaintable

const jinterfaces_PreGameLockablePaintable = " "
const jclassname_PreGameLockablePaintable = "org.allbinary.game.displayable.canvas.PreGameLockablePaintable"
var halfWidth = 0
var paintableForm = null

func jfields_PreGameLockablePaintable():
    return self

func jinit_PreGameLockablePaintable_2(paintableForm, lockedIndex):
    super.jinit_LockablePaintable_1(lockedIndex)
    self.jfields_PreGameLockablePaintable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.paintableForm = paintableForm
    self.halfWidth = J.jdiv(GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(LockedResources.getInstance_0().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth_0(), 2)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func paint_4(graphics, currentIndex, x, y):
    if (LockedUtil.getInstance_0().isLocked_0() and (getPaintableForm_0().getSelectedIndex_0() >= getLockedIndex_0())):
        getAnimation_0().paintXY_3(graphics, (((int(getPaintableForm_0().getDx_0() - self.halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(getPaintableForm_0().getDy_0() + 34) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPaintableForm_0():
    return self.paintableForm

