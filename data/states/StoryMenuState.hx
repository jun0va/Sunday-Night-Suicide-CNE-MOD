var bgSpr:FunkinSprite;

function create(){
    insert(0, bgSpr = new FunkinSprite(0, 0, Paths.image('menus/storymenu/menu_street')));
    bgSpr.screenCenter();
    bgSpr.y -= 100;
}

function update()
    weekBG.alpha = 0;