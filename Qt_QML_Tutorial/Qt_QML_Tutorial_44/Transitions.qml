import QtQuick

Item {
    id: root
    property Item page

    NumberAnimation{
        id: slideAnimation
        target: root.page
        property: "x"
        duration: 300
        easing.type: Easing.InOutQuad
    }

    NumberAnimation{
        id: fadeAnimation
        target: root.page
        property: "opacity"
        duration: 250
    }

    ParallelAnimation{
        id: scaleAnimation
        NumberAnimation{ target: root.page; property: "opacity"; duration: 250 }
        NumberAnimation{ target: root.page; property: "scale"; duration: 250 }
    }

    Rotation {
        id: cubeRotation
        origin.x: root.page ? root.page.width : 0
        origin.y: root.page ? root.page.height / 2 : 0
        axis.y: 1
        angle: 0
    }

    NumberAnimation{
        id: cubeAnimation
        target: cubeRotation
        property: "angle"
        duration: 350
        easing.type: Easing.InOutQuad
    }

    ParallelAnimation{
        id: parallaxAnimation
        NumberAnimation{ target: root.page; property: "x"; duration: 300 }
        NumberAnimation{ target: root.page; property: "opacity"; duration: 300 }
    }


    function play(type, pg){
        root.page = pg;
        switch(type){
            case "slide":
                pg.x=pg.width;
                slideAnimation.to = 0;
                slideAnimation.start();
                break;
            case "fade":
                pg.opacity = 0;
                fadeAnimation.to = 1;
                fadeAnimation.start();
                break;
            case "scale":
                pg.scale = 0.9;
                pg.opacity = 0;
                scaleAnimation.animations[0].to = 1;
                scaleAnimation.animations[1].to = 1;
                scaleAnimation.start();
                break;
            case "cube":
                pg.transform = [cubeRotation];
                cubeRotation.angle = -90;
                cubeAnimation.to = 0;
                cubeAnimation.start();
                break;
            case "parallax":
                pg.x = 80;
                pg.opacity = 0.8;
                parallaxAnimation.animations[0].to = 0;
                parallaxAnimation.animations[1].to = 1;
                parallaxAnimation.start();
                break;

        }
    }
}
