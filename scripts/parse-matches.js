// Parse NHSCA match data and validate for double elimination
// Championship side only - max 1 loss per wrestler

const freshmanMatches = `106Maddox Crooke Candler, NC (NC) MD Caleb Flores Pulaski, VA (VA), 12-0
106Xavier Bernthal New Bern, NC (NC) DEC James Sanders Lehigh Acres, FL (FL), 9-4
106Ayden Delgado LEVITTOWN, NY (NY) TF Jacob Ybarra Aberdeen, NC (NC), 21-5 2:28
106Carson Raper China Grove, NC (NC) DEC Carl cody Weidner Cottage Hills, IL (IL), 7-0
106Logan Raske Cleveland, TN (TN) F Kellen Gue Concord NC, NC (NC), 0:38
106Maddox Crooke Candler, NC (NC) F Jonathan Fuller Athens, GA (GA), 1:29
106Lucas Cianci Westbury, NY (NY) DEC Ayden James Julian, NC (NC), 11-8
106Braylon Butts Cameron, NC (NC) TF Brody Merritt Lebanon, CT (CT), 15-0 2:00
106Ryan Farissier Lincoln, DE (DE) TF Ethan Gibson Gastonia, NC (NC), 17-0 2:24
106Jai Diaz Opa Locka, FL (FL) TF Beau Parker Kitty Hawk, NC (NC), 15-0 3:30
106Kristopher Kerr jr. Fort Bragg, NC (NC) MD Myles Degraffenried Beaufort, SC (SC), 9-1
106Allen Dunn highpoint, NC (NC) DEC Rhyden Hicks Henderson, NV (NV), 9-6
106Xavier Bernthal New Bern, NC (NC) F Duncan Lourie Columbia, SC (SC), 1:19
106Carson Raper China Grove, NC (NC) TF David Krantz Pittston, PA (PA), 18-3 2:42
106Logan Montero Miami, FL (FL) MD Maddox Crooke Candler, NC (NC), 13-4
106Braylon Butts Cameron, NC (NC) DEC Jace Bardell Slidell, LA (LA), 6-3
106Evan Gomez Walden, NY (NY) TF Kristopher Kerr jr. Fort Bragg, NC (NC), 21-5 5:43
106Allen Dunn highpoint, NC (NC) MD Chase Weight Salem, UT (UT), 18-7
106Xavier Bernthal New Bern, NC (NC) F Blake Wilson Toledo, OH (OH), 3:51
113Steven Hiczewski Yuma, AZ (AZ) DEC Brandon Lefler China Grove, NC (NC), 8-3
113Markeith Tennessee Garner, NC (NC) DEC Victor Leguillow Middletown, NY (NY), 21-18 SV
113Cade Riddle Clyde, NC (NC) F Maximo Greene barrios West Roxbury, MA (MA), 4:01
113Daniel Mcdermott Whispering Pines, NC (NC) TF Zach Boudreau Baldwinsville, NY (NY), 17-1 2:36
113Jacob Rorie Gibsonville, NC (NC) MD Dillon Robinson PAUL, ID (ID), 9-0
113Jameson Rogers Corning, CA (CA) TF Markeith Tennessee Garner, NC (NC), 16-0 3:11
113Evan Lonergan Clarksville, TN (TN) M FOR Cade Riddle Clyde, NC (NC), 0-0 1:23
113Daniel Mcdermott Whispering Pines, NC (NC) TF Nicky D'orta King George, VA (VA), 15-0 2:27
113Jake Zesiger West Bountiful, UT (UT) TF Jacob Rorie Gibsonville, NC (NC), 18-3 3:39
113Boone Maughon Cleveland, TN (TN) DEC Daniel Mcdermott Whispering Pines, NC (NC), 3-0
120Aaron Pone Gibsonville, NC (NC) F Logan Adamson Bailey, CO (CO), 1:24
120Urijah Duran Pueblo West, CO (CO) DEC Nathanael Singleton Durham, NC (NC), 14-9
120Kane Drake PALM CITY, FL (FL) TF Luca Garland Greenville, NC (NC), 19-1 2:00
120Dominic Rodriguez Cutler bay, FL (FL) F Gavin Hickey Raleigh, NC (NC), 3:24
120Elijah Rozier Saint marys, GA (GA) F Jayden Perez Salisbury, NC (NC), 5:41
120Dalton Mcdaniel Kansas City, MO (MO) TF Dawson English Greenville, NC (NC), 16-0 4:08
120Aaron Pone Gibsonville, NC (NC) TF Adam Dolha Decatur, GA (GA), 19-4 4:52
120Alessandro Vitello Richmond Hill, GA (GA) F Axel Nunez hamlet, NC (NC), 1:09
120Joseph Formosa NORTH CALDWELL, NJ (NJ) F Randall Shaver Carthage, NC (NC), 3:38
120Logan Barry Coventry, RI (RI) DEC Josue Hipolito Red Springs, NC (NC), 7-0
120Silas Hesske Monroe, NC (NC) DEC Carlos Diaz INDIANAPOLIS, IN (IN), 22-17
120Adam Walker Holly Springs, NC (NC) MD Shepherd Baumer Lafayette, LA (LA), 12-4
120Bradley Bauman Streetsboro, OH (OH) TF Hunter Vogan Moyock, NC (NC), 19-4 1:38
120Bryson Chappell Gaffney, SC (SC) F Aaron Pone Gibsonville, NC (NC), 3:04
126Luis Alvarado Silver, NM (NM) F Sawyer Propst Granite Falls, NC (NC), 3:25
126Cooper Anderson Melrose, MA (MA) DEC Rommel Cortezano Tyner, NC (NC), 11-8
126Jack Hudson Lewes, DE (DE) DEC Colt Whitworth Lewisville, NC (NC), 16-10
132Will Farnham Raleigh, NC (NC) F Brendan Swift Philadelphia, PA (PA), 2:00
132Eli Phrakonkham bagley, MN (MN) DEC Caiden Root Asheboro, NC (NC), 6-4
132Matthew Peterson Islip, NY (NY) F Gael Guerrero perez Louisburg, NC (NC), 3:24
132Logan Price Oviedo, FL (FL) MD Martin Siu Gibsonville, NC (NC), 13-1
132Kori Hyatt Mooresville, NC (NC) DEC Juda Rowell Clover, SC (SC), 15-8
132Jack Gilson Charlotte, NC (NC) F Matthew Williams Bristol, RI (RI), 2:50
132Will Farnham Raleigh, NC (NC) DEC Harrison Gulotta McLean, VA (VA), 8-2
132John Mozzani iv Chadds ford, PA (PA) TF Kade Pudwill Trent Woods, NC (NC), 16-0 5:47
132Joseph Isoldi Glen Rock, NJ (NJ) F Cameron Almony MOYOCK, NC (NC), 1:39
132Marco Demayo TAMPA, FL (FL) F Ariontae Hayes Greensboro, NC (NC), 2:31
132Cayden Neisen Little Falls, MN (MN) TF Kori Hyatt Mooresville, NC (NC), 19-3 1:16
145Timothy Cox Union Mills, NC (NC) F Blake Mayer Warwick, RI (RI), 5:45
145Ryan Allman Concord, NC (NC) F Tucker Sanford Pittsfield, PA (PA), 1:52
145Tyrus Davis Southport, NC (NC) DEC Landon Rowan TRUSSVILLE, AL (AL), 10-7 SV
145Isacc Overton Weaver, AL (AL) DEC Timothy Cox Union Mills, NC (NC), 15-9
145Ahmet Zaggout Clemmons, NC (NC) TF Waylon Hertel Carey, OH (OH), 20-4 5:46
145Andres Real Greenville NC, NC (NC) TF Tobias Stockwell Hope, RI (RI), 18-3 4:00
152Denton Martin Vernal, UT (UT) F Tanner Perry New Bern, NC (NC), 2:00
152William Harding Troy, ME (ME) TF Joel Efird Maiden, NC (NC), 20-3 4:30
152Lucas Drake Dalton, PA (PA) TF Weston Sprouse Shelby, NC (NC), 21-6 1:53
152Oliver Alexander Midland, NC (NC) F Gage Carter Chesapeake, VA (VA), 5:36
152Nolan Kelly CASTILE, NY (NY) TF Kolton Deaton Shelby, NC (NC), 20-2 3:28
152Isaac Young Canton, NC (NC) F Levi Sarbanis Phippsburg, ME (ME), 0:39
152Christian Snyder Scottsdale, AZ (AZ) TF Oliver Alexander Midland, NC (NC), 16-1 4:45
152Isaac Young Canton, NC (NC) F Jaxson Grover Foster, RI (RI), 1:02
160Jaylee Gore Clarksville, TN (TN) MD Cade Wince Shelby, NC (NC), 11-0
160Donovan Symalla Arvada, CO (CO) TF Karson Adams Sherrills Ford, NC (NC), 18-1 3:03
170Collin Crater Hamptonville, NC (NC) DEC Levi Hurlbert Holland, OH (OH), 3-0
170Elijah Gulley De Soto, KS (KS) TF Tristain Saykosy Smithfield, NC (NC), 18-0 2:46
170Jatorien Hill Troy, NC (NC) F Bryan De morais Woodstock, GA (GA), 1:21
170Tanner Tutku Massapequa, NY (NY) F Collin Crater Hamptonville, NC (NC), 3:15
170Braylen Yates Rockwell, NC (NC) DEC Grady Kelts San Antonio, TX (TX), 6-1
170Max Solis Jessup, MD (MD) F Jatorien Hill Troy, NC (NC), 3:39
182Trace Dumont Foster, RI (RI) F Anees Khan High Point, NC (NC), 1:30
182Brock Conaway Roach, MO (MO) TF Liam Smith Jacksonville, NC (NC), 15-0 2:40
195Landon Gallagher Charlotte, NC (NC) TF Landon Williams Stafford, VA (VA), 15-0 3:16
195Will Been Eureka, MO (MO) MD Tyler Spence Kill Devil Hills, NC (NC), 16-8
195Landon Gallagher Charlotte, NC (NC) F John-john Akers Charmco, WV (WV), 0:56
220Damian Taylor Gaffney, SC (SC) F Sawyer Whitmire Rutherfordton, NC (NC), 0:21
285Imarion Brown Elon, NC (NC) F Andrew Ruppe Gaffney, SC (SC), 1:30`;

