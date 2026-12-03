package game.entity.items.abilities;

import flixel.util.FlxCollision;

class Ability_Teleport extends Ability
{
	public function new()
	{
		super(false, 0, null, 3, 0.5, 0, 1);
		this.skillpoints = 1;
	}

	override function functionSpell()
	{
		super.functionSpell();

		for (entity in PlayState.groupEntities)
		{
			if (entity != selfEntity && !entity.dead && entity.typeEntity == BUILDING && entity.team == selfEntity.team)
			{

				if (entity.rangeAttackHitBox.overlapsPoint(FlxG.mouse.getWorldPosition()))
				{
					
                    selfEntity.setEntityPosition(FlxG.mouse.x,FlxG.mouse.y);
                    item.removeItem();
				}
			}
		}



	}
}
