# Raw Source: https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/Customizer

**Status:** Immutable — do not edit after initial save.

---

## Customizer

[Note: Requires version 2019.05] 

The Customizer feature provides a graphic user interface for editing model parameters. With this feature one does not need to edit the code to change the values of the parameters / variables. Programmers can create templates for a given model, and customize these further to adapt to different needs / users. Sets of parameter _values_ can also be saved, which effectively saves a variant of a particular model. 

### Activation of Customizer panel

If the Customizer panel is not displayed, use the menu toggle **Window > Hide customizer** to make it visible. 

### Supported Variables

The customizer displays all variables that meet the following criteria: 

  * The variable is assigned in the main file. Customizer will not display variables from files brought in via _include_ and _use_ (though with _include_ , they can still be referenced in the calling script).
  * The variable has a simple literal value -- string, number, or boolean -- or a list of up to four numeric literals.
  * The variable is not assigned in a "Hidden" section, as defined by a line containing only the comment **/* [Hidden] */** (details below).
  * The assignment statement must appear before the first { syntax element. Some scripts contain an empty module near the top for just this purpose, for instance:

    
    
        module __Customizer_Limit__ () {}  // Hide following assignments from Customizer.
        debug_mode = false;
    

Because it appears after a {, the Customizer does not display the variable **debug_mode**. This is an old-fashioned way of ending the list of customizable parameters -- the comment **/* [Hidden] */** is considered a best-practice way to do this now. 

**Note:** It is possible to enter a module or function containing no { character, which would _not_ stop the Customizer from displaying subsequent variables. 
    
    
        module does_not_stop_customizer () echo("Some text");
        shown_by_customizer = true;        // still displayed by Customizer
    

As mentioned above, only simple literals and arrays of up to four numbers are available as parameters. Examples for literals are: 
    
    
    a = "Text";
    b = 123;
    c = 456.789;
    d = [1,2,3,4];
    

Expressions (even trivial examples) like 
    
    
    e = str("String"," ","concat");
    f = 12 + 0.5;
    

are not supported as parameters. 

### Syntax support for generation of the customization form
    
    
    // variable description
    variable name = defaultValue; // possible values
    

The description comment must be adjusted to the left column of the source file, without spaces. 

Following is the syntax for how to define different types of widgets in the form: 

#### Drop down box

[](/wiki/File:OpenSCAD-2017-11-05-experimental-build-configurator-1.png)experimental-build customizer example 1
    
    
    // combo box for number
    Numbers=2; // [0, 1, 2, 3]
    
    // combo box for string
    Strings="foo"; // [foo, bar, baz]
    
    //labeled combo box for numbers
    Labeled_values=10; // [10:S, 20:M, 30:L]
    
    //labeled combo box for string
    Labeled_value="S"; // [S:Small, M:Medium, L:Large]
    

#### Slider

Only numbers are allowed in this one, specify any of the following:

[](/wiki/File:OpenSCAD-2017-11-05-experimental-build-costumizer-2.png)experimental-build customizer example 2
    
    
    // slider widget for number with max. value
    sliderWithMax =34; // [50]
    
    // slider widget for number in range
    sliderWithRange =34; // [10:100]
    
    //step slider for number
    stepSlider=2; //[0:5:100]
    
    // slider widget for number in range
    sliderCentered =0; // [-10:0.1:10]
    

Note that this 
    
    
    // slider widget for number with max. value
    sliderWithMax =34; // [50]
    

is mainly for compatibility with [Thingiverse](http://www.thingiverse.com)

#### Checkbox

[](/wiki/File:OpenSCAD-2017-11-05-experimental-build-costumizer-3.png)experimental-build customizer example 3

Not supported by Thingiverse.
    
    
    //description
    Variable = true;
    

#### Spinbox

[](/wiki/File:OpenSCAD-2017-11-05-experimental-build-costumizer-4.png)experimental-build customizer example 4
    
    
    // spinbox with step size 1
    Spinbox= 5;
    
    // spinbox with step size 0.5
    Spinbox= 5.5; // .5
    

#### Textbox

[](/wiki/File:OpenSCAD-2017-11-05-experimental-build-costumizer-5.png)experimental-build configurator example 5

**NOTE:** The text box example only works in release version 2021.01, it may not work in future versions!
    
    
    // Text box for string
    String="hello";
    
    // Text box for string with length 8
    String="length"; //8
    

#### Special vector

[](/wiki/File:OpenSCAD-2017-11-05-experimental-build-costumizer-6.png)experimental-build configurator example 6
    
    
    //Spin box box for vector with less than or equal to 4 elements
    Vector2=[12,34];
    Vector3=[12,34,45];
    Vector4=[12,34,45,23];
    

You can also set a range for the vector: 
    
    
    VectorRange3=[12,34,46]; //[1:2:50]
    VectorRange4=[12,34,45,23]; //[1:50]
    

#### Unavailable customizations

Some desirable customization constraints are **not supported** currently. 

  * Multi-line text boxes.
  * Directly editable (non-spinbox) numeric values:

    
    
    SerialNumber = 0; //[::non-negative integer]
    Offset = 10.0;    //[::float]
    

### Creating Tabs

Parameters can be grouped into **tabs**. This feature allows related parameters to be associated into groups. The syntax is very similar the Thingiverse rules for tabs. To create a tab, use a multi-line block comment like this: 
    
    
    /* [Tab Name] */
    

Also possible, but not recommended: 
    
    
    /* [Tab] [Name] */
    

Three tabs names have a special functionality; 

#### [Global]

Parameters in the Global tab are always shown on every tab no matter which tab is selected. No tab is shown for Global parameters; they appear in all the tabs. 

#### [Hidden]

Parameters in the Hidden tab (with first letter uppercase) are never displayed. Not even the tab is shown. This prevents global variables that have not been parameterized for the Thingiverse or OpenSCAD Customizer from showing up in the Customizer interface or widget. Included for compatibility with Thingiverse. 

You can have multiples segments under the Hidden group. See also #hidden_parameters

#### parameters

Parameters that are not under any tab are displayed under a tab named “parameters”. In Thingiverse, these parameters are listed with no tab. 

### Example showcasing most features

[](/wiki/File:OpenSCAD-2017-11-05-experimental-build-costumizer-tabs.png)
    
    
    /* [Drop down box:] */
    // combo box for number
    Numbers=2; // [0, 1, 2, 3]
    
    // combo box for string
    Strings="foo"; // [foo, bar, baz]
    
    //labeled combo box for numbers
    Labeled_values=10; // [10:L, 20:M, 30:XL]
    
    //labeled combo box for string
    Labeled_value="S"; // [S:Small, M:Medium, L:Large]
    
    /*[ Slider ]*/
    // slider widget for number
    slider =34; // [10:100]
    
    //step slider for number
    stepSlider=2; //[0:5:100]
    
    /* [Checkbox] */
    
    //description
    Variable = true;
    
    /*[Spinbox] */
    
    // spinbox with step size 1
    Spinbox = 5; 
    
    /* [Textbox] */
    
    // Text box for string
    String="hello";
    
    /* [Special vector] */
    //Text box for vector with less than or equal to 4 elements
    Vector1=[12]; //[0:2:50]
    Vector2=[12,34]; //[0:2:50]
    Vector3=[12,34,46]; //[0:2:50]
    Vector4=[12,34,46,24]; //[0:2:50]
    
    /* [Hidden] */
    debugMode = true;
    

### Saving Parameters value in JSON file

This feature gives the user the ability to save the values of all parameters. JSON parameter values can be then reused through the command line. 

#### Cmdline
    
    
    openscad -o model-2.stl -p parameters.json -P model-2 model.scad
    
    
    
    openscad -o <output-file> -p <parameteric-file (JSON File) > -P <NameOfSet> <input-file SCAD file >
    

  * -p is used to give input JSON file in which parameters are saved. Not an option, there is no default
  * -P is used to give the name of the set of the parameters written in JSON file.

And JSON file is written in the following format:
    
    
    {
        "parameterSets":
        {
            "FirstSet": {
                "Labeled_values": "13",
                "Numbers": "18",
                "Spinbox": "35",
                "Vector": "[2, 34, 45, 12, 23, 56]",
                "slider": "2",
                "stepSlider": "12",
                "string": "he"
            },
            "SecondSet": {
                "Labeled_values": "10",
                "Numbers": "8",
                "Spinbox": "5",
                "Vector": "[12, 34, 45, 12, 23, 56]",
                "slider": "12",
                "stepSlider": "2",
                "string": "hello"
            }
        },
        "fileFormatVersion": "1"
    }
    
    
    
    {
        "parameterSets":{
                  "set-name ":{
                             "parameter-name " :"value ",
                             "parameter-name " :"value "
                            },
                 "set-name ":{
                             "parameter-name " :"value ",
                             "parameter-name " :"value "
                            },
        },
        "fileFormatVersion": "1"
    }
    

#### Superseding a parameter in a customizer set

Parameter from a customizer set CANNOT be superseded with the option '-D param=newvalue' As this can be useful for defining e.g. a part or a variant, you shall create a specific parameter name to be displayed in the customizer and make a copy to be used in the program. This parameter copy CAN be re-allocated in the command line. As an example, you can set in the public data: 
    
    
    /*[part]*/
    //Selected part
    cpart = 1; // [some part:1, other part:2, special part:3]
    part = cpart;
    ...
    if(part==1) {...}
    else if(part==2) {...}
    else if(part==3) {...}
    

and in the batch command: 
    
    
    openscad -o model-2_part1.stl -D part=1 -p parameters.json -P model-2 model.scad
    openscad -o model-2_part2.stl -D part=2 -p parameters.json -P model-2 model.scad
    openscad -o model-2_part3.stl -D part=3 -p parameters.json -P model-2 model.scad
    

#### GUI

Through GUI you can easily apply and save Parameter in JSON file using Present section in Customizer explained below. 

In customizer, the first line of options is as follows: 

  1. **Automatic Preview:** If checked, the preview of the model is automatically updated when you change any parameter in Customizer, else you must click the preview button or press F5 after you update parameters in the Customizer.
  2. **Show Details:**
     1. **Show Details:** If chosen, the description for the parameter appears below the parameter name.
     2. **Inline Details:** If chosen, the description for the parameter appears next to the parameter name. Long descriptions get clipped. This option is a compromise between vertical space usage and retaining part of the description.
     3. **Hide Details:** Details are suppressed although you still can view the description by hovering the cursor over the input widget.
  3. **Reset** button: When clicked, it resets the values of all input widgets for the parameter to the defaults provided in SCAD file.

Next comes Preset section: It consist of four buttons: 

combo Box
    It is used to select the set of parameters to be used
\+ button
    add new set of the parameters
– button
    It is used to delete the set selected in combo Box.
save preset button
    save/overwrite the current preset

and finally below Preset Section is the Place where you can play with the parameters. 

You can also refer to two examples that are Part of OpenSCAD to learn more: 

  1. Parametric/sign.scad
  2. Parametric/candlStand.scad

#### manually create datasets

You can manually create a dataset by modifying the JSON file according above format and defining your own variables. When a dataset is loaded, **only** the parameters defined in the dataset are modified, other parameters are **not** set to defaults. This allow one to create partial datasets consisting of modifiers, not complete dataset. 

#### hidden parameters

Variables belonging to the hidden group are stored in the JSON file, but are **not** retrieved from the JSON file. 

Meaning: If a variable is moved from the hidden group to an other group, it also becomes applicable. This allows a designer to use the hidden group for reserved variables, that become customizable (and assigned with a different default) in a future version, without breaking existing preset. 

A hidden variable can also be used as a "last saved with" indicator, that can be read by manually viewing the JSON file. 

The idea is, that the customizer only modifies variables that the user can see and control from the customizer UI. 

### Tips and Tricks

#### Set Range and Stepping

The customizer tries to guess an appropriate range and stepping, but may give inconsistent results depending on your design intent. For example, the customizer also treats numbers like 0.0, 1.0, 2.0 etc. as integers. The customizer also does not know whether negative numbers make sense. It is therefore recommended to supply range and step as comments. Keep in mind, that if in doubt, the user can always modify the SCAD file. 

Do not hesitate to limit the range. For instance, in the design of a smart phone holder, limit the size to reasonable smart phone sizes. If someone wants to use your smart phone holder as a tablet holder, he always can directly edit the SCAD file itself. This act also makes the user aware, that the design was not meant as a tablet holder and that he or she might need for example to modify the support structure 

#### Scroll Wheel

The buttons on the spinboxes are small, but you can use the scroll wheel on your mouse to change the value comfortably. First, click on the spin box to focus the spin box. 

### Examples

#### color =
    
    
    cubeColor = [1,0.5,0]; //[0:0.1:1]
    sphereColor = "blue"; // [red, green, blue]
    
    echo(cubeColor);
    
    color(cubeColor)
    cube();
    
    color(sphereColor)
    sphere();
    

### Notes

I saved the Thingiverse Customizer documentation, originally [here](https://customizer.makerbot.com/docs), to the Internet Archive [here](https://web.archive.org/web/20211027060014/https://customizer.makerbot.com/docs), just in case.