const sophomoreMatches = `106Lennon Ogden Bailey, NC (NC) F Spencer Livergood North Tonawanda, NY (NY), 0:05
106Paul Testa Franklin Square, NY (NY) F Ryan Teribury Hampstead, NC (NC), 3:38
106Emilio Diaz Kannapolis, NC (NC) TF Nathan Masaitis Smithtown, NY (NY), 15-0 4:12
106Charlie Fogle Stayesville, NC (NC) DEC Thomas Matias Shoreham, NY (NY), 4-3
106Andres rambo Lopez Las Vegas, NM (NM) F Lennon Ogden Bailey, NC (NC), 1:12
106Maximillian Shvartsman Burlington, MA (MA) F Jeven Palmeri Archdale, NC (NC), 4:31
106Teegan Owens Atkinson, NH (NH) DEC Jonathan Helbert Morehead City, NC (NC), 4-0
106Leland Frost Marana, AZ (AZ) MD Emilio Diaz Kannapolis, NC (NC), 15-4
106Charlie Fogle Stayesville, NC (NC) TF Jensen Sosbe Indianapolis, IN (IN), 15-0 5:42
106Zy'ion Martin Maize, KS (KS) F Charlie Fogle Stayesville, NC (NC), 1:55
113Cole Borzio Quakertown, PA (PA) F Johnathan Belcher Graham, NC (NC), 2:47
113Rj Phelan bradenton, FL (VA) TF Camden Early Gastonia, NC (NC), 18-3 1:44
113Matthew Akins Jackson Springs, NC (NC) TF Owen Vigue Winslow, ME (ME), 22-6 4:42
113Jason Brodack Merrick, NY (NY) TF Jovanni Lamparelli Richlands, NC (NC), 21-6 4:00
113Dominik Lanni Bolivia, NC (NC) DEC Yancey Mcdonald New Smyrna Beach, FL (FL), 6-0
113Jackson Landry New Orleans, LA (LA) F Ammar Barto Raeford, NC (NC), 3:42
113Luke Richards Raleigh, NC (NC) TF Jayson Encarnacao Reading, MA (MA), 15-0 5:11
113Matthew Akins Jackson Springs, NC (NC) TF Bryce Butler Bluffton, SC (SC), 18-3 5:20
113Luke Richards Raleigh, NC (NC) TF Ryder Thomas Salem, UT (UT), 15-0 2:31
113Ethan Andreula Lido Beach, NY (NY) TF Dominik Lanni Bolivia, NC (NC), 15-0 1:50
113Anthony Curlo Chester, NJ (NJ) F Matthew Akins Jackson Springs, NC (NC), 3:05
113Jake Strickland Simpsonville, SC (SC) DEC Luke Richards Raleigh, NC (NC), 5-2
120Stephen Cross TRINITY, NC (NC) TF Michael Buccino Lexington, SC (SC), 17-1 3:56
120Adam Uribe Frisco, TX (TX) DEC Sheppard Homan Asheville, NC (NC), 6-0
120Justin Campos JACKSONVILLE, NC (NC) F Christian Cherizier Roselle, NJ (NJ), 1:56
120Lucas Stirling Gillette, WY (WY) F Dennis Mitchell Raleigh, NC (NC), 0:23
120Dylan Nunez Hamlet, NC (NC) F Nicholas Sorce DUNDEE, NY (NY), 3:50
120Zander Wilson Knoxville, PA (PA) F Justin Gonzales Franklin, NC (NC), 2:23
120Qwyntan Dyer Cleveland, TN (TN) F Jeremiah Payne Randleman, NC 27317, NC (NC), 1:33
120Cole Willis Syracuse, NY (NY) F Charlie Pierce Southport, NC (NC), 1:11
120Paxton Kearns Asheboro, NC (NC) F Connor Burns Choose Not to Disclose, PA (PA), 4:11
120Adrian Feliciano Davidson, NC (NC) F Anuj Kulal Indianapolis, IN (IN), 1:17
120Jacob Alfonso Ridgeland, SC (SC) DEC Tripp Petit Mooresville, NC (NC), 9-5
120Aiden Jalajel Coweta, OK (OK) F Stephen Cross TRINITY, NC (NC), 1:16
120Jake Schiavone South Abington Township, PA (PA) MD Justin Campos JACKSONVILLE, NC (NC), 18-5
120Dylan Nunez Hamlet, NC (NC) DEC Daniel Uranga Newnan, GA (GA), 12-5
120Sam Baker Litchfield, NH (NH) MD Paxton Kearns Asheboro, NC (NC), 9-0
120Adrian Feliciano Davidson, NC (NC) F Alex Salyer Big Stone Gap, VA (VA), 1:50
120Lucas Stirling Gillette, WY (WY) TF Dylan Nunez Hamlet, NC (NC), 15-0 2:21
120Charlie Mutschler Pasadena, MD (MD) DEC Adrian Feliciano Davidson, NC (NC), 10-9
126Matthew Batista Worcester, MA (MA) DEC Andrew White Julian, NC (NC), 9-7
126Danny Paredes Eagle Mountain, UT (UT) DEC Dino Lambos Waxhaw, NC (NC), 10-8
126Noah Caisse Uncasville, CT (CT) F Brayden Waniorek Wilson, NC (NC), 3:11
126Graydon Martin Moneta, VA (VA) F Caleb Edwards Monroe, NC (NC), 2:23
126Arcadius Cruz Orting, WA (WA) F Greyson Bailey Charlotte, NC (NC), 0:29
126Jameson Priebe Chatfield, MN (MN) TF Ian Speight Roxboro, NC (NC), 19-4 3:32
126Henry Jones Glen Allen, VA (VA) MD Rory Moore Harrisburg, NC (NC), 15-2
126Eli Smith Spotsylvania, VA (VA) DEC Max Hunter Oak Island, NC (NC), 7-4
126Enzo Fabrizio Fort Collins, CO (CO) TF Kamden Mcintosh Spindale, NC (NC), 16-0 3:56
126Cj Caines HANOVER TWP, PA (PA) TF Justin Woolard Washington, NC (NC), 18-2 2:23
126Justice Collins Mount Airy, NC (NC) DEC Hayden Trimm Cartersville, GA (GA), 10-7 SV
126Gamble Gossett Flushing, OH (OH) F Lucas Restrepo Salisbury, NC (NC), 3:40
126Ryan Horner Southampton, NJ (NJ) TF Justice Collins Mount Airy, NC (NC), 18-2 4:55
132Grady Carroll West Simsbury, CT (CT) F Raymond Lecker Flat Rock, NC (NC), 1:32
132Ryder Freeman Thomasville, NC (NC) F John Adams Savannah, GA (GA), 3:03
132Alexei Hidalgo Durham, NC (NC) DEC Evan Merrell Johnson City, NY (NY), 14-8
132Mitchell Rowland West End, NC (NC) F Ethan Ruiz Lexington, SC (SC), 1:14
132Cole Belden Castleton, VT (VT) DEC Peter Htoo New bern, NC (NC), 1-0
132Emiliano Hineman-amador Murfreesboro, TN (TN) DEC Waylon Pinnix Greensboro, NC (NC), 11-8 SV
132Antonio Guebara Wichita, KS, KS (KS) F Huntley Adcock Randleman, NC (NC), 3:06
132Bryson Galofaro Leesburg, VA (VA) TF Antonio Pacheco Greensboro, NC (NC), 20-4 2:47
132Estevan Delgadillo Elizabethtown, KY (KY) MD Aden Bui Cornelius, NC (NC), 17-8
132Andrew Gonzalez-carela Rockaway, NJ (NJ) F Ryder Freeman Thomasville, NC (NC), 3:17
132Logan Hilderman Mexico, MO (MO) F Alexei Hidalgo Durham, NC (NC), 0:40
132Colston Skeen Ripley, WV (WV) MD Mitchell Rowland West End, NC (NC), 17-8
138Joseph Shook Carthage, NC (NC) F Gavin Murphy Apollo, PA (PA), 5:59
138Timmy Boda Indian Harbour Beach, FL (FL) TF Mason Powers Cherryville, NC (NC), 15-0 2:19
138Hunter Gordon Rockwall, TX (TX) DEC Jake Amiott Hampstead, NC (NC), 11-4
138Cayden Laws Rutherfordton, NC (NC) MD Keith Hodge New orleans, LA (LA), 11-3
138Joseph Shook Carthage, NC (NC) F Andrew Druschel Delta, OH (OH), 3:06
138Jonathan Graham Jefferson City, TN (TN) FOR Carter Hoots Mocksville, NC (NC), 0-0
138Christian Reyes Holmdel, NJ (NJ) F Jeremiah Odufuwa Kernersville, NC (NC), 3:05
138Bruce Li Cooper City, FL (FL) TF Drew Lawrence whispering pines, NC (NC), 18-1 1:48
138Bryan Garcia miami, FL (FL) TF Tedson May Gibsonville, NC (NC), 15-0 1:16
138Connor Reece Oak Ridge, NC (NC) TF Maksim Marrero Verona, NJ (NJ), 19-1 3:19
138Cayden Laws Rutherfordton, NC (NC) TF Ej Lingenfield Jefferson, PA (PA), 18-2 3:08
138Riker Ohearon Price, UT (UT) F Joseph Shook Carthage, NC (NC), 0:33
138Connor Reece Oak Ridge, NC (NC) F Ryder Borich Sunbury, PA (PA), 1:47
138Elijah Schafer Warner Robins, GA (GA) MD Cayden Laws Rutherfordton, NC (NC), 12-3
145Gavin Keefer SUNBURY, PA (PA) DEC Andrew Alexander Midland, NC (NC), 10-4
145Miles White Matthews, NC (NC) F Marco Stefani Buckeye lake, OH (OH), 1:27
145Tristan Collier LEBANON, TN (TN) TF James Stephens Cleveland, NC (NC), 16-0 5:05
145Carson Nance Lawrenceburg, KY (KY) F Joshua Kellis Biscoe, NC (NC), 3:16
145Jackson Polifka Greencastle, PA (PA) TF Noah Jackson Winston Salem, NC (NC), 19-3 6:00
145Aaron Ellison Lumberton, NC (NC) TF Aj West Savannah, GA (GA), 17-1 2:14
145Ammon Scott Belmont, NC (NC) F Dominic Stamp Tyngsborough, MA (MA), 1:08
145Hayden Hutt Waukee, IA (IA) FOR Hayden Smith Jacksonville, NC (NC), 0-0
145Hunter Bales Jefferson City, TN (TN) DEC Cole Shuster Chapel Hill, NC (NC), 6-5
145Edison Garbarino Pawling, NY (NY) MD Jamal Hall Salisbury, NC (NC), 18-9
145Eugene Miller iv Chesapeake, MA (MA) F Miles White Matthews, NC (NC), 3:44
145Aaron Ellison Lumberton, NC (NC) F Tyler Hudson Brookhaven, PA (PA), 1:12
145Jaylin Bellamy PADUCAH, KY (KY) F Ammon Scott Belmont, NC (NC), 5:23
145Aaron Ellison Lumberton, NC (NC) F Vincent Konecki Yorkville, IL (IL), 1:06
152Jake Hughes East Liverpool, OH (OH) MD Vincent Grack Huntersville, NC (NC), 13-4
152Lazaro torralba Bridon Springfield, VA (VA) F Jacob Perry New Bern, NC (NC), 3:55
152Trey Gregory Buford, GA (GA) TF Travis Nobles Thomasville, NC (NC), 18-3 4:21
152Blake Ramaeker Huntley, MT (MT) TF Vincent Valentino Wilmington, NC (NC), 15-0 5:05
152Troy Torres-morey Willimantic, CT (CT) TF Dameion Wright jr Greensboro, NC (NC), 17-2 3:25
152Austin Saffer Van Wyck, SC (SC) DEC Connor Walley Taylorsville, NC (NC), 11-8
152Jamison Devlin Mullica hill, NJ (NJ) F Gavin Fragiacomo Bolivia, NC (NC), 3:07
160Prentiss Bennett Gibsonville, NC (NC) DEC Ace Dunbrook East Greenbush, NY (NY), 4-3
160Jacob De la torre Cameron, NC (NC) F Matthew Pierce Slidell, LA (LA), 1:49
160Brendan Bell Fort Gibson, OK (OK) TF Luke Rowell Shelby, NC (NC), 15-0 3:15
160Ryland Walsh Ashville, NC (NC) TF Todd Zuzulo New Rochelle, NY (NY), 26-7 6:00
160Weston Emmons Glenshaw, PA (PA) MD Prentiss Bennett Gibsonville, NC (NC), 8-0
160Alek Palko Jefferson, PA (PA) DEC Jacob De la torre Cameron, NC (NC), 8-1
160Cesar Aguilar Hialeah, FL (FL) DEC Kacey Bonds Charlotte, NC (NC), 7-1
160Jackson Wehler Kersey, PA (PA) F Ryland Walsh Ashville, NC (NC), 0:37
170Alex Reiling Yardley, PA (PA) DEC Talon Grady Rutherfordton, NC (NC), 7-0
170Jamear Wentz Charlotte, NC (NC) TF Jacob Pomraning Middletown, PA (PA), 20-4 3:08
170Keyno Mendez Lima, OH (OH) MD Collin Hunter MILLS RIVER, NC (NC), 12-4
170Zri Chrisp greenboro, NC (NC) F Bryant Vass Goshen, NY (NY), 3:02
170Samuel Almedina Dickson City, PA (PA) F Owen Shick Winston Salem, NC (NC), 0:37
170Ryan Thompson Raleigh, NC (NC) MD Seth Cossentine Staples, MN (MN), 13-2
170Peter Mikedis Bellmore, NY (NY) F Antonio Corral kill devil hills, NC (NC), 1:05
170Destan Skelly Grand Rapids, MN (MN) F Ben Mccaleb Hampstead, NC (NC), 1:21
170Colten Jones Round Hill, VA (VA) F Jamear Wentz Charlotte, NC (NC), 2:47
170John Holman Naples, ID (ID) F Zri Chrisp greenboro, NC (NC), 3:51
170Ryan Thompson Raleigh, NC (NC) F Jackson Love Crooksville, OH (OH), 0:36
182Manuel Perez Lawrence, MA (MA) F Brody Caudle Mount Airy, NC (NC), 3:21
182Easten Binckley Currituck, NC (NC) DEC Ricky Ibarra Dallas, TX (TX), 5-1
182Tanner Mccall Beech Creek, PA (PA) F Grayson Carroll Thomasville, NC (NC), 4:42
182Amanuel Kahsai NEW BERN, NC (NC) DEC Matthew Quintero White Plains, NY (NY), 9-4
182Ethan Leidig East Patchogue, NY (NY) TF Conner Smolen Cary, NC (NC), 20-5 4:06
182Drew Teeter Mooresville, NC (NC) F Jack Leone Tewksbury, MA (MA), 1:31
182Tanner Menge Kindred, ND (ND) DEC Easten Binckley Currituck, NC (NC), 5-0
182Marley Williams Mooresville, NC (NC) MD Ethan Voorhees Cleveland, TN (TN), 10-2
182Dresden Beard Wichita, KS (KS) F Amanuel Kahsai NEW BERN, NC (NC), 1:24
182Drew Teeter Mooresville, NC (NC) F Tristan Brettschneider Waterford, CT (CT), 0:39
182Gunner Taylor Swanton, OH (OH) F Marley Williams Mooresville, NC (NC), 3:44
195Thomas Grimm Dundee, OH (OH) F Jacob Sims Clemmons, NC (NC), 2:11
220Codey Dean Cartersville, GA (GA) F Brayton Greene Mooresboro, NC (NC), 0:51
220Brannock Barlow Charles Town, WV (WV) TF Caysun Harrison CONOVER, NC (NC), 16-0 2:26
220Drew Austin Morristown, TN (TN) F Jackson Michael Burlington, NC (NC), 0:54
220Aaron Ruiz-angel Pilot Mountain, NC (NC) F Aiden Clark Hope, RI (RI), 1:19
220Garrett Young Franklin, NC (NC) F Hudson Koch Reno, NV (NV), 2:28
220Aaron Ruiz-angel Pilot Mountain, NC (NC) TF Oliver Ross East Patchogue, NY (NY), 15-0 1:53
220Garrett Young Franklin, NC (NC) F Connor Skidgell CARTHAGE, ME (ME), 0:28
285Riley Leake Rural Hall, NC (NC) F Bryan Vicentin New Milford, CT (CT), 0:46
285Robert Macdowell Honesdale, PA (PA) F Jeremiah Baskerville Greensboro, NC (NC), 3:17
285Evans Caceres Miami, FL (FL) F Devlin Bailey Franklin, NC (NC), 2:19
285Sawyer Schendel Milaca, MN (MN) F Riley Leake Rural Hall, NC (NC), 5:28`;

