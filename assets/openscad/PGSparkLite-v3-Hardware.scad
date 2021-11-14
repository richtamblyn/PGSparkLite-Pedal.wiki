//PGSparkLite Hardware Version 3.0 (With ADC and expression pedal socket)

//Originally created by Steve Cooper
//www.gadgetshed.co.uk
//Email: gadgetshed@gmail.com
//Modified by Rich Tamblyn


//BOX parameters
    ang=3;                 // angle of slope
    bl=190;                 // box length
    bh=40;                  // box height at rear - needs to be large enough to accomodate switches at front edge
    bw=190;                  // box width

    //Tweaks to border and facedepth
        facedepth=3;            // face depth
        border=2;               //offset of border - top and bottomn lip for base is border-border_outer
        border_outer=2;         //outer case border

//Board mount pararmeters
    bm_required=1;          //set to 0 if not required
    
    /* Map details
        0.  mount x offset in case
        1.  mount y offset in case
        2.  distance between board mount holes x direction
        3.  distance between board mount holes y direction
        4.  mount point height from face
        5.  mount point outer size
        6.  mount point inner size
        
        Pi Zero values hole are 58 x 23
    */
    
    bm_map=[
                [66.5,112.5,58,23,6,3.2,1.2],
                [172,38,0,24,6,3.2,1.2]
    ];
    
//screen cutout parameters for a standalone screen module
    scr_required=1;             //set to 0 if not required
    /* Map details
        0.  offset to locate on screen on x axis
        1.  offset to locate on screen on y axis
        2.  display area width
        3.  display area height
        4.  width of glass panel
        5.  height of glass panel
        6.  space between top of screen and top of glass
        7.  width of area that has pin headers
        8.  height of screen pcb
        9.  space between top of screen and top of pcb
        10. depth of cut before recess cut
        11. height of cutting piece
        
        Param 2->11 for ssd1306 = 22,11,26,17.5,1.5,14,28,6,1.5,8
    */
    
    scr_map=[
        [(bl/3.35)+(bl/5),(bw/1.35)-(bw/3),97.3,40,26,17.5,1.5,14,28,6,1.5,8]
    ];

// logo text
    logo_required=1;
    logo_font = "Arial:style=Bold";
    logo_textdepth = 2.0;        //must be less than facedepth
    logo_fontsize = 11;           //fontsize for text
    /* Map details
        0.  offset to locate logo on x axis
        1.  offset to locate logo on y axis
        2.  Logo text
    */
    
    logo_map=[(bl/14)*7,(bw/6.1)*4,"PGSparkLite"];        
    
//Button parameters
    buttons_required=1;     //setup 0 if not required
    font = "Arial:style=Bold";
    textdepth = 2.0;        //must be less than facedepth
    fontsize = 6;           //fontsize for text
    ledsize = 8.5;          //diameter of led hole
    buttonsize = 12.4;      //diameter of hole for footswitch
    
    /*  The button map controls where button go each button has 8 parameters
        You can add or remove extra buttons as required 
        just remember to put a comma at the end of each previous new line
        
        Positions are from top left corner with x going across the box and Y going down
            0.  X position on face - best to do as ratio of box length (bl)
            1.  Y position on face - best to do as ratio of box width (bw)
            2.  Text below - Leave blank for no text
            3.  Text X offset from button
            4.  Text Y offset from button
            5.  LED indicator - set to 1 if led hole required or 0 if no led
            6.  LED X offset from button
            7.  LED Y offset from button
            8.  Text above - Leave blank for no text
    */
    
    buttonmap = [
                    [(bl/26)*3.2,(bw/4.7)*4,"DRIVE",0,15,1,1,-15,""],
                    [(bl/26)*13,(bw/4.7)*4,"DELAY",0,15,1,0,-15,""],                    
                    [(bl/26)*22.6,(bw/4.7)*4,"MOD/EQ",0,15,1,0,-15,""],
                    [(bl/26)*3.2,(bw/30.7)*4,"UP",0,15,0,1,-15,"tap"],
                    [(bl/26)*13,(bw/30.7)*4,"DOWN",0,15,0,0,-15,"tap on"],
                    [(bl/26)*22.6,(bw/30.7)*4,"SELECT",0,15,0,0,-15,"tap off"],
                    [(bl/26)*3.2,(bw/8.5)*4,"PRESET",0,15,0,0,-15,""],
                    [(bl/26)*22.6,(bw/8.5)*4,"REVERB",0,15,1,0,-15,""]
                ];

