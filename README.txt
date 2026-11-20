## PEDRO GONZÁLEZ NAVARRO
# 🌐 Pàgina web de la protectora [+XSLT]

Abans de començar, IMPORTANT: per poder provar la web es requereix del plugin "live-server" o un altre mètode equivalent. Es recomana executar des de "index.html" dins de la carpeta "source" al projecte.

Per fer aquesta tasca he seguit les guies del repte del Projecte II:
- Fitxa de mascots XML (a la carpeta "data", ho he tret del que ja vam fer per al Projecte I)
- Transformació XSLT (amb if, choose, templates and for-eachs)
- Fitxer CSS (a la carpeta "style")
- Carpeta imatges (en el meu cas "assets")
- Fitxers HTML (a la carpeta "pages")

Però també he provat una sèrie de coses per fer que la web se senti el més interessant possible sense entrar en conceptes de desenvolupament web que no haguem donat a classes:
- A CSS he fet imports de les fonts mitjançant la URL de Google Fonts per donar-li la mateixa tipografia que la que vaig establir al Manual d'Identitat Corporativa del primer projecte.
- Vaig utilitzar l'element "root" com a espai per definir els colors que també formen part de la identitat de la marca.
- He editat subelements dins d'altres, com els tipus de text en certs contenidors perquè els textos canviessin en funció del context.
- He fet servir propietats com "x:first-child", "x:last-child", "x:hover" o "x:checked" per poder afegir funcionalitats com que les tabs a la web puguin canviar de color quan el ratolí passa per sobre d'ells, per quan itero pels elements de dins del xml o per poder canviar l'idioma sense fer servir javascript.
- Pel que fa a aquest últim, a tots els html he fet ús dels inputs de tipus "radius" per poder fer un selector d'idioma. Simplement per defecte els textos que tinguin les classes "lang-ca", "lang-es" i "lang-en" seran "display: none" (invisibles des de CSS) però a cada HTML, l'opció CAT està seleccionada per defecte i amb els botons es pot fer invisible el text que hi havia i visible el seleccionat.
- Per a les traduccions, per tant, he hagut de triplicar la quantitat de text per cada HTML, enganxant les traduccions al lloc on més sentit tenia (usant google traductor); sense comptar les dades del xml, perquè implicava tenir o tres d'aquests fitxers o xml massa llarg i com que tot això era un experiment, vaig decidir no perdre el temps amb això. De fet sé que hi ha opcions més òptimes i comunes que aquesta, però estic força content amb el resultat.

Una altra sèrie de coses:
- Tots els assets són propis, fets a mà amb l'editor "photopea" durant el projecte anterior.
- Totes les fotos d'animals son reals i estan tretes de Google Imatges.
- Gran part dels afegits com la traducció o la part estètica han estat possibles gràcies a posts de stack overflow per poder implementar les coses extra que volia probar.
- La IA només s'ha fet servir per formatar codi o resoldre errors ja que aquests són uns llenguatges que encara no domino; mai per a la part creativa per decisions ètiques personals.

Finalment, un petit postmortem:
Fer que els elements com el header, el footer i el main tinguessin unes mides i relacions adequades sense fer servir flexbox o grid i que res es trenqués ha estat el més desesperant de tot. No és perfecte i si poses la finestra de la web a certes mides es fa malbé tot una mica, però funciona.
D'altra banda, ha estat molt interessant de fer i cada cop tinc més clar que el que m'apassiona del món web és el tema del front-end (clarament per la meva carrera d'enginyeria a videojocs i altres experiències interactives).