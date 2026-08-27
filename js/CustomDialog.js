
var	divWidth = '';
var	divHeight = '';
		function DisplayConfirmMessage(msg,width,height)
		{
				// Set default dialogbox width if null
				if(width == null)
				divWidth = 180 
				else 
				divWidth = width;
				
				// Set default dialogBox height if null
				if(height == null)
				divHeight = 90 
				else 
				divHeight = height;
				
	
				// Ge the dialogbox object
				var divLayer = document.getElementById('divConfMessage');
				// Set dialogbox height and width
				SetHeightWidth(divLayer)
				// Set dialogbox top and left
				SetTopLeft(divLayer);
		
				// Show the div layer
				divLayer.style.display = 'block';
				// Change the location and reset the width and height if window is resized
				window.onresize = function() { if(divLayer.style.display == 'block'){ SetTopLeft(divLayer); SetHeightWidth(divLayer)}}
				// Set the dialogbox display message
				document.getElementById('confirmText').innerText = msg;
		}
		
		function SetTopLeft(divLayer)
		{
			// Get the dialogbox height
			var divHeightPer = divLayer.style.height.split('px')[0];
			
			 // Set the top variable 
			var top = (parseInt(document.body.offsetHeight)/ 2) - (divHeightPer/2)
			// Get the dialog box width
			var divWidthPix = divLayer.style.width.split('px')[0];
			
		    // Get the left variable
		    var left = (parseInt(document.body.offsetWidth)/2) - (parseInt(divWidthPix)/2);
			// set the dialogbox position to abosulute
		    divLayer.style.position = 'absolute';
		
		    // Set the div top to the height 
		    divLayer.style.top = top

		    // Set the div Left to the height 
		    divLayer.style.left = left;
		}
		function SetHeightWidth(divLayer)
		{
			// Set the dialogbox width
			divLayer.style.width = divWidth + 'px';
			// Set the dialogbox Height
			divLayer.style.height = divHeight + 'px'
		}
		
		