//rear holes
    holes_required=1;     //setup 0 if not required
    /*Maps where to put holes in back panel
            0.  X position on face - best to do as ratio of box length (bl)
            1.  Y position on face - best to do as ratio of box width (bh)
            2.  Type 0 - rectangle, 1 - circle
            3.  length dimension or diameter for round
            4.  height dimension (not used for round)
    */  
          
    holemap=[                                
                [(bl/24)*6,(bh/2.6),1,9,8], //Power socket                
                [(bl/17)*6,(bh/2.5),1,8,7], // Power switch
                [(bl/8.5)*6,(bh/2.6),1,10,10] // Expression Pedal
            ];

//General parameters
    $fn=120;                        //circle accurancy
    tolerance =0.4;                 // tolerance for making base plate smaller than cutout
    offset=facedepth/sin(90-ang);   // used to set depth of cover - DO NOT CHANGE
        
/*********************************************************************************
***************************** START of processing ********************************
*********************************************************************************/

main();  //Make main unit
plate(); //Make base plate


/*********************************************************************************
***************************** END of processing **********************************
*********************************************************************************/

//********************************** MODULES ***************************************

//Create the main box
module main(){
    union(){
        difference(){
            mainbox();
            if (scr_required==1) screen();            
            if (buttons_required==1) button();
            if (logo_required==1) logo();
        }
        if (bm_required==1) pillars();        
        
    }
}

//Create base plate
module plate(){
    translate([0,border_outer -bw-10,0])
    difference(){
            translate([border_outer,border_outer,-.01])linear_extrude(height=3.01) square([bl-border_outer*2-tolerance*2,bw-border_outer*2-tolerance*2]);
            translate([(border_outer+5)-tolerance,(border_outer+5)-tolerance,-0.1])cylinder(r=1.5,h=12);
            translate([(border_outer+5)-tolerance,bw-(border_outer+5)-tolerance,-0.1])cylinder(r=1.5,h=12);
            translate([bl-(border_outer+5)-tolerance,(border_outer+5)-tolerance,-0.1])cylinder(r=1.5,h=12);
            translate([bl-(border_outer+5)-tolerance,bw-(border_outer+5)-tolerance,-0.1])cylinder(r=1.3,h=12);
            translate([(border_outer+5)-tolerance,(border_outer+5)-tolerance,1.01])cylinder(r=3,h=2);
            translate([(border_outer+5)-tolerance,bw-(border_outer+5)-tolerance,1.01])cylinder(r=3,h=2);
            translate([bl-(border_outer+5)-tolerance,(border_outer+5)-tolerance,1.01])cylinder(r=3,h=2);
            translate([bl-(border_outer+5)-tolerance,bw-(border_outer+5)-tolerance,1.01])cylinder(r=3,h=2);     
    }
}

//Create screen cutout
module screen(){
    
    for (a = [0:len(scr_map)-1])
    {  
        translate([scr_map[a][0],scr_map[a][1],0])
        union(){
            //create a cut for the screen1 module
            translate([0,0,-0.01])
                linear_extrude(height=scr_map[a][11]+0.01) 
                    square([scr_map[a][2],scr_map[a][3]],center=true);
            // Bottom left mounting hole
            translate([-46.9,27.4,-0.01])
                cylinder(r=4/2,h=facedepth*2);
            // Bottom right mounting hole
            translate([46.9,27.4,-0.01])
                cylinder(r=4/2,h=facedepth*2);
            // Top left mounting hole
            translate([-46.9,-28,-0.01])
                cylinder(r=4/2,h=facedepth*2);
            // Top right mounting hole
            translate([46.9,-28,-0.01])
                cylinder(r=4/2,h=facedepth*2);
            
        }
    }
}

//Create pcb mounts
module pillars(){
    //board mount pillars drop in by 0..1 to ensure render into face
    for (a = [0:len(bm_map)-1])
    {
        translate([bm_map[a][0],bm_map[a][1],offset-0.1])pillar(bm_map[a][4],bm_map[a][5],bm_map[a][6]);
        translate([bm_map[a][0],bm_map[a][1]+bm_map[a][3],offset-0.1])pillar(bm_map[a][4],bm_map[a][5],bm_map[a][6]);
        translate([bm_map[a][0]+bm_map[a][2],bm_map[a][1],offset-0.1])pillar(bm_map[a][4],bm_map[a][5],bm_map[a][6]);
        translate([bm_map[a][0]+bm_map[a][2],bm_map[a][1]+bm_map[a][3],offset-0.1])pillar(bm_map[a][4],bm_map[a][5],bm_map[a][6]);
    }
}

