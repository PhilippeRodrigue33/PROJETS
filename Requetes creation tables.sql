CREATE TABLE utilisateurs (
    id          		INT          AUTO_INCREMENT PRIMARY KEY,
    nom         		VARCHAR(100) NOT NULL,
    email       		VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe 		VARCHAR(255) NOT NULL,
    date_creation 		DATETIME   DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE favorites (
	id      	  		INT          AUTO_INCREMENT PRIMARY KEY,
    utilisateurs_id  	INT,
    city_name	  		VARCHAR(100) NOT NULL,
    country_code  		VARCHAR(100) NOT NULL
);
    
CREATE TABLE alerts (
	id  				INT          AUTO_INCREMENT PRIMARY KEY,
	utilisateurs_id 	INT,
	city 		    	VARCHAR(100) NOT NULL,
	threshold_temp  	DATETIME   DEFAULT CURRENT_TIMESTAMP,
	type_alerts 		VARCHAR(100) NOT NULL
 );
    