-- Our father, who art in heaven
CREATE DATABASE IF NOT EXISTS `museum`; 

-- Staff Table
CREATE TABLE IF NOT EXISTS  `Staff`(
    `staffID` varchar(6) PRIMARY KEY NOT NULL,
    `fName` varchar(20) NOT NULL,
    `lName` varchar(20) NOT NULL,
    `phone` varchar(20) NOT NULL,
    `hireDate` DATE NOT NULL,
    `salary` int(6) NOT NULL,
    `artType` ENUM('Painting','Sculpture','Statue','Other') NOT NULL,
);

CREATE TABLE IF NOT EXISTS `Curator` (
	`staffID` varchar(6) PRIMARY KEY NOT NULL,
    FOREIGN KEY (staffID) REFERENCES Staff(staffID)
);

CREATE TABLE IF NOT EXISTS `Supervisor` (
	`staffID` varchar(6) PRIMARY KEY NOT NULL,
    FOREIGN KEY (staffID) REFERENCES Staff(staffID)
);

CREATE TABLE IF NOT EXISTS `Maintenance` (
	`staffID` varchar(6) PRIMARY KEY NOT NULL,
    `artworkID` varchar(6) PRIMARY KEY NOT NULL,
	FOREIGN KEY (staffID) REFERENCES Curator(staffID),
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID)
);

-- Exhibition/Gallery Tables
CREATE TABLE IF NOT EXISTS `Exhibition`(
    `exhibitionID` varchar(6) PRIMARY KEY NOT NULL, 
    `title` varchar(20)
);

CREATE TABLE IF NOT EXISTS `FeaturedExhibition`(
	`exhibitionID` varchar(6) NOT NULL,
    FOREIGN KEY (exhibitionID) REFERENCES Exhibition(exhibitionID),
    `startDate` DATE NOT NULL,
    `endDate` DATE NOT NULL,
    `featureType` varchar(20) NOT NULL,
    `featureValue` int(7) NOT NULL
);

CREATE TABLE IF NOT EXISTS `Gallery`(
    `galleryID` varchar(6) PRIMARY KEY NOT NULL, 
    `assignedDate` DATE NOT NULL,
    `name` varchar(20) NOT NULL,
    `location` varchar(20) NOT NULL
);


-- Artist Table
CREATE TABLE IF NOT EXISTS `Artist`(
	`artistID` varchar(6) PRIMARY KEY NOT NULL,
    `fName` varchar(20) NOT NULL,
    `lName` varchar(20) NOT NULL,
    `dateBorn` DATE,
    `dateDied` DATE,
    `countryOfOrigin` varchar(20),
    `epoch` varchar(20),
    `mainStyle` varchar(20),
    `description` varchar(256)
);

--  Artwork Table
CREATE TABLE IF NOT EXISTS `Artwork`(
    `ArtworkID` varchar(6) PRIMARY KEY NOT NULL,
    `title` varchar(20) NOT NULL,
    `description` varchar(256),
    `yearCreated` int(4) NOT NULL,
    `artist` varchar(6) NOT NULL,
    `galleryID` varchar(6) NOT NULL,
    FOREIGN KEY (artist) REFERENCES Artist(artistID),
	FOREIGN KEY (galleryID) REFERENCES Gallery(galleryID),
    `originCountryCulture` varchar(20) NOT NULL,
    `epoch` varchar(20) NOT NULL
);