//Create an idividual mount point
module pillar(ph,pr,pi){
    difference(){
        cylinder(r=pr,h=ph);
        cylinder(r=pi,h=ph+0.1);
    }
}

//Create main box
module mainbox()
{
    difference()
    {
        rotate([180-ang,0,0])
        translate([0,-bw,-bh])
        union(){ 
            difference()
            {
                box(bh,bw,bl,ang);
                //inner cut part
                translate([border_outer+10,border,-.01])inner_cutout(bh-offset,bw-border*2,bl-border_outer*2-20,ang);
                //base
                translate([(border_outer),(border_outer),-.01])linear_extrude(height=3.01) square([bl-(border_outer)*2,bw-(border_outer)*2]);
                //screwholes
                translate([(border_outer+5),(border_outer+5),-0.01])cylinder(r=1.5,h=25);
                translate([(border_outer+5),bw-(border_outer+5),-0.01])cylinder(r=1.5,h=25);
                translate([bl-(border_outer+5),(border_outer+5),-0.01])cylinder(r=1.5,h=25);
                translate([bl-(border_outer+5),bw-(border_outer+5),-0.01])cylinder(r=1.5,h=25);                
                //holes
                if (holes_required==1) holes();
            }            
        }
    }
}

//Create outer shell
module box(ph,pw,pl,pa){
    translate([0,pw,ph])
    rotate([180,0,0])
    intersection()
    {
        rotate([pa,0,0])linear_extrude(height=ph) square([pl,pw*2]);
        linear_extrude(height=ph) square([pl,pw]);
    }
}

//Create initial cutout of outer shell
module inner_cutout(ph,pw,pl,pa){
    translate([0,pw+border,ph])
    rotate([180,0,0])
    intersection()
    {
        rotate([pa,0,0])linear_extrude(height=ph) square([pl,pw*2]);
        difference(){
            translate([0,border,0])linear_extrude(height=ph) square([pl,pw]);            
        }
    }
}

module button()
{
        for (a = [0:len(buttonmap)-1])
        {
            //Button hole
            translate([buttonmap[a][0],buttonmap[a][1],-0.01])cylinder(r=buttonsize/2,h=facedepth*2);
            //led hole
            if(buttonmap[a][5]==1)
                translate([buttonmap[a][0]+buttonmap[a][6],buttonmap[a][1]+buttonmap[a][7],-0.01])cylinder(r=ledsize/2,h=facedepth*2);
            //text below button
            if(buttonmap[a][2]!="")
                translate([buttonmap[a][0]+buttonmap[a][3],buttonmap[a][1]+buttonmap[a][4],textdepth])
                rotate([0,180,180])
                linear_extrude(height = textdepth+0.01) 
                text(text = str(buttonmap[a][2]), font = font, size = fontsize, halign="center", valign="center");
            //text above button
            if(buttonmap[a][8]!="")
                translate([buttonmap[a][0]+buttonmap[a][3],buttonmap[a][1]+buttonmap[a][4]-30,textdepth])
                rotate([0,180,180])
                linear_extrude(height = textdepth+0.01) 
                text(text = str(buttonmap[a][8]), font = font, size = fontsize, halign="center", valign="center");
        }
}

module logo()
{
    translate([logo_map[0],logo_map[1],logo_textdepth])
    rotate([0,180,180])
    linear_extrude(height = textdepth+0.01) 
    text(text = str(logo_map[2]), font = logo_font, size = logo_fontsize, halign="center", valign="center");
}

module holes()
{
        for (a = [0:len(holemap)-1])
        {
            if (holemap[a][2]==0)
            {
                //Square
                translate([holemap[a][0],bw-border-0.01,holemap[a][1]])linear_extrude(height=holemap[a][4]) square([holemap[a][3],border+0.02]);
            }
            else if (holemap[a][2]==1)
            {
                //circle
                translate([holemap[a][0],bw+0.01,holemap[a][1]+holemap[a][3]/2])rotate([90,0,0])linear_extrude(height=border+0.02) circle(r=holemap[a][3]/2);        
            }
        }
}
