USE sys;

# ---------------------------------------------------------------------- #
# Target DBMS:           MySQL                                           #
# Project name:          RecordShop                                      #
# ---------------------------------------------------------------------- #
DROP DATABASE IF EXISTS recordshop;

CREATE DATABASE IF NOT EXISTS recordshop;

USE recordshop;

# ---------------------------------------------------------------------- #
# Tables                                                                 #
# ---------------------------------------------------------------------- #

CREATE TABLE users (
    user_id INT NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    PRIMARY KEY (user_id)
);

CREATE TABLE profiles (
    user_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(200) NOT NULL,
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    zip VARCHAR(20) NOT NULL,
    PRIMARY KEY (user_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE categories (
    category_id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    PRIMARY KEY (category_id)
);

CREATE TABLE products (
    product_id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT NOT NULL,
    description TEXT,
    subcategory VARCHAR(20),
    image_url VARCHAR(200),
    stock INT NOT NULL DEFAULT 0,
    featured BOOL NOT NULL DEFAULT 0,
    PRIMARY KEY (product_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT NOT NULL AUTO_INCREMENT,
    user_id INT NOT NULL,
    date DATETIME NOT NULL,
    address VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    zip VARCHAR(20) NOT NULL,
    shipping_amount DECIMAL(10, 2) NOT NULL DEFAULT 0,
    PRIMARY KEY (order_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_line_items (
    order_line_item_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    sales_price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount DECIMAL(10, 2) NOT NULL DEFAULT 0,
    PRIMARY KEY (order_line_item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- new tables
CREATE TABLE shopping_cart (
    cart_item_id INT NOT NULL AUTO_INCREMENT,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    PRIMARY KEY (cart_item_id),
    UNIQUE KEY uq_cart_user_product (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


/*  INSERT Users  */
INSERT INTO users (username, hashed_password, role) 
VALUES  ('user','$2a$10$NkufUPF3V8dEPSZeo1fzHe9ScBu.LOay9S3N32M84yuUM2OJYEJ/.','ROLE_USER'),
        ('admin','$2a$10$lfQi9jSfhZZhfS6/Kyzv3u3418IgnWXWDQDk7IbcwlCFPgxg9Iud2','ROLE_ADMIN'),
        ('george','$2a$10$lfQi9jSfhZZhfS6/Kyzv3u3418IgnWXWDQDk7IbcwlCFPgxg9Iud2','ROLE_USER');

/* INSERT Profiles */
INSERT INTO profiles (user_id, first_name, last_name, phone, email, address, city, state, zip)
VALUES  (1, 'Joe', 'Joesephus', '800-555-1234', 'joejoesephus@email.com', '789 Oak Avenue', 'Dallas', 'TX', '75051'),
        (2, 'Adam', 'Admamson', '800-555-1212', 'aaadamson@email.com', '456 Elm Street','Dallas','TX','75052'),
        (3, 'George', 'Jetson', '800-555-9876', 'george.jetson@email.com', '123 Birch Parkway','Dallas','TX','75051')     ;

/* INSERT Categories */
INSERT INTO categories (name, description) 
VALUES  ('Vinyl Records', 'Discover classic and modern albums on vinyl format.'),
        ('CDs', 'Browse our extensive collection of compact discs.'),
        ('Music Accessories', 'Everything you need for your music setup and collection.');

/* INSERT Products */
-- Vinyl Records
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory) 
VALUES  ('The Beatles - Abbey Road Vinyl', 29.99, 1, 'The Beatles'' 1969 classic, remastered on 180-gram vinyl, with Come Together and Here Comes the Sun.', 'abbey-road-vinyl.jpg', 50, 1, 'Rock'),
        ('Pink Floyd - Atom Heart Mother Vinyl', 36.99, 1, 'Pink Floyd''s 1970 album, opening with a side-long suite for band, brass and choir.', 'atom-heart-mother-vinyl.jpg', 25, 1, 'Rock'),
        ('Led Zeppelin - Led Zeppelin IV Vinyl', 32.99, 1, 'The band''s fourth album, with Black Dog, Rock and Roll and Stairway to Heaven.', 'led-zeppelin-iv-vinyl.jpg', 25, 0, 'Rock'),
        ('Miles Davis - Kind of Blue Vinyl', 39.99, 1, 'A calm, open-ended jazz session from 1959, with So What and Blue in Green.', 'kind-of-blue-vinyl.jpg', 20, 1, 'Jazz'),
        ('Fleetwood Mac - Rumours Vinyl', 31.99, 1, 'Melodic soft rock from 1977, with Dreams and Go Your Own Way.', 'rumours-vinyl.jpg', 40, 0, 'Rock'),
        ('Simon & Garfunkel - Bookends Vinyl', 32.99, 1, 'Folk rock from 1968 about youth and old age, with Mrs. Robinson and America.', 'bookends-vinyl.jpg', 30, 1, 'Folk'),
        ('Bob Marley - Legend Vinyl', 33.99, 1, 'A collection of Marley''s best-known songs, including Three Little Birds and Redemption Song.', 'legend-vinyl.jpg', 30, 0, 'Reggae'),
        ('Queen - A Night at the Opera Vinyl', 36.99, 1, 'Theatrical 1975 rock, with Bohemian Rhapsody and You''re My Best Friend.', 'night-opera-vinyl.jpg', 15, 1, 'Rock'),
        ('Johnny Cash - At Folsom Prison Vinyl', 29.99, 1, 'Cash''s 1968 live set inside Folsom State Prison, with Folsom Prison Blues.', 'folsom-prison-vinyl.jpg', 25, 0, 'Country'),
        ('Stevie Wonder - Songs in the Key of Life Vinyl', 45.99, 1, 'A 1976 double album of soul, funk and jazz, with Sir Duke and Isn''t She Lovely.', 'key-of-life-vinyl.jpg', 20, 0, 'R&B'),
        ('David Bowie - The Rise and Fall of Ziggy Stardust Vinyl', 33.99, 1, 'Bowie''s 1972 glam rock concept album about a doomed rock star, with Starman.', 'ziggy-stardust-vinyl.jpg', 30, 1, 'Rock'),
        ('The Rolling Stones - Goats Head Soup Vinyl', 34.99, 1, 'The Stones'' 1973 album of loose rock and slow ballads, with Angie.', 'sticky-fingers-vinyl.jpg', 25, 0, 'Rock'),
        ('Billie Eilish - When We All Fall Asleep Vinyl', 27.99, 1, 'Her debut album of hushed, dark pop with heavy bass, including bad guy.', 'billie-eilish-vinyl.jpg', 50, 1, 'Pop'),
        ('The Animals - The Animals Vinyl', 28.99, 1, 'Gritty British rhythm and blues from the 1960s, including The House of the Rising Sun.', 'animals-vinyl.jpg', 40, 0, 'Rock'),
        ('Mac Miller - Balloonerism Vinyl', 34.99, 1, 'A posthumous album of loose, jazzy and psychedelic hip-hop.', 'balloonerism-vinyl.jpg', 30, 1, 'Hip-Hop'),
        ('Radiohead - OK Computer Vinyl', 38.99, 1, 'Radiohead''s 1997 album about modern unease, with Paranoid Android and Karma Police.', 'ok-computer-vinyl.jpg', 20, 1, 'Alternative'),
        ('Joni Mitchell - Hejira Vinyl', 38.99, 1, 'A 1976 road album of long, reflective songs with fluid fretless bass.', 'hejira-vinyl.jpg', 25, 0, 'Folk'),
        ('Parquet Courts - Wide Awake! Vinyl', 29.99, 1, 'Jittery, funky post-punk from 2018, produced by Danger Mouse.', 'parquet-courts-vinyl.jpg', 35, 0, 'Alternative'),
        ('Kendrick Lamar - DAMN. Vinyl', 35.99, 1, 'Lamar''s Pulitzer Prize-winning 2017 album, with HUMBLE. and DNA.', 'damn-vinyl.jpg', 25, 1, 'Hip-Hop'),
        ('Tame Impala - Currents Vinyl', 34.99, 1, 'Glossy psychedelic pop from 2015, with Let It Happen and The Less I Know the Better.', 'currents-vinyl.jpg', 30, 0, 'Electronic'),
        ('King Gizzard - Flight b741 Vinyl', 32.99, 1, 'A loose, good-natured 2024 rock record with band members trading vocals.', 'king-gizzard-flight-vinyl.jpg', 25, 0, 'Rock');

-- CDs
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory) 
VALUES  ('The Beatles - White Album CD', 15.99, 2, 'The Beatles'' sprawling 1968 double album, remastered on two discs.', 'white-album-cd.jpg', 60, 0, 'Rock'),
        ('Miles Davis - Kind of Blue CD', 16.99, 2, 'The 1959 jazz landmark on CD, with So What and Blue in Green.', 'kind-of-blue-cd.jpg', 45, 1, 'Jazz'),
        ('AC/DC - Back in Black CD', 14.99, 2, 'Hard rock from 1980, remastered, with Hells Bells and You Shook Me All Night Long.', 'back-in-black-cd.jpg', 50, 0, 'Rock'),
        ('The Cars - The Cars CD', 14.99, 2, 'New wave debut from 1978, with Just What I Needed and My Best Friend''s Girl.', 'cars-cars-cd.jpg', 35, 0, 'Rock'),
        ('U2 - The Joshua Tree CD', 16.99, 2, 'U2''s 1987 album, with Where the Streets Have No Name and With or Without You.', 'joshua-tree-cd.jpg', 35, 1, 'Rock'),
        ('Metallica - Master of Puppets CD', 17.99, 2, 'Thrash metal from 1986, remastered, with Battery and the title track.', 'master-puppets-cd.jpg', 45, 0, 'Rock'),
        ('Motörhead - Ace of Spades CD', 16.99, 2, 'Loud, fast rock from 1980, led by the title track.', 'ace-of-spades-cd.jpg', 40, 1, 'Rock'),
        ('Nirvana - MTV Unplugged in New York CD', 14.99, 2, 'Nirvana''s acoustic 1993 performance, with their own songs and well-chosen covers.', 'unplugged-cd.jpg', 35, 0, 'Alternative'),
        ('Red Hot Chili Peppers - By the Way CD', 15.99, 2, 'Melodic funk rock from 2002, with the title track and Can''t Stop.', 'blood-sugar-cd.jpg', 30, 0, 'Rock'),
        ('Radiohead - Pablo Honey CD', 16.99, 2, 'Radiohead''s 1993 debut album, including Creep.', 'bends-cd.jpg', 25, 0, 'Alternative'),
        ('Oasis - (What''s the Story) Morning Glory? CD', 14.99, 2, 'Britpop from 1995, with Wonderwall and Champagne Supernova.', 'morning-glory-cd.jpg', 40, 1, 'Rock'),
        ('Foo Fighters - The Colour and the Shape CD', 15.99, 2, 'The band''s second album, from 1997, with Everlong and My Hero.', 'colour-shape-cd.jpg', 35, 0, 'Alternative'),
        ('Beastie Boys - Licensed to Ill CD', 15.99, 2, 'The 1986 debut, with Fight for Your Right and No Sleep Till Brooklyn.', 'license-to-ill-cd.jpg', 40, 0, 'Hip-Hop'),
        ('Pearl Jam - Ten CD', 16.99, 2, 'Pearl Jam''s 1991 debut, with Alive, Even Flow and Jeremy.', 'ten-cd.jpg', 30, 0, 'Alternative'),
        ('Soundgarden - Superunknown CD', 17.99, 2, 'Heavy, psychedelic-tinged rock from 1994, with Black Hole Sun and Spoonman.', 'superunknown-cd.jpg', 25, 0, 'Alternative'),
        ('Stone Temple Pilots - Core CD', 14.99, 2, 'The band''s 1992 debut, with Plush and Creep.', 'core-cd.jpg', 30, 0, 'Alternative'),
        ('Alice in Chains - Dirt CD', 15.99, 2, 'A dark, heavy 1992 album, with Rooster and Would?', 'dirt-cd.jpg', 25, 1, 'Alternative'),
        ('Sublime - 40oz. to Freedom CD', 13.99, 2, 'A 1992 debut mixing ska, punk and reggae.', 'sublime-cd.jpg', 40, 0, 'Reggae'),
        ('Blink-182 - Enema of the State CD', 12.99, 2, 'Fast, catchy pop punk from 1999, with All the Small Things and What''s My Age Again?', 'enema-state-cd.jpg', 45, 0, 'Pop');

-- Music Accessories
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory) 
VALUES  ('Audio-Technica AT-LP120XUSB Turntable', 349.99, 3, 'Professional direct drive turntable with USB output.', 'turntable.jpg', 15, 1, 'Silver'),
        ('Sony MDR-7506 Headphones', 99.99, 3, 'Professional studio monitor headphones.', 'headphones.jpg', 40, 1, 'Black'),
        ('Vinyl Record Storage Crate', 29.99, 3, 'Wooden crate holds up to 100 LP records.', 'record-crate.jpg', 50, 0, 'Brown'),
        ('Anti-Static Record Cleaning Kit', 24.99, 3, 'Complete kit for maintaining your vinyl collection.', 'cleaning-kit.jpg', 75, 1, 'Blue'),
        ('Stylus Replacement Cartridge', 79.99, 3, 'High-quality replacement stylus for turntables.', 'stylus.jpg', 30, 0, 'Silver'),
        ('Record Player Preamp', 129.99, 3, 'Phono preamp for connecting turntables to modern systems.', 'preamp.jpg', 20, 0, 'Black'),
        ('CD Storage Shelf', 89.99, 3, 'Holds up to 200 CDs in an organized display.', 'cd-shelf.jpg', 25, 0, 'Brown'),
        ('Marantz 2270 Vintage Receiver', 899.99, 3, 'Classic 1970s stereo receiver with original wood case.', 'marantz-2270.jpg', 5, 1, 'Silver'),
        ('Anti-Static Inner Sleeves', 19.99, 3, 'Pack of 50 anti-static sleeves for vinyl protection.', 'inner-sleeves.jpg', 100, 0, 'White'),
        ('Record Weight Stabilizer', 49.99, 3, 'Brass weight to reduce vibration during playback.', 'record-weight.jpg', 35, 0, 'Gold'),
        ('McIntosh MC275 Tube Amplifier', 1999.99, 3, 'Legendary tube amplifier for audiophile listening.', 'mcintosh-mc275.jpg', 3, 1, 'Black'),
        ('Studio Monitor Speakers', 299.99, 3, 'Pair of active studio monitors for accurate sound.', 'monitor-speakers.jpg', 15, 1, 'Black'),
        ('Vinyl Record Outer Sleeves', 14.99, 3, 'Pack of 25 protective outer sleeves for album covers.', 'outer-sleeves.jpg', 80, 0, 'Clear'),
        ('Digital Audio Converter', 159.99, 3, 'Convert analog audio to digital with high fidelity.', 'dac-converter.jpg', 25, 0, 'Silver'),
        ('Record Clamp', 34.99, 3, 'Precision clamp for better vinyl playback stability.', 'record-clamp.jpg', 40, 0, 'Black'),
        ('Headphone Amplifier', 179.99, 3, 'Drive high-impedance headphones with clean power.', 'headphone-amp.jpg', 20, 0, 'Silver'),
        ('USB Audio Interface', 149.99, 3, 'Professional audio interface for recording and playback.', 'audio-interface.jpg', 18, 1, 'Red'),
        ('Cable Management Kit', 19.99, 3, 'Organize your audio cables with velcro ties and clips.', 'cable-kit.jpg', 60, 0, 'Black'),
        ('Acoustic Foam Panels', 69.99, 3, 'Set of 12 foam panels for room acoustic treatment.', 'foam-panels.jpg', 30, 0, 'Charcoal'),
        ('Music Stand', 39.99, 3, 'Adjustable music stand for sheet music and tablets.', 'music-stand.jpg', 25, 0, 'Black');

-- sample duplicates
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
VALUES  ('Audio-Technica AT-LP120XUSB Turntable', 379.99, 3, 'Professional direct drive turntable with USB and analog output.', 'turntable.jpg', 15, 0, 'Silver'),
        ('Audio-Technica AT-LP120XUSB Turntable', 379.99, 3, 'High-end turntable for professional DJs.', 'turntable.jpg', 15, 0, 'Silver'),
        ('Vinyl Record Storage Crate', 29.99, 3, 'Classic wooden crate for LP storage.', 'record-crate.jpg', 50, 1, 'Brown');

-- extra catalog additions
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
VALUES  ('SZA - SOS Vinyl', 35.99, 1, 'A double LP that moves from R&B ballads to pop and hip-hop, including Good Days.',
            'sza-sos-vinyl.jpg', 22, 1, 'R&B'),
        ('SZA - Ctrl Vinyl', 32.99, 1, 'Intimate vocals and understated production give this R&B album room to breathe.',
            'sza-ctrl-vinyl.jpg', 16, 0, 'R&B'),
        ('Summer Walker - Over It Vinyl', 28.99, 1, 'Late-night R&B with soft guitar, spare beats, and candid songwriting.',
            'summer-walker-over-it-vinyl.jpg', 15, 1, 'R&B'),
        ('Faye Webster - Atlanta Millionaires Club Vinyl', 27.99, 1, 'Laid-back indie pop with pedal steel and a touch of soul.',
            'faye-webster-atlanta-millionaires-club-vinyl.jpg', 12, 0, 'Indie Pop'),
        ('Drake - Take Care Vinyl', 34.99, 1, 'A double LP built around moody rap, slow R&B, and guest features.',
            'drake-take-care-vinyl.jpg', 18, 1, 'Hip-Hop'),
        ('The Smashing Pumpkins - Siamese Dream Vinyl', 49.99, 1, 'A double LP of layered guitars, heavy riffs, and quieter acoustic passages.',
            'smashing-pumpkins-siamese-dream-vinyl.jpg', 8, 0, 'Alternative Rock'),
        ('Lana Del Rey - Born to Die Vinyl', 29.99, 1, 'Orchestral pop and hip-hop drums give this record its cinematic sound.',
            'lana-del-rey-born-to-die-vinyl.jpg', 20, 1, 'Alternative Pop'),
        ('Tyler, the Creator - Flower Boy Vinyl', 32.99, 1, 'Soulful chords and bright arrangements frame a more reflective rap record.',
            'tyler-flower-boy-vinyl.jpg', 17, 1, 'Hip-Hop'),
        ('Tyler, the Creator - Call Me If You Get Lost Vinyl', 29.99, 1,
            'A double LP with brisk verses, soul samples, and DJ Drama''s mixtape-style hosting.',
            'tyler-call-me-if-you-get-lost-vinyl.jpg', 14, 0, 'Hip-Hop'),
        ('Clairo - Charm Vinyl', 34.99, 1, 'Warm keys and soft grooves give these indie pop songs a live-band feel.',
            'clairo-charm-vinyl.jpg', 19, 1, 'Indie Pop'),
        ('The Neighbourhood - I Love You. Vinyl', 39.99, 1,
            'A double LP of atmospheric alternative rock, including Sweater Weather.',
            'the-neighbourhood-i-love-you-vinyl.jpg', 13, 0, 'Alternative Rock'),
        ('The Marías - Superclean Vol. I & II Vinyl', 29.99, 1,
            'Both Superclean EPs on one LP, with hazy guitars and vocals in English and Spanish.',
            'the-marias-superclean-vinyl.jpg', 17, 1, 'Indie Pop'),
        ('Laufey - Bewitched Vinyl', 29.99, 1, 'Jazz-pop with strings, bossa nova rhythms, and intimate vocals.',
            'laufey-bewitched-vinyl.jpg', 16, 1, 'Jazz'),
        ('Clairo - Immunity Vinyl', 29.99, 1,
            'Clairo''s debut pairs intimate vocals with soft guitars and understated beats.',
            'clairo-immunity-vinyl.jpg', 13, 0, 'Indie Pop'),
        ('PinkPantheress - Heaven Knows Vinyl', 27.99, 1,
            'Light vocals over quick garage rhythms and glossy dance-pop production.',
            'pinkpantheress-heaven-knows-vinyl.jpg', 14, 0, 'Dance Pop'),
        ('Nicki Minaj - Pink Friday Vinyl (2LP)', 36.99, 1,
            'The 10th-anniversary double LP of her debut, spanning punchy rap and melodic pop.',
            'nicki-minaj-pink-friday-vinyl.jpg', 12, 1, 'Hip-Hop');

-- add shopping cart items
INSERT INTO shopping_cart (user_id, product_id, quantity)
VALUES  (3, 8, 1),
        (3, 10, 1);