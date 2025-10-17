// Debug stuff
PVector mousePosition = new PVector(0, 0);
//
 
int NO_OF_BUILDINGS = 7;
ArrayList<Building> buildings;
Character character;

interface DrawFunctions {
  void draw();
  void setup();
  void update();
}

// class Animation {
//   PImage[] sprites;
//   int spriteCount;
//   int sprite;  

//   Animation(String animName, int iSpriteCount, int iSprite) {
//     spriteCount = iSpriteCount;
    
    
//   }
// }

class CollisionBox {
  int width, height;
  PVector position;
  color tColor;

  CollisionBox(int iWidth, int iHeight, PVector iPosition, color iColor) {
      width = iWidth;
      height = iHeight;
      position = iPosition;
      tColor = iColor;
  }
  
  CollisionBox(int iWidth, int iHeight, PVector iPosition) {
      width = iWidth;
      height = iHeight;
      position = iPosition;
      tColor = color(0, 0, 0, 0);
  }
    
  void setup() {
  }

  void draw() {
    noFill();
    stroke(tColor);
    rect(position.x, position.y, width, height);
  }
}

class Building implements DrawFunctions {
  // CollisionBox collisionBox;
  PImage image;
  PVector position;
  PVector imageSize;

  Building(PImage pimage, PVector iPosition, PVector pImageSize) {
    // collisionBox = iCollisionBox;
    image = pimage;
    position = iPosition;
    imageSize = pImageSize;
  }

  void draw() {
    image(image, position.x, position.y, imageSize.x, imageSize.y);
  }

  void setup() {
  }

  void update() {
  }
}

class Character implements DrawFunctions {
  String name;
  ArrayList<PImage> animation;
  int currentFrame;
  PVector position;
  
  Character(String iName, ArrayList<PImage> animation, PVector iPosition) {
    name = iName;
    animation = animation;
    position = iPosition;
    currentFrame = 0;
  }

  void setup() {}
  void draw() {
    image(animation.get(0), position.x, position.y);
  }
  void update() {}
}

class Skirt implements DrawFunctions {
  void draw() {}
  void setup() {}
  void update() {} 
}

class Car implements DrawFunctions {
  void draw() {}
  void setup() {}
  void update() {}
}

class AirVent implements DrawFunctions {
  void draw() {}
  void setup() {}
  void update() {}
}

class Piano implements DrawFunctions {
  void draw() {}
  void setup() {}
  void update() {}
}

class Sound {
  
}

// Setup, draw, update 
void setup() {
  fullScreen(P2D, 1);
  background(#000000);
  
  int buildingWidth = width / NO_OF_BUILDINGS;
  int buildingHeight = 600;

  PImage buildingImage = loadImage("building.png");
  
  // Character animations
  PImage skirt1 = loadImage("skirt1.png");
  PImage skirt2 = loadImage("skirt2.png");
  ArrayList<PImage> animations = new ArrayList();
  animations.add(skirt1);
  animations.add(skirt2);
  //
  print(animations);
  
  buildings = new ArrayList<Building>();
  
  character = new Character("Marilyn Monroe", animations, new PVector(width/2, height/2));

  for(int i=0; i<NO_OF_BUILDINGS; i+=1) {
    Building building = new Building(buildingImage, new PVector(buildingWidth*i, 0), new PVector(buildingWidth, buildingHeight));
    buildings.add(building);
  }

}

void draw() {
  fill(#FF0000);

  for(Building building : buildings) {
    building.draw();
  }
  character.draw();
}

void update() {}

void mousePressed() {
  // character.currentFrame = 1;
}

// Events
void mouseMoved() {
}
