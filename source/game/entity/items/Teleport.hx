package game.entity.items;

import game.entity.items.abilities.Ability_Teleport;

class Teleport extends Item
{
    public function new() 
    {
        super(null,[],Ability_Teleport,100);    
    }
}