class Bullet extends Floater{
  Bullet(Spaceship ship){
    myCenterX = ship.getCenterX();    
    myCenterY = ship.getCenterY();    
    myColor = color(255,255,255);
    myXspeed = ship.getXSpeed();
    myYspeed = ship.getYSpeed();
    myPointDirection = ship.getPointDirection();
  }
  public void move ()   //move the floater in the current direction of travel
  {      
    //change the x and y coordinates by myXspeed and myYspeed
    myCenterX += myXspeed;    
    myCenterY += myYspeed;        
  }
  public void show(){
    if(myCenterY < 400){
      fill(myColor);
      ellipse((float)(myCenterX),(float)(myCenterY),7,7);    
    }
  }
  public float getCenterX(){
    return (float)myCenterX;  
  }
  public float getCenterY(){
    return (float)myCenterY;    
  }
}
