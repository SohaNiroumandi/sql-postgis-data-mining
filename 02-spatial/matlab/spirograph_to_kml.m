%% generate spiro
clc;
close all;
clear all;
format long
%%%%
TommyT_x=34.0205693;
TommyT_y=-118.2854169;
%%%%
n=12.00;
t=[0:(0.01):n*pi]';
R=6;
r=1;
a=8; 
scale_ratio=5000;

x2 = (R+r)*cos((r/R)*t) - a*cos((1+r/R)*t);
y2 = (R+r)*sin((r/R)*t) - a*sin((1+r/R)*t);

x2=x2*1/scale_ratio;
y2=y2*1/scale_ratio;

% figure
% plot(x2,y2)


x=x2+TommyT_x;
y=y2+TommyT_y;
figure
plot(x,y)

% Create the XML document
docNode = com.mathworks.xml.XMLUtils.createDocument('kml');
kmlNode = docNode.getDocumentElement();
kmlNode.setAttribute('xmlns', 'http://www.opengis.net/kml/2.2');

placemarkNode = docNode.createElement('Placemark');
kmlNode.appendChild(placemarkNode);

lineStringNode = docNode.createElement('LineString');
placemarkNode.appendChild(lineStringNode);

coordinatesNode = docNode.createElement('coordinates');
lineStringNode.appendChild(coordinatesNode);

% Construct the coordinates string
coordinatesStr = '';
for i = 1:numel(x)
    coordinatesStr = [coordinatesStr num2str(y(i)) ',' num2str(x(i)) ' '];
end
coordinatesNode.appendChild(docNode.createTextNode(coordinatesStr));

% Save the KML file
kmlFileName = 'spiro.kml';
xmlwrite(kmlFileName, docNode);

disp(['KML file saved: ' kmlFileName]);