CREATE TABLE IF NOT EXISTS `Museum` (
	`museumID` varchar(6) PRIMARY KEY NOT NULL,
    `museumName` varchar(20) NOT NULL,
    `description` varchar(256),
    `address` varchar(40) UNIQUE NOT NULL,
    `phone` VARCHAR(20) NOT NULL,
    `currentContact` varchar(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS `Borrowed`(
	`museumID` varchar(6) NOT NULL,
    `ArtworkID` varchar(6) NOT NULL,
    FOREIGN KEY (museumID) REFERENCES Museum(museumID),
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    `dateBorrowed` DATE NOT NULL,
    `dateToReturn` DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS `Permanent` (
    `ArtworkID` varchar(6) PRIMARY KEY NOT NULL,
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    `dateAcquired` DATE NOT NULL,
    `status` ENUM('On Display','On Loan','Under Restoration','In Store') NOT NULL
);

CREATE TABLE IF NOT EXISTS `loan`(
	`museumID` varchar(20) NOT NULL,
    `ArtworkID` varchar(6) NOT NULL,
    FOREIGN KEY (museumID) REFERENCES Museum(museumID),
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    `loanDate` DATE NOT NULL,
    `loanDueDate` DATE NOT NULL
);

-- Artwork Type Tables
CREATE TABLE IF NOT EXISTS `Painting` (
    `ArtworkID` varchar(6) PRIMARY KEY NOT NULL,
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    `material` varchar(20),
    `style` varchar(20)
);

CREATE TABLE IF NOT EXISTS `Sculpture` (
    `ArtworkID` varchar(6) PRIMARY KEY NOT NULL,
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    `material` varchar(20),
    `height` float,
    `weight` int(3),
    `style` varchar(20)
);

CREATE TABLE IF NOT EXISTS `Statue` (
    `ArtworkID` varchar(6) PRIMARY KEY NOT NULL,
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    `material` varchar(20),
    `height` float,
    `weight` int(2),
    `style` varchar(20)
);

CREATE TABLE IF NOT EXISTS `OtherArtwork` (
    `ArtworkID` varchar(6) PRIMARY KEY NOT NULL,
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    `style` varchar(20)
);





CREATE TABLE IF NOT EXISTS `ReplicaSale`(
`exhibitionID` varchar(6) NOT NULL,
    FOREIGN KEY (exhibitionID) REFERENCES Exhibition(exhibitionID),
    `unitPrice` int(5) NOT NULL,
    `quantitySold` int(5)
);

-- Visitor Tables
CREATE TABLE IF NOT EXISTS `LoyalVisitor`(
    `LoyaltyNo` varchar(6) PRIMARY KEY NOT NULL,
    `fName` varchar(20) NOT NULL,
    `lName` varchar(20) NOT NULL,
    `address` varchar(40) NOT NULL,
    `email` varchar(20) NOT NULL,
	`featureTypePref` varchar(20)
);

CREATE TABLE IF NOT EXISTS `Invitation` (
    `LoyaltyNo` VARCHAR(6) NOT NULL,
    `email` VARCHAR(20) NOT NULL,
    `exhibitonID` VARCHAR(6) NOT NULL,
    FOREIGN KEY (LoyaltyNo)
        REFERENCES LoyalVisitor (LoyaltyNo),
    FOREIGN KEY (email)
        REFERENCES LoyalVisitor (email),
    FOREIGN KEY (exhibitionID)
        REFERENCES Exhibition (exhibitionID),
    `dateSent` DATE NOT NULL
);

-- Insert Queries (AI-Generated)
INSERT INTO Artist (
    artistID, fName, lName, dateBorn, dateDied,
    countryOfOrigin, epoch, mainStyle, description
)
VALUES
(
    'AT0001', 'Vincent', 'van Gogh', '1853-03-30', '1890-07-29',
    'Netherlands', 'Post-Impressionism', 'Impressionism',
    'Dutch painter known for expressive brushwork and vibrant colours.'
),
(
    'AT0002', 'Claude', 'Monet', '1840-11-14', '1926-12-05',
    'France', 'Impressionism', 'Impressionism',
    'French painter known for landscapes and studies of light.'
),
(
    'AT0003', 'Leonardo', 'da Vinci', '1452-04-15', '1519-05-02',
    'Italy', 'Renaissance', 'High Renaissance',
    'Italian polymath and painter responsible for the Mona Lisa.'
),
(
    'AT0004', 'Pablo', 'Picasso', '1881-10-25', '1973-04-08',
    'Spain', 'Modernism', 'Cubism',
    'Spanish artist and co-founder of the Cubist movement.'
),
(
    'AT0005', 'Frida', 'Kahlo', '1907-07-06', '1954-07-13',
    'Mexico', 'Modernism', 'Surrealism',
    'Mexican painter known for self-portraits and symbolic imagery.'
),
(
    'AT0006', 'Andy', 'Warhol', '1928-08-06', '1987-02-22',
    'United States', 'Pop Art', 'Pop Art',
    'American artist known for commercial imagery and screen printing.'
),
(
    'AT0007', 'Banksy', NULL, NULL, NULL,
    'United Kingdom', 'Contemporary', 'Street Art',
    'Anonymous street artist known for politically themed stencil works.'
),
(
    'AT0008', 'Michelangelo', 'Buonarroti', '1475-03-06', '1564-02-18',
    NULL, 'Renaissance', 'High Renaissance',
    NULL
);

INSERT INTO Artwork (
    ArtworkID, title, description, yearCreated,
    artist, originCountryCulture, epoch
)
VALUES
(
    'AW0001', 'The Starry Night',
    'Oil painting depicting a night sky above a village.',
    1889, 'AT0001', 'Netherlands', 'Post-Impressionism'
),
(
    'AW0002', 'Sunflowers',
    'Still life painting depicting a vase of sunflowers.',
    1888, 'AT0001', 'Netherlands', 'Post-Impressionism'
),
(
    'AW0003', 'Water Lilies',
    'Painting depicting water lilies in a garden pond.',
    1916, 'AT0002', 'France', 'Impressionism'
),
(
    'AW0004', 'Mona Lisa',
    'Portrait painting of a woman with an enigmatic expression.',
    1503, 'AT0003', 'Italy', 'Renaissance'
),
(
    'AW0005', 'The Last Supper',
    'Mural depicting the final meal of Jesus and his disciples.',
    1498, 'AT0003', 'Italy', 'Renaissance'
),
(
    'AW0006', 'Guernica',
    'Large painting depicting the suffering caused by war.',
    1937, 'AT0004', 'Spain', 'Cubism'
),
(
    'AW0007', 'The Two Fridas',
    'Double self-portrait depicting two versions of the artist.',
    1939, 'AT0005', 'Mexico', 'Surrealism'
),
(
    'AW0008', 'Campbells Soup Cans',
    'Artwork consisting of multiple paintings of soup cans.',
    1962, 'AT0006', 'United States', 'Pop Art'
),
(
    'AW0009', 'Girl with Balloon',
    'Street artwork depicting a girl reaching towards a heart-shaped balloon.',
    2002, 'AT0007', 'United Kingdom', 'Street Art'
),
(
    'AW0010', 'David',
    'Marble sculpture depicting the biblical figure David.',
    1504, 'AT0008', 'Italy', 'Renaissance'
),
('AW0011', 'Pieta',
 'Marble sculpture depicting Mary holding Jesus.',
 1499, 'AT0008', 'Italy', 'Renaissance'),

('AW0012', 'Love is in the Bin',
 'Mixed media artwork created from a partially shredded painting.',
 2018, 'AT0007', 'United Kingdom', 'Contemporary');
 
 INSERT INTO Painting (ArtworkID, material, style)
VALUES
('AW0001', 'Oil on canvas', 'Post-Impressionism'),
('AW0002', 'Oil on canvas', 'Post-Impressionism'),
('AW0003', 'Oil on canvas', 'Impressionism'),
('AW0004', 'Oil on poplar', 'Renaissance'),
('AW0005', 'Tempera', 'Renaissance'),
('AW0006', 'Oil on canvas', 'Cubism'),
('AW0007', 'Oil on canvas', 'Surrealism'),
('AW0008', 'Synthetic polymer paint', 'Pop Art');

INSERT INTO Sculpture (ArtworkID, material, height, weight, style)
VALUES
('AW0011', 'Marble', 1.95, 2000, 'Renaissance');

INSERT INTO Statue (ArtworkID, material, height, weight, style)
VALUES
('AW0010', 'Marble', 5.17, 5572, 'Renaissance');

INSERT INTO OtherArtwork (ArtworkID, style)
VALUES
('AW0009', 'Street Art'),
('AW0012', 'Mixed Media');

INSERT INTO Museum (
    museumID, museumName, description, address,
    phone, currentContact
)
VALUES
(
    'MU0001', 'National Art Museum',
    'Museum specialising in historical European paintings.',
    'Edinburgh, Scotland',
    1315550101, 'James Wilson'
),
(
    'MU0002', 'Modern Art Gallery',
    'Collection of modern and contemporary artworks.',
    'London, England',
    2075550102, 'Sarah Mitchell'
),
(
    'MU0003', 'European Sculpture Museum',
    'Museum dedicated to historical sculptures and statues.',
    'Paris, France',
    1335550103, 'Pierre Laurent'
),
(
    'MU0004', 'American Art Institute',
    'Collection of American paintings and modern art.',
    'New York, USA',
    2125550104, 'Michael Carter'
),
(
    'MU0005', 'Renaissance Art Centre',
    'Museum displaying Renaissance paintings and sculptures.',
    'Florence, Italy',
    3955550105, 'Giulia Romano'
),
(
    'MU0006', 'Contemporary Arts Museum',
    'Exhibitions featuring contemporary and experimental artists.',
    'Manchester, England',
    1615550106, 'Oliver Thompson'
);

INSERT INTO Permanent (
    ArtworkID, dateAcquired, status
)
VALUES
('AW0001', '1950-04-12', 'On Display'),
('AW0002', '1962-08-21', 'In Store'),
('AW0003', '1975-03-15', 'On Display'),
('AW0004', '1920-06-10', 'Under Restoration'),
('AW0005', '1985-11-02', 'On Display'),
('AW0006', '2001-09-18', 'On Display'),
('AW0007', '2010-05-23', 'In Store'),
('AW0010', '1968-12-01', 'On Display');

INSERT INTO Loan (
    museumID, ArtworkID, loanDate, loanDueDate
)
VALUES
('MU0001', 'AW0009', '2026-01-15', '2026-12-15'),
('MU0002', 'AW0011', '2026-03-01', '2027-03-01'),
('MU0003', 'AW0012', '2026-06-10', '2027-06-10'),
('MU0005', 'AW0008', '2026-09-01', '2027-02-01');

INSERT INTO Staff (
    staffID, fName, lName, phone,
    hireDate, salary, artType, supervisor
)
VALUES
(
    'ST0001', 'James', 'Wilson', 1315550101,
    '2015-04-12', 42000, 'Painting', TRUE
),
(
    'ST0002', 'Sarah', 'Mitchell', 2075550102,
    '2018-09-03', 35000, 'Sculpture', FALSE
),
(
    'ST0003', 'Oliver', 'Thompson', 1615550103,
    '2020-02-17', 32000, 'Painting', FALSE
),
(
    'ST0004', 'Emily', 'Carter', 1315550104,
    '2012-06-25', 46000, 'Statue', TRUE
),
(
    'ST0005', 'Daniel', 'Roberts', 2075550105,
    '2021-11-08', 29000, 'Other', FALSE
),
(
    'ST0006', 'Charlotte', 'Evans', 1615550106,
    '2017-03-14', 39000, 'Sculpture', TRUE
),
(
    'ST0007', 'William', 'Brown', 1315550107,
    '2023-01-09', 27000, 'Painting', FALSE
),
(
    'ST0008', 'Amelia', 'Taylor', 2075550108,
    '2019-07-22', 34000, 'Statue', FALSE
);