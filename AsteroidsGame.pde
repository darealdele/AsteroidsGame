Spaceship ship;
Asteroid roid;
Star[] stars;
ArrayList <Bullet> bullets;
ArrayList <Asteroid> list;
boolean wPressed = false;
boolean aPressed = false;
boolean sPressed = false;
boolean dPressed = false;
boolean ePressed = false;
boolean fPressed = false;
double timer;
int score;
int health = 100;
int healthLost = 0;

public void setup() 
{
  score = 0;
  timer = 0;
  bullets = new ArrayList();
  list = new ArrayList();
  for(int i = 0; i < 40; i++){
    list.add(new Asteroid());  
  }
  ship = new Spaceship();
  size(500,500);
  background(0);
  stars = new Star[250];
  for(int i = 0; i < stars.length; i++){
    stars[i] = new Star();  
  }
}
public void draw() 
{
  if(health == 0){
    background(0);
    fill(255);
    textSize(50);
    textAlign(CENTER);
    text("You Died",250,250);
    text("Press X to Restart",250,300);
    ship.setSpeed(0,0);
    for(int i = list.size(); i < 40; i++){
      list.add(new Asteroid());
    }
  }
  else{
  background(0);
  textAlign(0);
  //Draw scoreboard
  fill(131,105,105);
  beginShape();
  vertex(0,400);
  vertex(500,400);
  vertex(500,500);
  vertex(0,500);
  endShape();
  
  fill(255);
  textSize(40);
  text("Score:" + score,5,435);
  fill(255,0,0);
  beginShape();
  vertex(5,445);
  vertex(130,445);
  vertex(130,465);
  vertex(5,465);
  endShape();
  fill(0,255,0);
  beginShape();
  vertex(5,445);
  vertex(130 - healthLost,445);
  vertex(130 - healthLost,465);
  vertex(5,465);
  endShape();
  
  if (wPressed == true) {
    ship.accelerate(.1);
  }
  if (sPressed == true) {
    ship.accelerate(-.1);
  }
  if (aPressed == true) {
    ship.turn(-1);
  }
  if (dPressed == true) {
    ship.turn(1);
  }
  if(ePressed == true){
      Bullet bull = new Bullet(ship);
      bull.accelerate(15);
      bullets.add(bull);
      timer = millis();
  }
  if(wPressed == true && aPressed == true){
    ship.accelerate(.1);
    ship.turn(-2);
  }
  if(wPressed == true && dPressed == true){
    ship.accelerate(.1);
    ship.turn(2);
  }
  if(sPressed == true && aPressed == true){
    ship.accelerate(-.1);
    ship.turn(2);    
  }
  if(sPressed == true && dPressed == true){
    ship.accelerate(-.1);
    ship.turn(-2);    
  }
  if(wPressed == true){
    ship.accelerate(.1);
  }
  if(sPressed == true){
    ship.accelerate(-.1);
  }
  if(aPressed == true){
    ship.turn(-1);
  }
  if(dPressed == true){
    ship.turn(1);
  }
  if(fPressed == true){
    fill(211,153,43,.8);
    ellipse(ship.getCenterX(),ship.getCenterY(),100,100);  
  }
  for(int i = 0; i < list.size(); i++){
    Asteroid item = list.get(i);
    double distance = dist(item.getCenterX(),item.getCenterY(),ship.getCenterX(),ship.getCenterY());
     if(fPressed == true){
        if(distance < 100){
          list.set(i,new Asteroid());
          score += 5;
        }
     }
    if(distance < 30){
      if(fPressed == true){
        list.set(i,new Asteroid());
      }
      else{
        list.set(i,new Asteroid());
        health -= 10;
        healthLost += 10;
      }
    }
    item.move();
    item.show();
  }
  for(int i = 0; i < stars.length; i++){
    stars[i].drawStar();
  }
  for(int i = 0; i < bullets.size(); i++){
    Bullet thing = bullets.get(i);
    for(int j = 0; j < list.size(); j++){
      Asteroid roid = list.get(j);
      double distance = dist(thing.getCenterX(),thing.getCenterY(),roid.getCenterX(),roid.getCenterY()); 
      if(distance < 30){
        list.remove(j);
        bullets.remove(i);
        score += 10;
      }
    }
    thing.move();
    thing.show();
  }
  ship.move();
  ship.show();
  }
  if(list.size() < 10){
    for(int i = 0; i < 20; i++){
      list.add(new Asteroid());
    }
  }
}

public void keyPressed(){
  if(key == 'w'){
    wPressed = true;
  }
  if(key == 's'){
    sPressed = true;
  }
  if(key == 'a'){
    aPressed = true;
  }
  if(key == 'd'){
    dPressed = true;
  }
  if(key == 'e'){
     ePressed = true;  
  }
  if(key == 'h'){
    ship.setCord((int)(Math.random()*500),(int)(Math.random()*500));
    ship.turn((int)(Math.random()*500));
    ship.setSpeed(0,0);
  } 
  if(key == 'f'){
    fPressed = true;  
  }
}

public void keyReleased(){
   if(key == 'w'){
    wPressed = false;
  }
  if(key == 's'){
    sPressed = false;
  }
  if(key == 'a'){
    aPressed = false;
  }
  if(key == 'd'){
    dPressed = false;
  }
  if(key == 'e'){
    ePressed = false;
  }
  if(key == 'x' && health <= 0){
    health = 100;  
    healthLost = 0;
    score = 0;
  }
  if(key == 'f'){
    fPressed = false;  
  }
}