function parseMatches(matchText, classification) {
  const lines = matchText.trim().split('\n');
  const wrestlers = {};
  
  for (const line of lines) {
    // Parse weight class (first 3 digits)
    const weightMatch = line.match(/^(\d{3})/);
    if (!weightMatch) continue;
    const weightClass = weightMatch[1];
    
    // Find NC wrestlers - they have (NC) in their entry
    const ncMatch = line.match(/([A-Za-z\s\-'\.]+)\s+[\w\s,]+,\s*NC\s*\(NC\)/);
    
    if (ncMatch) {
      const name = ncMatch[1].trim();
      
      // Determine if NC wrestler won or lost
      // Winner is first, loser is second in the format
      const isNCFirst = line.indexOf('NC (NC)') < line.lastIndexOf('(') - 20;
      
      // Check if NC name appears before the result type (F, DEC, TF, MD, M FOR)
      const resultTypes = ['F ', 'DEC ', 'TF ', 'MD ', 'M FOR ', 'FOR '];
      let firstResultPos = line.length;
      for (const rt of resultTypes) {
        const pos = line.indexOf(rt);
        if (pos > 0 && pos < firstResultPos) firstResultPos = pos;
      }
      
      const ncPos = line.indexOf(ncMatch[0]);
      const isWinner = ncPos < firstResultPos;
      
      // Initialize wrestler if not exists
      if (!wrestlers[name]) {
        wrestlers[name] = { 
          name, 
          weightClass, 
          classification, 
          wins: 0, 
          losses: 0,
          matches: []
        };
      }
      
      // Extract opponent info
      let opponent = '';
      if (isWinner) {
        // NC wrestler won - opponent is after the result
        const afterResult = line.substring(firstResultPos);
        const oppMatch = afterResult.match(/(?:F|DEC|TF|MD|M FOR|FOR)\s+([A-Za-z\s\-'\.]+)/);
        if (oppMatch) opponent = oppMatch[1].trim();
      } else {
        // NC wrestler lost - opponent is before the result
        const beforeNC = line.substring(weightClass.length, ncPos);
        opponent = beforeNC.trim();
      }
      
      if (isWinner) {
        wrestlers[name].wins++;
        wrestlers[name].matches.push({ result: 'W', opponent, round: wrestlers[name].wins + wrestlers[name].losses });
      } else {
        wrestlers[name].losses++;
        wrestlers[name].matches.push({ result: 'L', opponent, round: wrestlers[name].wins + wrestlers[name].losses });
      }
    }
  }
  
  return wrestlers;
}

// Parse both divisions
const freshmanWrestlers = parseMatches(freshmanMatches, 'Freshman');
const sophomoreWrestlers = parseMatches(sophomoreMatches, 'Sophomore');

// Validate - no one should have more than 1 loss
console.log('\n=== FRESHMAN DIVISION ===');
console.log('Wrestlers with 0 losses (still in champ bracket):');
Object.values(freshmanWrestlers)
  .filter(w => w.losses === 0)
  .sort((a, b) => a.weightClass - b.weightClass)
  .forEach(w => console.log(`  ${w.weightClass} - ${w.name}: ${w.wins}-${w.losses}`));

console.log('\nWrestlers with 1 loss (waiting for consi):');
Object.values(freshmanWrestlers)
  .filter(w => w.losses === 1)
  .sort((a, b) => a.weightClass - b.weightClass)
  .forEach(w => console.log(`  ${w.weightClass} - ${w.name}: ${w.wins}-${w.losses}`));

console.log('\nDATA ERRORS - More than 1 loss (impossible before consi):');
Object.values(freshmanWrestlers)
  .filter(w => w.losses > 1)
  .forEach(w => console.log(`  ERROR: ${w.weightClass} - ${w.name}: ${w.wins}-${w.losses}`));

console.log('\n=== SOPHOMORE DIVISION ===');
console.log('Wrestlers with 0 losses (still in champ bracket):');
Object.values(sophomoreWrestlers)
  .filter(w => w.losses === 0)
  .sort((a, b) => a.weightClass - b.weightClass)
  .forEach(w => console.log(`  ${w.weightClass} - ${w.name}: ${w.wins}-${w.losses}`));

console.log('\nWrestlers with 1 loss (waiting for consi):');
Object.values(sophomoreWrestlers)
  .filter(w => w.losses === 1)
  .sort((a, b) => a.weightClass - b.weightClass)
  .forEach(w => console.log(`  ${w.weightClass} - ${w.name}: ${w.wins}-${w.losses}`));

console.log('\nDATA ERRORS - More than 1 loss (impossible before consi):');
Object.values(sophomoreWrestlers)
  .filter(w => w.losses > 1)
  .forEach(w => console.log(`  ERROR: ${w.weightClass} - ${w.name}: ${w.wins}-${w.losses}`));

// Summary
const frTotal = Object.keys(freshmanWrestlers).length;
const frActive = Object.values(freshmanWrestlers).filter(w => w.losses === 0).length;
const frWaiting = Object.values(freshmanWrestlers).filter(w => w.losses === 1).length;

const soTotal = Object.keys(sophomoreWrestlers).length;
const soActive = Object.values(sophomoreWrestlers).filter(w => w.losses === 0).length;
const soWaiting = Object.values(sophomoreWrestlers).filter(w => w.losses === 1).length;

console.log('\n=== SUMMARY ===');
console.log(`Freshman: ${frTotal} total, ${frActive} in champ bracket, ${frWaiting} waiting for consi`);
console.log(`Sophomore: ${soTotal} total, ${soActive} in champ bracket, ${soWaiting} waiting for consi`);
