SET NAMES utf8mb4;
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
    address VARCHAR(200) NOT NULL,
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

-- songs on each vinyl record and CD
CREATE TABLE album_tracks (
    album_track_id INT NOT NULL AUTO_INCREMENT,
    product_id INT NOT NULL,
    track_number INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    duration_seconds INT NOT NULL,
    preview_url VARCHAR(500),
    PRIMARY KEY (album_track_id),
    UNIQUE KEY uq_track_product_number (product_id, track_number),
    -- deleting a product also deletes its songs
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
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

-- more albums
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
VALUES  ('TV Girl - Who Really Cares Vinyl', 29.99, 1, 'Sample-heavy indie pop with deadpan vocals, including Not Allowed and Cigarettes Out the Window.', 'tv-girl-who-really-cares-vinyl.jpg', 15, 0, 'Indie Pop'),
        ('The Marías - Submarine Vinyl', 31.99, 1, 'The band''s second album of hushed dream pop, with vocals in English and Spanish, including No One Noticed.', 'the-marias-submarine-vinyl.jpg', 22, 0, 'Indie Pop'),
        ('Lorde - Pure Heroine Vinyl', 28.99, 1, 'Lorde''s debut: spare, bass-heavy pop about growing up in the suburbs, including Royals and Team.', 'lorde-pure-heroine-vinyl.jpg', 29, 0, 'Pop'),
        ('Faye Webster - I Know I''m Funny haha Vinyl', 32.99, 1, 'Relaxed indie pop with pedal steel and dry humor, including In a Good Way and Cheers.', 'faye-webster-i-know-im-funny-haha-vinyl.jpg', 13, 0, 'Indie Pop'),
        ('beabadoobee - Loveworm Vinyl', 27.99, 1, 'A 2019 EP of warm, fuzzy guitar pop from her bedroom-pop days.', 'beabadoobee-loveworm-vinyl.jpg', 20, 0, 'Indie Pop'),
        ('Yo La Tengo - And Then Nothing Turned Itself Inside-Out Vinyl', 36.99, 1, 'Quiet, late-night indie rock with hushed vocals and long, drifting songs.', 'yo-la-tengo-and-then-nothing-turned-itself-inside-out-vinyl.jpg', 27, 0, 'Alternative'),
        ('Cigarettes After Sex - Cigarettes After Sex Vinyl', 31.99, 1, 'The band''s debut: slow, reverb-soaked dream pop, including Apocalypse and K.', 'cigarettes-after-sex-cigarettes-after-sex-vinyl.jpg', 11, 0, 'Alternative'),
        ('Ariana Grande - thank u, next Vinyl', 28.99, 1, 'Candid pop and R&B, including the title track and 7 rings.', 'ariana-grande-thank-u-next-vinyl.jpg', 18, 0, 'Pop'),
        ('Kali Uchis - Isolation Vinyl', 32.99, 1, 'Her debut album, mixing soul, funk and pop, including After the Storm.', 'kali-uchis-isolation-vinyl.jpg', 25, 0, 'R&B'),
        ('Brent Faiyaz - Larger Than Life Vinyl', 27.99, 1, 'Hazy, low-key R&B released in 2023.', 'brent-faiyaz-larger-than-life-vinyl.jpg', 9, 0, 'R&B'),
        ('Ravyn Lenae - Bird''s Eye Vinyl', 29.99, 1, 'Her second album of bright, warm R&B and pop, including Love Me Not.', 'ravyn-lenae-birds-eye-vinyl.jpg', 16, 0, 'R&B'),
        ('Blood Orange - Negro Swan Vinyl', 31.99, 1, 'Dev Hynes blends R&B, soul and spoken word on a record about identity and belonging.', 'blood-orange-negro-swan-vinyl.jpg', 23, 0, 'R&B'),
        ('Elliott Smith - Either/Or Vinyl', 28.99, 1, 'Close, quiet songwriting from 1997, including Between the Bars and Say Yes.', 'elliott-smith-either-or-vinyl.jpg', 30, 0, 'Alternative'),
        ('Solange - True Vinyl', 32.99, 1, 'A short 2012 set of 1980s-style pop and R&B made with Dev Hynes, including Losing You.', 'solange-true-vinyl.jpg', 14, 0, 'R&B'),
        ('Ryan Beatty - Boy in Jeans Vinyl', 27.99, 1, 'His debut album of soft, sun-faded pop and R&B.', 'ryan-beatty-boy-in-jeans-vinyl.jpg', 21, 0, 'Pop'),
        ('Steve Lacy - Apollo XXI Vinyl', 29.99, 1, 'His first solo album: loose, guitar-led funk and R&B.', 'steve-lacy-apollo-xxi-vinyl.jpg', 28, 0, 'R&B'),
        ('The Cranberries - Everybody Else Is Doing It, So Why Can''t We? Vinyl', 31.99, 1, 'The band''s debut, with chiming guitars and Dolores O''Riordan''s voice on Dreams and Linger.', 'the-cranberries-everybody-else-is-doing-it-so-why-cant-we-vinyl.jpg', 12, 0, 'Alternative'),
        ('88rising - Head In The Clouds II Vinyl', 36.99, 1, 'A 2019 collection of pop, R&B and rap from the artists of 88rising.', '88rising-head-in-the-clouds-ii-vinyl.jpg', 19, 0, 'Pop'),
        ('The Cardigans - First Band On The Moon Vinyl', 32.99, 1, 'Sweet-sounding Swedish pop with a sharp edge, including Lovefool.', 'the-cardigans-first-band-on-the-moon-vinyl.jpg', 26, 0, 'Alternative'),
        ('Lana Del Rey - Ultraviolence Vinyl', 27.99, 1, 'Slow, guitar-heavy pop produced largely by Dan Auerbach, including West Coast.', 'lana-del-rey-ultraviolence-vinyl.jpg', 10, 0, 'Alternative Pop'),
        ('Ariana Grande - eternal sunshine Vinyl', 29.99, 1, 'Sleek pop and R&B about a breakup, including we can''t be friends.', 'ariana-grande-eternal-sunshine-vinyl.jpg', 17, 0, 'Pop'),
        ('Her''s - Invitation to Her''s Vinyl', 31.99, 1, 'The Liverpool duo''s debut album of shimmering, melodic indie pop.', 'hers-invitation-to-hers-vinyl.jpg', 24, 0, 'Indie Pop'),
        ('Beach House - Depression Cherry Vinyl', 28.99, 1, 'Dream pop built on slow keyboards and slide guitar, including Space Song.', 'beach-house-depression-cherry-vinyl.jpg', 8, 0, 'Alternative'),
        ('Kali Uchis - Red Moon In Venus Vinyl', 32.99, 1, 'Lush, romantic R&B and soul, including Moonlight.', 'kali-uchis-red-moon-in-venus-vinyl.jpg', 15, 0, 'R&B'),
        ('Lana Del Rey - Did you know that there''s a tunnel under Ocean Blvd Vinyl', 36.99, 1, 'A long, reflective set of piano ballads and hazy pop, including A&W.', 'lana-del-rey-did-you-know-that-theres-a-tunnel-under-ocean-blvd-vinyl.jpg', 22, 0, 'Alternative Pop'),
        ('Jhené Aiko - Sail Out Vinyl', 29.99, 1, 'A 2013 EP of soft, airy R&B, including The Worst.', 'jhene-aiko-sail-out-vinyl.jpg', 29, 0, 'R&B'),
        ('Drake - Nothing Was The Same Vinyl', 31.99, 1, 'Moody rap and R&B, including Started from the Bottom and Hold On, We''re Going Home.', 'drake-nothing-was-the-same-vinyl.jpg', 13, 0, 'Hip-Hop'),
        ('Cuco - Para Mi Vinyl', 28.99, 1, 'His debut album of dreamy bedroom pop, sung in English and Spanish.', 'cuco-para-mi-vinyl.jpg', 20, 0, 'Indie Pop'),
        ('Mac Ayres - Drive Slow Vinyl', 32.99, 1, 'A 2017 EP of mellow, jazz-tinged soul.', 'mac-ayres-drive-slow-vinyl.jpg', 27, 0, 'R&B'),
        ('BROCKHAMPTON - SATURATION III Vinyl', 27.99, 1, 'The last of the group''s 2017 trilogy: restless, playful hip-hop, including Boogie.', 'brockhampton-saturation-iii-vinyl.jpg', 11, 0, 'Hip-Hop'),
        ('The Internet - Hive Mind Vinyl', 29.99, 1, 'Laid-back funk and R&B, with the band members sharing the spotlight.', 'the-internet-hive-mind-vinyl.jpg', 18, 0, 'R&B'),
        ('Omar Apollo - Apolonio Vinyl', 31.99, 1, 'Funk, soul and guitar pop in English and Spanish.', 'omar-apollo-apolonio-vinyl.jpg', 25, 0, 'R&B'),
        ('Childish Gambino - Camp Vinyl', 36.99, 1, 'His first studio album: wordy, personal rap with big string arrangements, including Heartbeat.', 'childish-gambino-camp-vinyl.jpg', 9, 0, 'Hip-Hop'),
        ('Mac DeMarco - 2 Vinyl', 32.99, 1, 'Easygoing, woozy guitar pop, including Ode to Viceroy and My Kind of Woman.', 'mac-demarco-2-vinyl.jpg', 16, 0, 'Alternative'),
        ('Malcolm Todd - Sweet Boy Vinyl', 27.99, 1, 'Loose, catchy guitar pop and R&B.', 'malcolm-todd-sweet-boy-vinyl.jpg', 23, 0, 'Indie Pop'),
        ('Paramore - Paramore Vinyl', 29.99, 1, 'The band''s fourth album of bright pop rock, including Still Into You and Ain''t It Fun.', 'paramore-paramore-vinyl.jpg', 30, 0, 'Rock'),
        ('Arctic Monkeys - Favourite Worst Nightmare Vinyl', 31.99, 1, 'Their second album of fast, tight indie rock, including Fluorescent Adolescent and 505.', 'arctic-monkeys-favourite-worst-nightmare-vinyl.jpg', 14, 0, 'Rock'),
        ('A$AP Rocky - LONG.LIVE.A$AP Vinyl', 28.99, 1, 'His first studio album of hazy, bass-heavy rap, including Goldie.', 'asap-rocky-long-live-asap-vinyl.jpg', 21, 0, 'Hip-Hop'),
        ('beabadoobee - Beatopia Vinyl', 32.99, 1, 'Her second album of dreamy indie rock and pop, named for a world she imagined as a child.', 'beabadoobee-beatopia-vinyl.jpg', 28, 0, 'Alternative'),
        ('The Smiths - The Queen Is Dead Vinyl', 36.99, 1, 'Witty 1986 indie rock, including There Is a Light That Never Goes Out.', 'the-smiths-the-queen-is-dead-vinyl.jpg', 12, 0, 'Alternative'),
        ('Bryson Tiller - A N N I V E R S A R Y Vinyl', 29.99, 1, 'Smooth R&B made to mark five years since his debut, Trapsoul.', 'bryson-tiller-a-n-n-i-v-e-r-s-a-r-y-vinyl.jpg', 19, 0, 'R&B'),
        ('The Weeknd - Starboy Vinyl', 31.99, 1, 'Dark, glossy pop and R&B, including Starboy and I Feel It Coming.', 'the-weeknd-starboy-vinyl.jpg', 26, 0, 'R&B'),
        ('Melanie Martinez - Cry Baby Vinyl', 28.99, 1, 'Her debut: pop with a storybook theme and a darker side, including Pity Party.', 'melanie-martinez-cry-baby-vinyl.jpg', 10, 0, 'Pop'),
        ('Justin Bieber - Believe Vinyl', 32.99, 1, 'Dance-pop and R&B from 2012, including Boyfriend.', 'justin-bieber-believe-vinyl.jpg', 17, 0, 'Pop'),
        ('The Kooks - Inside In / Inside Out Vinyl', 27.99, 1, 'The band''s debut of breezy British guitar pop, including Naive.', 'the-kooks-inside-in-inside-out-vinyl.jpg', 24, 0, 'Rock'),
        ('Drake - If You''re Reading This It''s Too Late Vinyl', 29.99, 1, 'A 2015 mixtape of cold, spare rap, including Know Yourself.', 'drake-if-youre-reading-this-its-too-late-vinyl.jpg', 8, 0, 'Hip-Hop'),
        ('Mac Miller - Circles Vinyl', 36.99, 1, 'A gentle, reflective album finished with Jon Brion after Miller''s death, including Good News.', 'mac-miller-circles-vinyl.jpg', 15, 0, 'Hip-Hop'),
        ('Alex G - Trick Vinyl', 28.99, 1, 'Early lo-fi indie rock recorded at home.', 'alex-g-trick-vinyl.jpg', 22, 0, 'Alternative'),
        ('N.E.R.D - In Search Of... Vinyl', 36.99, 1, 'The debut from Pharrell Williams, Chad Hugo and Shay Haley, mixing rock, funk and hip-hop.', 'n-e-r-d-in-search-of-vinyl.jpg', 29, 0, 'Alternative'),
        ('Tears For Fears - Songs From The Big Chair Vinyl', 27.99, 1, 'Big 1980s pop rock, including Shout and Everybody Wants to Rule the World.', 'tears-for-fears-songs-from-the-big-chair-vinyl.jpg', 13, 0, 'Rock'),
        ('Ariana Grande - Sweetener Vinyl', 36.99, 1, 'Airy pop and R&B, including No Tears Left to Cry and God Is a Woman.', 'ariana-grande-sweetener-vinyl.jpg', 20, 0, 'Pop'),
        ('Mariah the Scientist - RY RY WORLD Vinyl', 31.99, 1, 'Candid, moody R&B from the Atlanta singer.', 'mariah-the-scientist-ry-ry-world-vinyl.jpg', 27, 0, 'R&B'),
        ('The Smashing Pumpkins - The Aeroplane Flies High Vinyl', 36.99, 1, 'The singles and B-sides from the Mellon Collie and the Infinite Sadness era.', 'the-smashing-pumpkins-the-aeroplane-flies-high-vinyl.jpg', 11, 0, 'Alternative Rock'),
        ('Doja Cat - Vie Vinyl', 32.99, 1, 'Her 2025 album of glossy, 1980s-inspired pop and rap, including Jealous Type.', 'doja-cat-vie-vinyl.jpg', 18, 0, 'Pop'),
        ('Imogen Heap - Speak for Yourself Vinyl', 27.99, 1, 'Layered electronic pop, including Hide and Seek.', 'imogen-heap-speak-for-yourself-vinyl.jpg', 25, 0, 'Electronic'),
        ('Aaliyah - Age Ain''t Nothing But A Number Vinyl', 29.99, 1, 'Her debut album of smooth 1990s R&B, including Back & Forth.', 'aaliyah-age-aint-nothing-but-a-number-vinyl.jpg', 9, 0, 'R&B'),
        ('KAYTRANADA - TIMELESS Vinyl', 31.99, 1, 'Dance and R&B grooves with a long list of guest singers.', 'kaytranada-timeless-vinyl.jpg', 16, 0, 'Electronic'),
        ('Kanye West - Late Registration Vinyl', 36.99, 1, 'Soul samples and orchestral touches, including Gold Digger and Touch the Sky.', 'kanye-west-late-registration-vinyl.jpg', 23, 0, 'Hip-Hop'),
        ('Men I Trust - Equus Caballus Vinyl', 32.99, 1, 'Soft, unhurried indie pop from the Quebec band.', 'men-i-trust-equus-caballus-vinyl.jpg', 30, 0, 'Indie Pop'),
        ('Odd Future - 12 Odd Future Songs Vinyl', 27.99, 1, 'A compilation of songs from the Los Angeles rap collective.', 'odd-future-12-odd-future-songs-vinyl.jpg', 14, 0, 'Hip-Hop'),
        ('Thundercat - Drunk Vinyl', 29.99, 1, 'Nimble bass, funk and soft rock with a sense of humor, including Them Changes.', 'thundercat-drunk-vinyl.jpg', 21, 0, 'R&B'),
        ('Tyler, The Creator - Goblin Vinyl', 31.99, 1, 'His first studio album of raw, dark hip-hop, including Yonkers.', 'tyler-the-creator-goblin-vinyl.jpg', 28, 0, 'Hip-Hop'),
        ('The 1975 - The 1975 Vinyl', 28.99, 1, 'The band''s debut of bright, 1980s-tinged pop rock, including Chocolate and Sex.', 'the-1975-the-1975-vinyl.jpg', 12, 0, 'Rock'),
        ('The Apples In Stereo - Her Wallpaper Reverie Vinyl', 32.99, 1, 'A short 1999 record of psychedelic indie pop.', 'the-apples-in-stereo-her-wallpaper-reverie-vinyl.jpg', 19, 0, 'Alternative'),
        ('Eyedress - Let''s Skip to the Wedding Vinyl', 27.99, 1, 'Hazy lo-fi indie pop and rock, including Jealous.', 'eyedress-lets-skip-to-the-wedding-vinyl.jpg', 26, 0, 'Alternative'),
        ('Childish Gambino - Because the Internet Vinyl', 36.99, 1, 'His second studio album of restless rap and R&B, including 3005.', 'childish-gambino-because-the-internet-vinyl.jpg', 10, 0, 'Hip-Hop'),
        ('MGMT - Oracular Spectacular Vinyl', 31.99, 1, 'Colorful psychedelic pop, including Time to Pretend, Electric Feel and Kids.', 'mgmt-oracular-spectacular-vinyl.jpg', 17, 0, 'Alternative');

-- add shopping cart items
INSERT INTO shopping_cart (user_id, product_id, quantity)
VALUES  (3, 8, 1),
        (3, 10, 1);

/* INSERT Album Tracks */
-- Songs for every vinyl record and CD, found by album name so the product ids always match.
-- Titles, lengths and 30-second preview links come from the iTunes Search API.
SET @album = (SELECT product_id FROM products WHERE name = 'The Beatles - Abbey Road Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Come Together', 260, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/97/b5/e4/97b5e459-d7e7-9806-2a87-96a760eca8ea/mzaf_16460868857902969803.plus.aac.p.m4a'),
        (@album, 2, 'Something', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/55/7f/fe/557ffe43-d824-a8a0-5103-3c7dd14f3cb6/mzaf_7875382923244631250.plus.aac.p.m4a'),
        (@album, 3, 'Maxwell''s Silver Hammer', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/50/eb/3d/50eb3d46-f4c7-1d5c-de44-0afa5f2a6412/mzaf_5811039510386245014.plus.aac.p.m4a'),
        (@album, 4, 'Oh! Darling', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b3/f1/e2/b3f1e21d-bd25-8651-5c76-86e7cdd9477c/mzaf_6540308084326367590.plus.aac.p.m4a'),
        (@album, 5, 'Octopus''s Garden', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c3/ad/c6/c3adc69e-3f5f-1b48-a976-968646de1a38/mzaf_17540787884956133736.plus.aac.p.m4a'),
        (@album, 6, 'I Want You (She''s So Heavy)', 467, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cf/75/f5/cf75f550-6a92-a71d-d7b7-982353eebfab/mzaf_11197924861025522154.plus.aac.p.m4a'),
        (@album, 7, 'Here Comes the Sun', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/59/a4/e5/59a4e513-0f03-a024-9df2-b2e3c2e7113a/mzaf_14197174444155795121.plus.aac.p.m4a'),
        (@album, 8, 'Because', 166, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f8/98/5a/f8985a90-9730-8ef3-9055-0e4b5a703588/mzaf_17718906172543866962.plus.aac.p.m4a'),
        (@album, 9, 'You Never Give Me Your Money', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/33/f7/20/33f720ce-153d-e875-0152-ed8acfb19091/mzaf_3089545544883907838.plus.aac.p.m4a'),
        (@album, 10, 'Sun King', 146, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4b/8b/09/4b8b0929-04f7-b1ad-8b3a-c310adfc8b61/mzaf_12248504497038264564.plus.aac.p.m4a'),
        (@album, 11, 'Mean Mr. Mustard', 66, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/aa/b9/89/aab98977-628b-cd1a-2476-f9711e032522/mzaf_3219485397259380191.plus.aac.p.m4a'),
        (@album, 12, 'Polythene Pam', 73, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/06/e7/c8/06e7c8f8-626b-6d22-61cf-8cb6a820a952/mzaf_13432230441124752852.plus.aac.p.m4a'),
        (@album, 13, 'She Came In Through the Bathroom Window', 119, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1c/7d/78/1c7d7860-2143-a1f1-52b2-a58dfceb20b4/mzaf_18115840505977285360.plus.aac.p.m4a'),
        (@album, 14, 'Golden Slumbers', 91, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/62/03/e1/6203e1f0-3884-e99d-532e-933a104d0ab5/mzaf_18155091852386725526.plus.aac.p.m4a'),
        (@album, 15, 'Carry That Weight', 96, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/81/20/a5/8120a5f2-cbe2-80f8-44f2-34211a0760b0/mzaf_6826182279786823151.plus.aac.p.m4a'),
        (@album, 16, 'The End', 142, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/53/be/ee/53beee30-6ad0-17df-a0aa-982a750ed9c9/mzaf_7247084361358546149.plus.aac.p.m4a'),
        (@album, 17, 'Her Majesty', 25, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/87/51/66/87516639-173d-98a4-d5fd-ba1250a8d273/mzaf_9361950334601807674.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Pink Floyd - Atom Heart Mother Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Atom Heart Mother', 1422, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d1/78/ce/d178ceb5-a9b3-f236-7356-d41a380ec506/mzaf_7079651836969887744.plus.aac.p.m4a'),
        (@album, 2, 'If', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1d/4d/a2/1d4da265-29e4-c071-86cb-2604edf6c55b/mzaf_15784205014351049520.plus.aac.p.m4a'),
        (@album, 3, 'Summer ''68', 328, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/56/33/51/56335136-1941-51e7-9b02-26c5a61b7b14/mzaf_15550080706636102507.plus.aac.p.m4a'),
        (@album, 4, 'Fat Old Sun', 324, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/26/08/c4/2608c4b7-0964-aff8-e73a-6da69d13917f/mzaf_2733726452398628921.plus.aac.p.m4a'),
        (@album, 5, 'Alan''s Psychedelic Breakfast', 780, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6e/0d/c3/6e0dc330-bb0b-5be9-7222-c622f1cda65f/mzaf_7677011415001069811.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Led Zeppelin - Led Zeppelin IV Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Black Dog', 295, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/96/53/e6/9653e686-47ae-8595-25af-85cccd820378/mzaf_68244809129836321.plus.aac.p.m4a'),
        (@album, 2, 'Rock and Roll', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b4/3d/34/b43d3430-59c8-92e1-8c2c-fcecba560399/mzaf_4740108245528485571.plus.aac.p.m4a'),
        (@album, 3, 'The Battle of Evermore', 352, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bb/33/f5/bb33f502-80ba-d30f-c98c-be12a8f84915/mzaf_4614409928061981144.plus.aac.p.m4a'),
        (@album, 4, 'Stairway to Heaven', 483, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a2/e9/c8/a2e9c8fb-e282-9e9d-b5f9-d44fadb07e1e/mzaf_13939222705716798166.plus.aac.p.m4a'),
        (@album, 5, 'Misty Mountain Hop', 279, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/77/41/a7/7741a7e0-dcfd-e503-0f3b-3f4633f62900/mzaf_3098321746799069069.plus.aac.p.m4a'),
        (@album, 6, 'Four Sticks', 285, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/3d/d6/083dd6f9-4600-9117-61e3-2fc3c35d0ad2/mzaf_17712175067949934668.plus.aac.p.m4a'),
        (@album, 7, 'Going to California', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/aa/18/2a/aa182a19-32ff-2be4-6a26-4295572abbda/mzaf_5206693928024679946.plus.aac.p.m4a'),
        (@album, 8, 'When the Levee Breaks', 429, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/36/f6/4c/36f64ce4-774b-6b20-64b4-1bbae290b301/mzaf_8305817511144618937.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Miles Davis - Kind of Blue Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'So What', 548, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/54/e8/0a/54e80a8b-1d60-6b59-e908-6fd65c4ff783/mzaf_2469862574651846302.plus.aac.p.m4a'),
        (@album, 2, 'Freddie Freeloader', 588, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/a1/16/47a116d0-40e5-a1ed-6a52-d8af1e21deb0/mzaf_8345337894870074911.plus.aac.p.m4a'),
        (@album, 3, 'Blue In Green', 336, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/af/5d/60/af5d603d-d0db-c066-3fe6-54bb2b51bdfb/mzaf_1714770531795139058.plus.aac.p.m4a'),
        (@album, 4, 'All Blues', 693, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/68/fd/e6/68fde6cb-d822-989b-b355-66cf8f8a67a4/mzaf_15826989764965426693.plus.aac.p.m4a'),
        (@album, 5, 'Flamenco Sketches', 561, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f1/50/34/f15034d6-05e2-952c-3e86-f767c079c8bb/mzaf_6910963868402689544.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Fleetwood Mac - Rumours Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Second Hand News', 176, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4f/69/e6/4f69e68c-224c-39ce-e80c-6015940fb338/mzaf_8292619002307513028.plus.aac.p.m4a'),
        (@album, 2, 'Dreams', 258, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d4/37/e7/d437e72a-c41b-332c-f196-bee295a9d673/mzaf_11574904347171701919.plus.aac.p.m4a'),
        (@album, 3, 'Never Going Back Again', 134, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cc/40/a3/cc40a34c-abd6-9d92-0550-334961e8d97f/mzaf_3772783327912029759.plus.aac.p.m4a'),
        (@album, 4, 'Don''t Stop', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e4/ca/f0/e4caf07f-d12b-798a-8575-955769b944c8/mzaf_15645522731642409606.plus.aac.p.m4a'),
        (@album, 5, 'Go Your Own Way', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d1/37/68/d1376853-ec1e-cce0-4ac9-2e98fc9d9c51/mzaf_7672022765745493173.plus.aac.p.m4a'),
        (@album, 6, 'Songbird', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e2/e3/ed/e2e3edd6-396e-af02-2f25-a1d782a3c9ad/mzaf_17496093408504582747.plus.aac.p.m4a'),
        (@album, 7, 'The Chain', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9e/f8/31/9ef83126-c5cf-f526-c26d-0c25895e4d9b/mzaf_9883179573566934970.plus.aac.p.m4a'),
        (@album, 8, 'You Make Loving Fun', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cb/f1/5e/cbf15e46-6ec5-3ece-c618-cc89cf782d81/mzaf_16883027089202369242.plus.aac.p.m4a'),
        (@album, 9, 'I Don''t Want to Know', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fc/25/17/fc2517ca-af33-0270-ec21-38f9e337716c/mzaf_12026291331578309195.plus.aac.p.m4a'),
        (@album, 10, 'Oh Daddy', 236, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/19/ef/b6/19efb6a6-7ae2-a223-f94d-926a96972b61/mzaf_4427680510731131816.plus.aac.p.m4a'),
        (@album, 11, 'Gold Dust Woman', 296, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/66/53/04/6653043a-1f8f-24c0-5b34-d0ecc585a290/mzaf_16896501534090061915.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Simon & Garfunkel - Bookends Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Bookends Theme', 33, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b7/e5/cb/b7e5cb4e-e12d-5be2-1cf3-f4129bdf1375/mzaf_17949278104572246045.plus.aac.p.m4a'),
        (@album, 2, 'Save the Life of My Child', 169, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/83/92/ba/8392bafb-288b-3df2-cabd-3f838fd8da6d/mzaf_7985236260293847424.plus.aac.p.m4a'),
        (@album, 3, 'America', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b9/8f/f7/b98ff72a-a075-4110-0477-3734863a56ee/mzaf_8876939635675186117.plus.aac.p.m4a'),
        (@album, 4, 'Overs', 140, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/58/22/a5/5822a5e1-613f-bff3-0271-6b3731df9cc4/mzaf_2600075683928766750.plus.aac.p.m4a'),
        (@album, 5, 'Voices of Old People', 127, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/51/98/4d/51984dbd-9e73-4131-cc12-3e127fceaad6/mzaf_4000939059540775460.plus.aac.p.m4a'),
        (@album, 6, 'Old Friends', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/05/a2/80/05a28045-1baa-066c-3fa6-de8041259a13/mzaf_13145043981830654716.plus.aac.p.m4a'),
        (@album, 7, 'Bookends Theme', 83, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ea/87/ee/ea87eebf-bb0b-acf6-36b4-d8a4c4d35136/mzaf_10641827202472947538.plus.aac.p.m4a'),
        (@album, 8, 'Fakin'' It', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/19/5c/3b/195c3bee-6ff3-a3ba-7aed-a947e0dccd3c/mzaf_15255235485495685220.plus.aac.p.m4a'),
        (@album, 9, 'Punky''s Dilemma', 137, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ac/5a/e8/ac5ae888-db7f-c91e-c0d8-599c5b4e62a9/mzaf_13533099113517284425.plus.aac.p.m4a'),
        (@album, 10, 'Mrs. Robinson', 247, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dc/34/a1/dc34a184-84c0-fc47-712a-bb1ac83dec72/mzaf_4775604353249705315.plus.aac.p.m4a'),
        (@album, 11, 'A Hazy Shade of Winter', 137, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e9/8c/67/e98c676e-8884-7cce-d4cf-7fdfc4cf3f38/mzaf_1865612353382093103.plus.aac.p.m4a'),
        (@album, 12, 'At the Zoo', 142, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bd/e1/46/bde14662-4968-8e61-0d15-ef275aa1b960/mzaf_13301760304485658306.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Queen - A Night at the Opera Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Death On Two Legs (Dedicated To...)', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5e/28/20/5e28200b-038e-0103-74e4-d42b830f63be/mzaf_9707247292846353614.plus.aac.p.m4a'),
        (@album, 2, 'Lazing On A Sunday Afternoon', 67, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/21/ce/a6/21cea627-93b0-2ea8-0fdc-da741c2daf5d/mzaf_16670840482155527016.plus.aac.p.m4a'),
        (@album, 3, 'I''m In Love With My Car', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ce/c3/28/cec328be-123e-4676-0b56-979da8b0607a/mzaf_2487985145306024596.plus.aac.p.m4a'),
        (@album, 4, 'You''re My Best Friend', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/46/ea/ba/46eabae0-f3c5-4922-ff11-98d74071b883/mzaf_3268199874735136391.plus.aac.p.m4a'),
        (@album, 5, '''39', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/52/e0/74/52e074b4-2e24-e215-a91a-dffb863cad13/mzaf_12226798629381086838.plus.aac.p.m4a'),
        (@album, 6, 'Sweet Lady', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/04/97/22/0497229c-6919-778e-2180-c4f069a10c76/mzaf_18144816650663438250.plus.aac.p.m4a'),
        (@album, 7, 'Seaside Rendezvous', 140, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7b/21/ec/7b21ec89-d918-0fab-cb5f-12fbedcde743/mzaf_15290382995348942150.plus.aac.p.m4a'),
        (@album, 8, 'The Prophet''s Song', 501, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a2/49/fe/a249fe5a-b7bb-c3f2-41f1-7790c9e20c8b/mzaf_12400665953356831155.plus.aac.p.m4a'),
        (@album, 9, 'Love Of My Life', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6f/c7/a3/6fc7a31c-7a1e-41a8-1548-af881c44d4ed/mzaf_13234219584251779565.plus.aac.p.m4a'),
        (@album, 10, 'Good Company', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/02/63/43/0263430c-6e0e-14a0-e906-cc752b3819b2/mzaf_12398372955988772681.plus.aac.p.m4a'),
        (@album, 11, 'Bohemian Rhapsody', 354, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bb/4e/34/bb4e34c4-4ab4-3e20-f540-ab21d4ffaeec/mzaf_4435862130650849095.plus.aac.p.m4a'),
        (@album, 12, 'God Save the Queen', 75, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ae/e1/d1/aee1d187-9432-c20d-ebac-e0253af31536/mzaf_6001383918450165862.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Johnny Cash - At Folsom Prison Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Folsom Prison Blues', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4c/e7/01/4ce7012c-b928-9108-1445-a1440fd4884d/mzaf_16955657130363935905.plus.aac.p.m4a'),
        (@album, 2, 'Dark As the Dungeon', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8c/b7/b9/8cb7b97d-663e-b4b6-dfb3-f0adce4693ed/mzaf_3840228010145209679.plus.aac.p.m4a'),
        (@album, 3, 'I Still Miss Someone', 97, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ac/04/8d/ac048d98-1133-ed55-4ef4-5d7c36fa826b/mzaf_5106970581147956326.plus.aac.p.m4a'),
        (@album, 4, 'Cocaine Blues', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/81/76/14/817614b0-5f63-ed7c-3ed9-f3935a9a21fb/mzaf_3405168870029403008.plus.aac.p.m4a'),
        (@album, 5, '25 Minutes to Go', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d2/32/16/d232161a-6f1a-7726-7ba5-88b65c5d7b3c/mzaf_6604436526010530489.plus.aac.p.m4a'),
        (@album, 6, 'Orange Blossom Special', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c7/53/9c/c7539cd6-a67b-101c-c14b-0481a5a1c3da/mzaf_6515406308094735346.plus.aac.p.m4a'),
        (@album, 7, 'The Long Black Veil', 239, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/13/5c/bc/135cbcb0-5180-f018-568f-174ccc05f821/mzaf_18359449924884653499.plus.aac.p.m4a'),
        (@album, 8, 'Send a Picture of Mother', 131, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f2/9d/71/f29d71b5-76a6-14d8-8db3-4c79ce95dd3b/mzaf_11897523586319479731.plus.aac.p.m4a'),
        (@album, 9, 'The Wall', 115, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e4/8e/4a/e48e4a11-f547-1bc1-2158-5f9c09ff1dc9/mzaf_6361322318906435412.plus.aac.p.m4a'),
        (@album, 10, 'Dirty Old Egg-Suckin'' Dog', 77, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c6/f0/6f/c6f06f4a-e36c-c8b2-d33d-3a22bc9f9d3a/mzaf_16426470352958219359.plus.aac.p.m4a'),
        (@album, 11, 'Flushed from the Bathroom of Your Heart', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c5/90/fe/c590feaf-24c5-287d-c2f0-15e5ab85faba/mzaf_14502660058837192230.plus.aac.p.m4a'),
        (@album, 12, 'Jackson', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/85/34/36/853436d8-a73d-05eb-8524-4bc1ccd4f095/mzaf_17292288824662325297.plus.aac.p.m4a'),
        (@album, 13, 'Give My Love to Rose', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/80/20/6b80209c-3d66-a378-9794-44af2ac3c88c/mzaf_2085598029589170322.plus.aac.p.m4a'),
        (@album, 14, 'I Got Stripes', 106, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1b/fa/31/1bfa31e0-a559-27c4-8cc6-1c433d00426c/mzaf_8161870750135116838.plus.aac.p.m4a'),
        (@album, 15, 'Green, Green Grass of Home', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/30/07/c9/3007c976-8dfb-dda8-3ae7-ff02962156a5/mzaf_15987998295680449307.plus.aac.p.m4a'),
        (@album, 16, 'Greystone Chapel', 345, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/34/22/6a/34226a53-6982-7ebb-eca2-1a1d7acdcf12/mzaf_4004075160776417290.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Stevie Wonder - Songs in the Key of Life Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Love''s In Need Of Love Today', 426, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/c0/93/04c09350-3863-1523-5245-1a194bcbe0b9/mzaf_8211596131451383932.plus.aac.p.m4a'),
        (@album, 2, 'Have A Talk With God', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/18/c5/5f18c588-a07d-8089-42a9-dae50039493a/mzaf_14594437120852595507.plus.aac.p.m4a'),
        (@album, 3, 'Village Ghetto Land', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e9/2e/7c/e92e7c78-a318-e385-0635-fc72669da9f7/mzaf_12051984311148231877.plus.aac.p.m4a'),
        (@album, 4, 'Contusion', 226, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/db/3b/f7/db3bf73d-4639-120d-378e-3c429b348dc9/mzaf_2710808880204525414.plus.aac.p.m4a'),
        (@album, 5, 'Sir Duke', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/be/11/3e/be113e68-9b5f-2c6f-ec5c-0dbc2722c5da/mzaf_9731911182236251623.plus.aac.p.m4a'),
        (@album, 6, 'I Wish', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e4/a7/05/e4a705ef-c250-a307-026c-97f3bd8cc5a0/mzaf_6004571109379811397.plus.aac.p.m4a'),
        (@album, 7, 'Knocks Me Off My Feet', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d4/c6/a7/d4c6a733-ef5f-abab-9151-674e4839e07c/mzaf_10640413149211362178.plus.aac.p.m4a'),
        (@album, 8, 'Pastime Paradise', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4b/41/92/4b419242-f462-7820-0f09-cde18df087eb/mzaf_15144799164482484749.plus.aac.p.m4a'),
        (@album, 9, 'Summer Soft', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/74/17/f2/7417f24b-411f-8b99-90cc-562396c69ac3/mzaf_5132721453870050437.plus.aac.p.m4a'),
        (@album, 10, 'Ordinary Pain', 383, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4a/b6/dd/4ab6ddc2-d028-fbed-e021-4d1452d1231e/mzaf_12237305309572528230.plus.aac.p.m4a'),
        (@album, 11, 'Isn''t She Lovely', 394, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ea/ae/51/eaae51ea-109e-d5eb-4b90-97d79eb8cf74/mzaf_13476697823449911538.plus.aac.p.m4a'),
        (@album, 12, 'Joy Inside My Tears', 390, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0d/e7/c0/0de7c087-5e73-b41a-2c44-ac312a016a07/mzaf_13128021855112155363.plus.aac.p.m4a'),
        (@album, 13, 'Black Man', 511, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d6/ab/af/d6abafa1-732c-59b4-77b3-1c7e6e2f2253/mzaf_5768643063006963532.plus.aac.p.m4a'),
        (@album, 14, 'Ngiculela-Es Una Historia-I Am Singing', 229, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b4/70/9a/b4709a91-aa36-5530-53f7-cacc2643a906/mzaf_1033801426960930638.plus.aac.p.m4a'),
        (@album, 15, 'If It''s Magic', 192, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/23/0c/18230c82-f6b0-8f34-7e49-533a1ec26102/mzaf_13486205570679934135.plus.aac.p.m4a'),
        (@album, 16, 'As', 428, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ef/c4/a7/efc4a7f3-b5ef-28ea-3f95-f3b173184f2b/mzaf_5259750974150418882.plus.aac.p.m4a'),
        (@album, 17, 'Another Star', 505, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/07/21/92/072192ed-4030-1e55-be68-42ed3ec18744/mzaf_7131217332101997165.plus.aac.p.m4a'),
        (@album, 18, 'Saturn', 294, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/89/30/32/89303235-e1fa-6e9c-1615-eddf0e3dd673/mzaf_17458671810356725995.plus.aac.p.m4a'),
        (@album, 19, 'Ebony Eyes', 250, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c0/c2/bf/c0c2bf7c-7b04-1040-c0e4-0045caf629cc/mzaf_8647466060469635400.plus.aac.p.m4a'),
        (@album, 20, 'All Day Sucker', 306, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2d/4c/ae/2d4cae1f-b4e5-68df-4b69-ced69b112978/mzaf_4025800211378137197.plus.aac.p.m4a'),
        (@album, 21, 'Easy Goin'' Evening (My Mama''s Call)', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/21/0c/fb/210cfbf6-26ae-44be-69fb-2124593fc84d/mzaf_11519281934121418811.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Animals - The Animals Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'House of the Rising Sun', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ae/9b/93/ae9b9361-78a6-243b-67ae-3e3cbb45de26/mzaf_713207122839919111.plus.aac.p.m4a'),
        (@album, 2, 'The Girl Can''t Help It', 143, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/49/38/5e/49385e83-06ea-777b-f120-f25e81401cb5/mzaf_16374933868809759597.plus.aac.p.m4a'),
        (@album, 3, 'Blue Feeling', 154, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/30/c0/e8/30c0e8b6-841c-78de-e133-3b5b113c5a27/mzaf_4126856622796772245.plus.aac.p.m4a'),
        (@album, 4, 'Baby Let Me Take You Home', 141, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/67/93/ff/6793ffd6-bab5-85ca-90e0-16d52b037735/mzaf_2243355750228131274.plus.aac.p.m4a'),
        (@album, 5, 'The Right Time', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/e1/93/94e193da-67b6-99c2-23e3-fd00582be202/mzaf_11460390635334839640.plus.aac.p.m4a'),
        (@album, 6, 'Talkin'' ''Bout You', 116, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8f/c0/7f/8fc07fad-d122-7ba1-77eb-919d05f21aef/mzaf_17613660860208136097.plus.aac.p.m4a'),
        (@album, 7, 'Around and Around', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/22/22/042222ff-c262-a1f8-0603-1b692c17aa2a/mzaf_12590188530631727604.plus.aac.p.m4a'),
        (@album, 8, 'I''m In Love', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/75/e8/3e/75e83e93-6403-cabf-b23c-f6bf018a9662/mzaf_11451994857117370374.plus.aac.p.m4a'),
        (@album, 9, 'Gonna Send You Back to Walker', 150, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/52/ea/f3/52eaf307-0f75-24ed-027a-ade8c48a3b70/mzaf_9980364377092469820.plus.aac.p.m4a'),
        (@album, 10, 'Memphis, Tennessee', 187, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9a/13/9a/9a139ab3-9879-e6de-66b8-2d6a0cc13bb1/mzaf_8044121380275212016.plus.aac.p.m4a'),
        (@album, 11, 'I''m Mad Again', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/87/67/71/876771bb-16b3-0441-631f-30d32ad1aef2/mzaf_5137341550179438787.plus.aac.p.m4a'),
        (@album, 12, 'I''ve Been Around', 99, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/93/10/0a/93100a00-b39a-1736-c2c1-f001b3fd4f09/mzaf_543318449555592823.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Radiohead - OK Computer Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Airbag', 288, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f1/ed/05/f1ed0562-876c-a84a-c4ff-70613135b818/mzaf_18061085714629562351.plus.aac.p.m4a'),
        (@album, 2, 'Paranoid Android', 387, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/67/6c/04/676c04b5-624a-6101-2d63-dc9c971e2a4e/mzaf_680078368934998544.plus.aac.p.m4a'),
        (@album, 3, 'Subterranean Homesick Alien', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/df/df/e2/dfdfe241-6d58-6a34-fc81-a453a5326761/mzaf_18084054940491833362.plus.aac.p.m4a'),
        (@album, 4, 'Exit Music (For a Film)', 267, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f9/12/e3/f912e3f3-41a6-28f7-251f-dffb260ff0a2/mzaf_563254257801619937.plus.aac.p.m4a'),
        (@album, 5, 'Let Down', 300, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cd/65/58/cd6558df-2ba2-6f8e-25a0-d2db94494f74/mzaf_5583409847288875892.plus.aac.p.m4a'),
        (@album, 6, 'Karma Police', 264, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/46/21/35/46213520-da4a-1806-0c59-5ca6ad008b4e/mzaf_5277404092043261430.plus.aac.p.m4a'),
        (@album, 7, 'Fitter Happier', 117, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/d3/e7/94d3e7b7-114d-eec6-c49f-dbfacda39f4d/mzaf_16212809807809660895.plus.aac.p.m4a'),
        (@album, 8, 'Electioneering', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c7/5d/c8/c75dc855-dd12-b6dd-2b7a-0803e0aac773/mzaf_7132161904352090350.plus.aac.p.m4a'),
        (@album, 9, 'Climbing Up the Walls', 285, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4b/fc/ec/4bfcec15-2b59-ac96-dfef-65938884e9f6/mzaf_4029879807839275652.plus.aac.p.m4a'),
        (@album, 10, 'No Surprises', 229, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f0/2a/fa/f02afaad-0a7f-9ceb-1236-55ef3d388061/mzaf_10063872040766906863.plus.aac.p.m4a'),
        (@album, 11, 'Lucky', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3e/b0/76/3eb076b1-25e9-5b07-dbf3-d654c2c902ba/mzaf_16629801581257486081.plus.aac.p.m4a'),
        (@album, 12, 'The Tourist', 327, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/84/2b/52842b8e-a190-3cfd-fc8a-863c67705ed7/mzaf_11101446159470150368.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Joni Mitchell - Hejira Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Coyote', 301, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5b/03/c3/5b03c31c-2aaf-162b-5864-b535d777f091/mzaf_16226421981339683251.plus.aac.p.m4a'),
        (@album, 2, 'Amelia', 362, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9a/3d/20/9a3d20ca-385e-44a9-47c6-6ac7d436a562/mzaf_3681491049806764627.plus.aac.p.m4a'),
        (@album, 3, 'Furry Sings the Blues', 308, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0d/08/6a/0d086a18-6d7b-4125-66ec-66a4177f1c36/mzaf_11724838425781164421.plus.aac.p.m4a'),
        (@album, 4, 'A Strange Boy', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/38/82/18/3882185a-a065-7a9b-7047-0eb30189646d/mzaf_4966270380787155942.plus.aac.p.m4a'),
        (@album, 5, 'Hejira', 402, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/37/5e/7c/375e7cc1-21df-b089-10ee-b3f7f4c03908/mzaf_11999793847407377280.plus.aac.p.m4a'),
        (@album, 6, 'Song for Sharon', 520, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ff/e9/44/ffe944e2-2023-54c3-59f6-a0426603849b/mzaf_10837184302341449002.plus.aac.p.m4a'),
        (@album, 7, 'Black Crow', 263, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/40/20/da/4020da06-39fb-16bc-f1a0-642eb6c0e820/mzaf_15670235909499259215.plus.aac.p.m4a'),
        (@album, 8, 'Blue Motel Room', 304, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b8/96/29/b896290d-d683-546f-eb9e-466cddd2729a/mzaf_5579230148550395010.plus.aac.p.m4a'),
        (@album, 9, 'Refuge of the Roads', 401, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8e/86/10/8e861056-71ef-da76-3148-6f33ccd5f881/mzaf_17644151596791448224.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Kendrick Lamar - DAMN. Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'BLOOD.', 118, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/78/4c/b8/784cb89d-504b-c0ed-06c9-283aeb2a5c15/mzaf_11389245269113098382.plus.aac.p.m4a'),
        (@album, 2, 'DNA.', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2f/9e/3f/2f9e3fae-1e5f-18df-c762-039e3cc13028/mzaf_8715454916909593560.plus.aac.p.m4a'),
        (@album, 3, 'YAH.', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d3/1d/e7/d31de772-8e48-04dc-3b64-2d622a7b0687/mzaf_15817607525452955465.plus.aac.p.m4a'),
        (@album, 4, 'ELEMENT.', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ef/e1/ae/efe1aef5-580d-e9bf-66c6-bbe09666b79c/mzaf_9190598522687891612.plus.aac.p.m4a'),
        (@album, 5, 'FEEL.', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/05/6c/fd/056cfdc3-6249-18e9-089e-caa96dc1e9d4/mzaf_16955642116095945915.plus.aac.p.m4a'),
        (@album, 6, 'LOYALTY. (FEAT. RIHANNA.)', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c7/6b/77/c76b776f-177b-ee76-fe02-7fb6c3430213/mzaf_914370182241799884.plus.aac.p.m4a'),
        (@album, 7, 'PRIDE.', 275, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a2/62/a5/a262a57e-b097-39ca-7bdf-ed1b48cf4b89/mzaf_14877025091424403949.plus.aac.p.m4a'),
        (@album, 8, 'HUMBLE.', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1f/2e/37/1f2e37be-bdd0-d770-6ea4-091011a6aade/mzaf_2360827885900940865.plus.aac.p.m4a'),
        (@album, 9, 'LUST.', 308, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/36/95/aa/3695aa04-9911-51d5-8795-dcab5e00bd35/mzaf_7119579264989507265.plus.aac.p.m4a'),
        (@album, 10, 'LOVE. (FEAT. ZACARI.)', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c2/d4/6e/c2d46e14-410d-ac9c-3b9f-86d7985b6d52/mzaf_11438991059017104342.plus.aac.p.m4a'),
        (@album, 11, 'XXX. (FEAT. U2.)', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b7/31/3a/b7313ae4-55ad-bb76-7728-b1cc80235ee5/mzaf_16292633710797845432.plus.aac.p.m4a'),
        (@album, 12, 'FEAR.', 461, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e8/0d/0f/e80d0f01-5c30-4e33-38e6-b7c9dc69ac58/mzaf_2592679999581592591.plus.aac.p.m4a'),
        (@album, 13, 'GOD.', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4a/4f/0e/4a4f0e8a-ade9-2241-5da2-851f378ef8d4/mzaf_17393957642115099531.plus.aac.p.m4a'),
        (@album, 14, 'DUCKWORTH.', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/95/6c/58/956c5816-ed0e-6042-89c5-195cdb943105/mzaf_5999594718415838985.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Miles Davis - Kind of Blue CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'So What', 548, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/54/e8/0a/54e80a8b-1d60-6b59-e908-6fd65c4ff783/mzaf_2469862574651846302.plus.aac.p.m4a'),
        (@album, 2, 'Freddie Freeloader', 588, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/a1/16/47a116d0-40e5-a1ed-6a52-d8af1e21deb0/mzaf_8345337894870074911.plus.aac.p.m4a'),
        (@album, 3, 'Blue In Green', 336, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/af/5d/60/af5d603d-d0db-c066-3fe6-54bb2b51bdfb/mzaf_1714770531795139058.plus.aac.p.m4a'),
        (@album, 4, 'All Blues', 693, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/68/fd/e6/68fde6cb-d822-989b-b355-66cf8f8a67a4/mzaf_15826989764965426693.plus.aac.p.m4a'),
        (@album, 5, 'Flamenco Sketches', 561, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f1/50/34/f15034d6-05e2-952c-3e86-f767c079c8bb/mzaf_6910963868402689544.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'AC/DC - Back in Black CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Hells Bells', 313, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4a/c3/2f/4ac32f48-a005-9e46-5052-399f9d94975b/mzaf_13248563403692727275.plus.aac.p.m4a'),
        (@album, 2, 'Shoot to Thrill', 318, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c1/fe/6c/c1fe6c5b-4167-f14f-2636-24654989bbd7/mzaf_1859727955076978451.plus.aac.p.m4a'),
        (@album, 3, 'What Do You Do for Money Honey', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8c/6b/1b/8c6b1bb8-3c97-40b3-830b-80e1c54e39d1/mzaf_14890322203611881400.plus.aac.p.m4a'),
        (@album, 4, 'Givin the Dog a Bone', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/76/5d/53/765d5378-303f-2a3c-8fa3-825b3263a109/mzaf_13299446396478158006.plus.aac.p.m4a'),
        (@album, 5, 'Let Me Put My Love Into You', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9f/81/16/9f8116f7-5fde-f34c-c23f-d39ab1b0ae5a/mzaf_9422960355913608352.plus.aac.p.m4a'),
        (@album, 6, 'Back In Black', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/08/2e/ac/082eac8c-1d0e-f72f-7b37-b8e037ff1579/mzaf_7587164327744022409.plus.aac.p.m4a'),
        (@album, 7, 'You Shook Me All Night Long', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/37/3a/f1/373af1af-20e2-cf85-ac54-13d99531667a/mzaf_14967856267404443580.plus.aac.p.m4a'),
        (@album, 8, 'Have a Drink On Me', 239, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/12/93/52/1293528d-9b43-83cb-8d15-a71b08bc53e5/mzaf_10458316358932689305.plus.aac.p.m4a'),
        (@album, 9, 'Shake a Leg', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b8/6f/c2/b86fc2bb-1104-c1f9-684d-2cb1031e4df9/mzaf_10667278254162479475.plus.aac.p.m4a'),
        (@album, 10, 'Rock and Roll Ain''t Noise Pollution', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0e/c3/b0/0ec3b0c0-1c48-7212-985a-9210b8ecbfe4/mzaf_1550262558612699179.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Cars - The Cars CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Good Times Roll', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dc/2f/79/dc2f7915-992c-5b2f-f4a0-481c76a9aa4a/mzaf_11279178950219693668.plus.aac.p.m4a'),
        (@album, 2, 'My Best Friend''s Girl', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/20/be/ef/20beef8e-9356-d032-322a-a46354d06d55/mzaf_17364529650479221277.plus.aac.p.m4a'),
        (@album, 3, 'Just What I Needed', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5e/ac/21/5eac217c-a751-75d2-7bb3-d1b03666bfa6/mzaf_6637647940603762639.plus.aac.p.m4a'),
        (@album, 4, 'I''m In Touch With Your World', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d8/be/27/d8be277a-9d8c-7546-b0bd-575fac4454f5/mzaf_10514766437407326473.plus.aac.p.m4a'),
        (@album, 5, 'Don''t Cha Stop', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ee/83/8d/ee838de8-18b9-d11c-83b6-7a3dd93bb3df/mzaf_5330995020802483390.plus.aac.p.m4a'),
        (@album, 6, 'You''re All I''ve Got Tonight', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cc/b3/58/ccb358dd-2abd-f659-0af1-03eeb00534f0/mzaf_3863865157822712681.plus.aac.p.m4a'),
        (@album, 7, 'Bye Bye Love', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/df/21/cb/df21cb25-44cc-ae69-4de9-c7c9b262f580/mzaf_14461655633204799348.plus.aac.p.m4a'),
        (@album, 8, 'Moving In Stereo', 283, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/25/82/18258229-ed17-db50-f4eb-b16b47905a71/mzaf_9264916847992235564.plus.aac.p.m4a'),
        (@album, 9, 'All Mixed Up', 255, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/15/16/c1/1516c144-6660-0922-1df4-59925fc74ca3/mzaf_7702039115561980143.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'U2 - The Joshua Tree CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Where the Streets Have No Name', 338, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cf/8c/05/cf8c057f-359f-5d41-c801-acd8dff5bd41/mzaf_17839053794600445324.plus.aac.p.m4a'),
        (@album, 2, 'I Still Haven''t Found What I''m Looking For', 277, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cd/b2/15/cdb215f0-c6e2-6af1-1cf9-e7317163264c/mzaf_5549551082727459747.plus.aac.p.m4a'),
        (@album, 3, 'With or Without You', 296, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f9/04/a9/f904a9e1-df59-ac64-1684-2fd428a4cd7d/mzaf_1189193086524097094.plus.aac.p.m4a'),
        (@album, 4, 'Bullet the Blue Sky', 272, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e8/59/ec/e859ecd5-fc3d-1d76-d336-4982e8b0642a/mzaf_11826859262134028497.plus.aac.p.m4a'),
        (@album, 5, 'Running to Stand Still', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/41/22/f1/4122f119-dcb3-b4c5-ec02-366689f768fc/mzaf_15253001161015114354.plus.aac.p.m4a'),
        (@album, 6, 'Red Hill Mining Town', 293, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a1/c8/40/a1c840f0-9225-748e-a81b-434cef8bcc60/mzaf_8868817250053666963.plus.aac.p.m4a'),
        (@album, 7, 'In God''s Country', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dc/2a/70/dc2a70fe-7b19-7cfb-bf11-9655f04aaee5/mzaf_4870174828357088591.plus.aac.p.m4a'),
        (@album, 8, 'Trip Through Your Wires', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1e/9c/51/1e9c51c4-6cc2-0e5d-9ca2-3e778503d4e6/mzaf_11631208315405365240.plus.aac.p.m4a'),
        (@album, 9, 'One Tree Hill', 322, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b9/f9/1f/b9f91fdc-20bc-15a7-5170-8143b0afb547/mzaf_18433944617360780576.plus.aac.p.m4a'),
        (@album, 10, 'Exit', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5c/a3/23/5ca3235a-b10f-7d91-5c86-5529e8384351/mzaf_14871655097078984090.plus.aac.p.m4a'),
        (@album, 11, 'Mothers of the Disappeared', 314, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c5/97/3b/c5973b87-32b2-9bac-f09b-535229c86c8a/mzaf_465118707116101067.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Metallica - Master of Puppets CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Battery', 312, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview118/v4/14/b3/46/14b3469b-e9af-9c41-effd-e706e9509268/mzaf_7985162594379126892.plus.aac.p.m4a'),
        (@album, 2, 'Master of Puppets', 515, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview118/v4/f4/00/ab/f400abb7-4582-59ff-82a5-e70d1e508d7c/mzaf_1794464973850032137.plus.aac.p.m4a'),
        (@album, 3, 'The Thing That Should Not Be', 396, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview128/v4/05/f9/eb/05f9eb70-5f4f-00aa-aabd-10b8c14aabb7/mzaf_4558696368992532041.plus.aac.p.m4a'),
        (@album, 4, 'Welcome Home (Sanitarium)', 387, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview118/v4/35/f6/47/35f6470a-c0f1-f26b-a045-f935da1db201/mzaf_6586418021389889280.plus.aac.p.m4a'),
        (@album, 5, 'Disposable Heroes', 497, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview128/v4/b3/0d/bd/b30dbd04-1801-884d-3570-0fc604cbe179/mzaf_257920471504687239.plus.aac.p.m4a'),
        (@album, 6, 'Leper Messiah', 340, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview128/v4/5f/2d/97/5f2d9770-32ba-0a86-2965-f047c09482ac/mzaf_8877873916472933885.plus.aac.p.m4a'),
        (@album, 7, 'Orion', 507, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview118/v4/ad/d6/78/add67826-1982-c206-d503-483168f23473/mzaf_9179482872867851714.plus.aac.p.m4a'),
        (@album, 8, 'Damage, Inc.', 332, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview128/v4/47/53/21/47532129-b60d-1d5f-c808-ddde6048a81b/mzaf_7891362216457086033.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Nirvana - MTV Unplugged in New York CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'About a Girl', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/29/81/5f/29815fb5-3bee-196d-b23e-8eebd33f4969/mzaf_8432476780808121556.plus.aac.p.m4a'),
        (@album, 2, 'Come As You Are', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a5/a3/1c/a5a31c7b-709b-8518-d39f-deb776d06eaf/mzaf_9744333989581019517.plus.aac.p.m4a'),
        (@album, 3, 'Jesus Doesn''t Want Me for a Sunbeam', 277, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/22/9b/44/229b44da-771c-eaa3-4386-641d0055eb1a/mzaf_5865941368302490700.plus.aac.p.m4a'),
        (@album, 4, 'The Man Who Sold the World', 261, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e5/dd/7d/e5dd7db8-6b62-b4ff-f749-cdc5de368793/mzaf_17046380605655525749.plus.aac.p.m4a'),
        (@album, 5, 'Pennyroyal Tea', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9a/e7/c3/9ae7c345-b7ba-d0f3-bbbe-2cd5992c8f9d/mzaf_14073725269733282552.plus.aac.p.m4a'),
        (@album, 6, 'Dumb', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2a/7b/d4/2a7bd4c1-70a1-5c41-5e11-fb8c61e5caf3/mzaf_12831409827828410534.plus.aac.p.m4a'),
        (@album, 7, 'Polly', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/fb/4a/04fb4a92-1472-a57d-9dac-0debc9d9c362/mzaf_218889737571131276.plus.aac.p.m4a'),
        (@album, 8, 'On a Plain', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dd/92/21/dd922162-4584-77d7-51b2-ed5aca21e714/mzaf_17062315394565605019.plus.aac.p.m4a'),
        (@album, 9, 'Something In the Way', 242, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e8/88/7b/e8887b44-fe45-d8a2-661e-48c0687c089d/mzaf_10345445753113971534.plus.aac.p.m4a'),
        (@album, 10, 'Plateau', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/57/24/6b5724c1-ee50-4337-9003-5dd29fc953ee/mzaf_14961077864309758659.plus.aac.p.m4a'),
        (@album, 11, 'Oh, Me', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/05/f5/22/05f52227-e2dd-35c7-af59-3f1b4298a5bb/mzaf_5329837725712310446.plus.aac.p.m4a'),
        (@album, 12, 'Lake of Fire', 176, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/db/44/4b/db444b42-db0e-fcf1-cba8-4c0ef4ddf8de/mzaf_4770629432194014710.plus.aac.p.m4a'),
        (@album, 13, 'All Apologies', 263, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a6/ee/f3/a6eef3d1-eaf8-6df5-e5ea-90dc35479d96/mzaf_6271522583779091323.plus.aac.p.m4a'),
        (@album, 14, 'Where Did You Sleep Last Night', 306, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/34/49/ee/3449eea4-5ba9-32b9-a0ed-789e2af7ca7c/mzaf_11895617767092305084.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Oasis - (What''s the Story) Morning Glory? CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Hello', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e4/5f/cf/e45fcf9a-c83d-3b8c-45ba-7d14a0f528c3/mzaf_18088385175661683265.plus.aac.p.m4a'),
        (@album, 2, 'Roll with It', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/aa/d6/0c/aad60c55-b79b-1e47-614b-fbe0d5439bb1/mzaf_9432313993095398614.plus.aac.p.m4a'),
        (@album, 3, 'Wonderwall', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ab/16/93/ab16933c-6203-3db9-9da9-513ff1c8496d/mzaf_16993612140334549994.plus.aac.p.m4a'),
        (@album, 4, 'Don''t Look Back in Anger', 288, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3d/25/89/3d2589b0-5ecd-a519-758a-12c1110dfc7b/mzaf_9233160908779902384.plus.aac.p.m4a'),
        (@album, 5, 'Hey Now!', 342, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3b/4c/90/3b4c90a1-9231-584d-653b-a2f40d3e3c70/mzaf_1796884940266661106.plus.aac.p.m4a'),
        (@album, 6, 'The Swamp Song (Version 1)', 45, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4b/59/81/4b598161-20e0-7242-f276-1bc73e6524a5/mzaf_1910617284319253332.plus.aac.p.m4a'),
        (@album, 7, 'Some Might Say', 328, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e9/c4/69/e9c46908-26db-6516-705b-1ea29959628d/mzaf_1738401883950640798.plus.aac.p.m4a'),
        (@album, 8, 'Cast No Shadow', 295, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3b/f8/2e/3bf82e30-f37a-9197-c1f3-ffed61d6ab8d/mzaf_15052407285141311780.plus.aac.p.m4a'),
        (@album, 9, 'She''s Electric', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/88/20/29/8820297d-5b6d-286f-c88d-3927fd1ae22f/mzaf_4846050215701792883.plus.aac.p.m4a'),
        (@album, 10, 'Morning Glory', 304, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b7/14/88/b7148894-a7dd-c91b-5b7b-23fda7e1bd6b/mzaf_5542466970877067308.plus.aac.p.m4a'),
        (@album, 11, 'The Swamp Song (Version 2)', 39, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/38/23/b6/3823b6d4-5643-c337-c646-f82a12ab4706/mzaf_14462811376450843124.plus.aac.p.m4a'),
        (@album, 12, 'Champagne Supernova', 451, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/26/5b/a4/265ba488-b2d6-4167-c7e7-d5e742c127f1/mzaf_3887073145349385194.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Beastie Boys - Licensed to Ill CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Rhymin'' & Stealin''', 248, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e1/9e/37/e19e3784-6867-afd2-d605-afc501d7283e/mzaf_16114879058712262798.plus.aac.p.m4a'),
        (@album, 2, 'The New Style', 276, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/46/9c/02/469c027b-eaf5-1d75-f776-57a8a66814e3/mzaf_8210183891763518233.plus.aac.p.m4a'),
        (@album, 3, 'She''s Crafty', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/15/cc/5215cc7b-ea19-4694-eb4d-53eac97a3111/mzaf_10241899611784577096.plus.aac.p.m4a'),
        (@album, 4, 'Posse In Effect', 146, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/58/d3/1858d3e1-b01a-88e9-1f63-cfa90fc2c612/mzaf_12806416003633539919.plus.aac.p.m4a'),
        (@album, 5, 'Slow Ride', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d2/b0/fa/d2b0fa39-6a9c-1bba-574d-69473044635d/mzaf_13543601624040912135.plus.aac.p.m4a'),
        (@album, 6, 'Girls', 133, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/54/64/0b/54640bf0-6b87-8a36-0183-52db3dc235a1/mzaf_5089451741038552773.plus.aac.p.m4a'),
        (@album, 7, 'Fight for Your Right', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/81/ed/1b/81ed1bad-3be1-3bc6-9425-a1008485dd37/mzaf_10760364814248560971.plus.aac.p.m4a'),
        (@album, 8, 'No Sleep Till Brooklyn', 247, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/38/f0/22/38f022c8-a187-a078-1c96-7e4bc2abe579/mzaf_17812634625468836235.plus.aac.p.m4a'),
        (@album, 9, 'Paul Revere', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a1/a7/a4/a1a7a48e-a8de-7a39-685d-773bf5971d17/mzaf_7141464957977967372.plus.aac.p.m4a'),
        (@album, 10, 'Hold It Now, Hit It', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2a/cb/55/2acb5588-347b-0941-5823-fb6d68386ed0/mzaf_15328485108093044843.plus.aac.p.m4a'),
        (@album, 11, 'Brass Monkey', 157, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/91/69/8d/91698d17-3660-4f33-d0aa-49561c80d4b5/mzaf_12579131418788807201.plus.aac.p.m4a'),
        (@album, 12, 'Slow and Low', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b4/aa/50/b4aa50ab-30f2-8eab-aea9-7a613a05fca5/mzaf_14792752835032416962.plus.aac.p.m4a'),
        (@album, 13, 'Time to Get Ill', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7b/b5/e8/7bb5e8f2-83a6-f53d-ff98-abb8d584c44c/mzaf_6809212074061226409.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Soundgarden - Superunknown CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Let Me Drown', 233, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b5/7b/a2/b57ba2b6-6aea-3411-0aea-2a0a80e6bd0c/mzaf_11460211794747920769.plus.aac.p.m4a'),
        (@album, 2, 'My Wave', 313, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/71/da/6b/71da6b2d-7391-d48e-bd58-139a67c8a403/mzaf_17069073513089497477.plus.aac.p.m4a'),
        (@album, 3, 'Fell On Black Days', 283, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/86/91/8b/86918b37-ade5-1a2d-4416-781fb4a6c6a9/mzaf_15973337414837811473.plus.aac.p.m4a'),
        (@album, 4, 'Mailman', 266, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b4/82/06/b4820604-8da5-d8d9-df53-3c402c0a7f88/mzaf_7042480215004605387.plus.aac.p.m4a'),
        (@album, 5, 'Superunknown', 307, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fa/62/cb/fa62cb40-bc9d-ac4e-ac2c-83a99f4f219c/mzaf_11094753595759698232.plus.aac.p.m4a'),
        (@album, 6, 'Head Down', 370, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ef/fb/dd/effbdd91-e1c5-8270-12d4-62d53b14db0b/mzaf_14037275444695832058.plus.aac.p.m4a'),
        (@album, 7, 'Black Hole Sun', 319, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/93/3a/b1/933ab128-cfac-b1f4-2542-62f955bf7ad7/mzaf_5473686799767912736.plus.aac.p.m4a'),
        (@album, 8, 'Spoonman', 247, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/00/a1/d9/00a1d963-68c3-089b-680a-7ed024f67f5a/mzaf_12485382524434170658.plus.aac.p.m4a'),
        (@album, 9, 'Limo Wreck', 348, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c7/8a/b5/c78ab5a2-4430-7bf6-3306-cf1f9eb1fe97/mzaf_17107171577294779132.plus.aac.p.m4a'),
        (@album, 10, 'The Day I Tried to Live', 320, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/15/fc/81/15fc816c-336c-68af-b5de-54a3322a4a82/mzaf_15691527162544387474.plus.aac.p.m4a'),
        (@album, 11, 'Kickstand', 94, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d5/50/a5/d550a501-22f2-e179-8999-e35e83c62647/mzaf_4667107276731221641.plus.aac.p.m4a'),
        (@album, 12, 'Fresh Tendrils', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/a7/92/5fa7924b-eac7-f756-e8cd-3db5bcfb5275/mzaf_1467529124325542920.plus.aac.p.m4a'),
        (@album, 13, '4th of July', 309, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/66/5d/91/665d9183-1d6b-18d4-2a66-63dd86769f7f/mzaf_7225075946292727590.plus.aac.p.m4a'),
        (@album, 14, 'Half', 135, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/26/7d/c3/267dc389-d746-6a42-da2c-38c896acd959/mzaf_14285341511736857139.plus.aac.p.m4a'),
        (@album, 15, 'Like Suicide', 424, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2e/5b/b4/2e5bb4d4-e8bc-1940-581e-70a47b71aa21/mzaf_1142380471611959847.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Stone Temple Pilots - Core CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Dead & Bloated', 310, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c3/cf/0b/c3cf0b2e-1cbe-f93f-d2f8-62e2ea3aa922/mzaf_6971243182416974738.plus.aac.p.m4a'),
        (@album, 2, 'Sex Type Thing', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/81/90/a1/8190a1c6-ed96-8d11-a369-8fdd19bc9fce/mzaf_2619873240605592699.plus.aac.p.m4a'),
        (@album, 3, 'Wicked Garden', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8a/cb/6d/8acb6de3-b7d6-667a-762d-8c8ff1538e98/mzaf_75298086904708556.plus.aac.p.m4a'),
        (@album, 4, 'No Memory', 80, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ad/15/71/ad1571b6-969c-d32d-86c6-349a9cee90de/mzaf_14137526869321956999.plus.aac.p.m4a'),
        (@album, 5, 'Sin', 365, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/3d/b2/083db25f-770f-64e8-4a32-43f0769afac9/mzaf_16942267272670017230.plus.aac.p.m4a'),
        (@album, 6, 'Naked Sunday', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/97/0c/42/970c427a-0a7f-5d37-e99b-506ebaf04bd2/mzaf_9357410422846812076.plus.aac.p.m4a'),
        (@album, 7, 'Creep', 334, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c6/fd/42/c6fd42cc-d8a8-1616-807e-f33891151f0c/mzaf_10536601628967670906.plus.aac.p.m4a'),
        (@album, 8, 'Piece of Pie', 324, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/90/dc/c3/90dcc3db-93b9-1da2-f689-c2d4cbb8af55/mzaf_18303536634152728260.plus.aac.p.m4a'),
        (@album, 9, 'Plush', 314, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/41/07/6a/41076a50-8b89-3074-bc82-00f4511102ce/mzaf_17452145298409439331.plus.aac.p.m4a'),
        (@album, 10, 'Wet My Bed', 97, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1b/ce/05/1bce0567-8f3b-8cf7-e681-ea6fb41dd568/mzaf_10808767762805178082.plus.aac.p.m4a'),
        (@album, 11, 'Crackerman', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/50/3f/5f503f03-2ac5-b891-991e-c02827628b67/mzaf_16349626425368153616.plus.aac.p.m4a'),
        (@album, 12, 'Where the River Goes', 510, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b2/5e/b1/b25eb1be-dc22-21a2-0381-8489f8eef56c/mzaf_17112480200602294690.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Blink-182 - Enema of the State CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Dumpweed', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9a/b1/3b/9ab13bef-057a-6f9e-2f9d-1f4021340ba8/mzaf_7647369604880686502.plus.aac.p.m4a'),
        (@album, 2, 'Don''t Leave Me', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/67/34/b2/6734b25f-07c8-a92e-f061-499278bc7421/mzaf_16813878251640950794.plus.aac.p.m4a'),
        (@album, 3, 'Aliens Exist', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/20/b6/09/20b6099f-df55-b473-c091-c70c41ea0065/mzaf_13720936075194827659.plus.aac.p.m4a'),
        (@album, 4, 'Going Away To College', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d8/af/3d/d8af3d76-762f-005d-1ca6-a621362072d5/mzaf_14788512751032682972.plus.aac.p.m4a'),
        (@album, 5, 'What''s My Age Again?', 148, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fa/47/05/fa4705d6-c6cd-e8af-c2de-3658ebcfc93f/mzaf_11023782226348954802.plus.aac.p.m4a'),
        (@album, 6, 'Dysentery Gary', 166, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5e/06/3f/5e063f50-e7c6-4839-9111-6b323e8a98f8/mzaf_9800169810382246326.plus.aac.p.m4a'),
        (@album, 7, 'Adam''s Song', 250, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7b/18/32/7b1832d9-82b1-f17e-71f9-86a264641c46/mzaf_14630271465184938324.plus.aac.p.m4a'),
        (@album, 8, 'All the Small Things', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8d/76/90/8d769061-a65b-6031-6236-d1ed857bfb23/mzaf_15213586158754899777.plus.aac.p.m4a'),
        (@album, 9, 'The Party Song', 138, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/be/a0/a6/bea0a67d-dbce-fdf3-92f0-bad6221ac812/mzaf_13982794151473589647.plus.aac.p.m4a'),
        (@album, 10, 'Mutt', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0d/81/fd/0d81fdb6-d69e-1e97-edd0-92eeffefc294/mzaf_1238168433033387066.plus.aac.p.m4a'),
        (@album, 11, 'Wendy Clear', 170, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7a/90/76/7a907664-1d22-0616-6d27-3a42ba5d5d7d/mzaf_13799315559244656425.plus.aac.p.m4a'),
        (@album, 12, 'Anthem', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/88/b1/93/88b193b5-165c-8d44-c13c-e02d77e3a0a3/mzaf_1766119486811495144.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'SZA - SOS Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'SOS', 118, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d2/2a/d1/d22ad10e-a23c-b892-1770-714a3cccc0b1/mzaf_5465975764905979881.plus.aac.p.m4a'),
        (@album, 2, 'Kill Bill', 154, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b7/53/eb/b753ebcf-0425-c27e-f008-69ad8708fd1a/mzaf_10828589607655945282.plus.aac.p.m4a'),
        (@album, 3, 'Seek & Destroy', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f1/57/86/f157869b-f495-dd79-d9e9-a35fd56c48a7/mzaf_6500914895083189477.plus.aac.p.m4a'),
        (@album, 4, 'Low', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/14/09/69/14096983-ec61-1893-5644-080036ed6815/mzaf_12938912563146293529.plus.aac.p.m4a'),
        (@album, 5, 'Love Language', 184, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7a/de/89/7ade8953-57a0-0807-c3e5-06d75316f7bd/mzaf_12774183496149981188.plus.aac.p.m4a'),
        (@album, 6, 'Blind', 151, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/7c/6f/3b7c6f4a-bfa1-a931-6b56-1b5f6f297eee/mzaf_9136730141372247947.plus.aac.p.m4a'),
        (@album, 7, 'Used (feat. Don Toliver)', 147, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/91/20/d9/9120d9b6-f2b9-da7f-e976-56eb9ae39549/mzaf_8673586636528404362.plus.aac.p.m4a'),
        (@album, 8, 'Snooze', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b3/9b/ca/b39bca57-2627-1aec-77af-cbf551205394/mzaf_4430383240210492712.plus.aac.p.m4a'),
        (@album, 9, 'Notice Me', 161, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4e/0a/40/4e0a402d-6d41-e53f-ac98-b0f462612980/mzaf_9178472609717655904.plus.aac.p.m4a'),
        (@album, 10, 'Gone Girl', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f4/83/db/f483db76-af2a-ba41-21d1-ad3fc3ca291d/mzaf_17092043684177090032.plus.aac.p.m4a'),
        (@album, 11, 'Smoking on my Ex Pack', 84, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b9/98/f0/b998f0e9-80e1-cbbe-0082-8d9a42441f90/mzaf_2232831799027234032.plus.aac.p.m4a'),
        (@album, 12, 'Ghost in the Machine (feat. Phoebe Bridgers)', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/09/04/f1/0904f1a1-d161-a125-2478-0d311e1e9481/mzaf_2980651849116308896.plus.aac.p.m4a'),
        (@album, 13, 'F2F', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ef/27/ec/ef27ec8e-4536-0f5b-823e-79ab8902237b/mzaf_18134461573727082234.plus.aac.p.m4a'),
        (@album, 14, 'Nobody Gets Me', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/97/6a/42/976a424b-72c9-cc0c-200f-8604c996b25b/mzaf_13218782517530680491.plus.aac.p.m4a'),
        (@album, 15, 'Conceited', 151, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/99/0f/ce/990fce03-8eb1-e8a6-ca60-552333dd9e6b/mzaf_17176074437246031816.plus.aac.p.m4a'),
        (@album, 16, 'Special', 159, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fe/bd/23/febd2311-4be3-8d20-4d4f-227fe7f68c02/mzaf_584379198326978667.plus.aac.p.m4a'),
        (@album, 17, 'Too Late', 164, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/93/44/65/93446561-f26b-5c58-c389-bae927265eff/mzaf_14877768689707365488.plus.aac.p.m4a'),
        (@album, 18, 'Far', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/19/47/5e/19475e87-13af-c37a-a469-b6f3b753be76/mzaf_6211551821722787833.plus.aac.p.m4a'),
        (@album, 19, 'Shirt', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ae/0b/85/ae0b8569-b253-6e24-1199-99d10861a70e/mzaf_1176280108024711588.plus.aac.p.m4a'),
        (@album, 20, 'Open Arms (feat. Travis Scott)', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4f/4f/8b/4f4f8bba-284d-fcc5-bc0a-0cf873f83904/mzaf_8876993850396612637.plus.aac.p.m4a'),
        (@album, 21, 'I Hate U', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ff/84/4b/ff844bd0-5060-5f4e-0dc5-b36973fe1d63/mzaf_12323232995792824915.plus.aac.p.m4a'),
        (@album, 22, 'Good Days', 278, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9b/32/fe/9b32fec3-fbfb-db0f-3dcf-bb089d412f23/mzaf_15200324731067771849.plus.aac.p.m4a'),
        (@album, 23, 'Forgiveless (feat. Ol'' Dirty Bastard)', 142, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d7/fd/54/d7fd54b0-c827-7fde-c7f5-a59660e6e374/mzaf_3846016506070351305.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'SZA - Ctrl Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Supermodel', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0e/14/ac/0e14ac84-47a0-0f7e-990e-0d6638249957/mzaf_9825287821412413530.plus.aac.p.m4a'),
        (@album, 2, 'Love Galore (feat. Travis Scott)', 275, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/80/93/0e/80930e81-73a0-f495-5ce7-46013e73ab6b/mzaf_10823851631334035424.plus.aac.p.m4a'),
        (@album, 3, 'Doves In The Wind (feat. Kendrick Lamar)', 266, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/67/3c/04673ca9-92cc-40a4-6ba9-19fa03dd851f/mzaf_2527246898566719898.plus.aac.p.m4a'),
        (@album, 4, 'Drew Barrymore', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/42/b0/66/42b066d0-aef4-ec1a-ae75-83cfa233a276/mzaf_4439507477783250049.plus.aac.p.m4a'),
        (@album, 5, 'Prom', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/50/63/bf/5063bfb4-1051-a1a5-51a3-0d6aaf802126/mzaf_1610559652934207874.plus.aac.p.m4a'),
        (@album, 6, 'The Weekend', 272, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e2/1c/9b/e21c9bed-7445-ec77-41e1-9337324322e2/mzaf_7026983697526197206.plus.aac.p.m4a'),
        (@album, 7, 'Go Gina', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e3/87/6a/e3876aa1-7fbb-9eb3-6c83-2bb3c06b65b9/mzaf_3133364682226252385.plus.aac.p.m4a'),
        (@album, 8, 'Garden (Say It Like Dat)', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/96/9a/61/969a6188-6355-214b-ea18-20858824f58d/mzaf_18255829790918954286.plus.aac.p.m4a'),
        (@album, 9, 'Broken Clocks', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/06/8e/41/068e4113-639e-d3f0-dfd3-efe4de309022/mzaf_13933063054300365168.plus.aac.p.m4a'),
        (@album, 10, 'Anything', 149, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8a/48/a5/8a48a545-b72d-1ab2-ee5d-3a080de022c0/mzaf_10313132307380268227.plus.aac.p.m4a'),
        (@album, 11, 'Wavy (Interlude) [feat. James Fauntleroy]', 76, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/85/70/bf/8570bf41-22d8-72de-675b-f2ad69b27b27/mzaf_17411051096613273561.plus.aac.p.m4a'),
        (@album, 12, 'Normal Girl', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5b/65/b5/5b65b5ce-1863-fc51-72bf-3a753785636b/mzaf_2277149542563071465.plus.aac.p.m4a'),
        (@album, 13, 'Pretty Little Birds (feat. Isaiah Rashad)', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/55/25/ea/5525eaca-ff3b-e08c-5f7b-68ad1ddb36dc/mzaf_14989545837780392626.plus.aac.p.m4a'),
        (@album, 14, '20 Something', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/49/7f/a7/497fa746-2102-1a5a-5e96-7699eac8f416/mzaf_1666459274406750571.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Summer Walker - Over It Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Over It', 131, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f8/13/ca/f813ca6e-48a5-0072-f6f3-a8b67ac4be33/mzaf_12085151599818252160.plus.aac.p.m4a'),
        (@album, 2, 'Body', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/27/65/e1/2765e1ce-7213-5b0b-850c-8aae500bfe7e/mzaf_13602420498632500348.plus.aac.p.m4a'),
        (@album, 3, 'Playing Games (Extended Version)', 143, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/61/56/80/615680c2-1b98-7d0f-9263-0fd8db621002/mzaf_12409524856996533521.plus.aac.p.m4a'),
        (@album, 4, 'Drunk Dialing...LODT', 135, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/35/6a/60/356a608e-60e2-1a5a-292b-9ae05ee2c6ae/mzaf_11091484357363274440.plus.aac.p.m4a'),
        (@album, 5, 'Come Thru', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/43/f5/60/43f560d5-9919-517f-1dfe-6caa073fadc9/mzaf_5643625730853050621.plus.aac.p.m4a'),
        (@album, 6, 'Potential', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bc/9e/3c/bc9e3c48-ebf5-bb93-c74f-460a265eba06/mzaf_17177462652932270743.plus.aac.p.m4a'),
        (@album, 7, 'Fun Girl', 110, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fa/f1/90/faf19054-1610-71f4-26fa-311738b0a580/mzaf_5189202598739560110.plus.aac.p.m4a'),
        (@album, 8, 'Tonight', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7c/68/10/7c6810e0-c332-85bf-b59e-68eddaa8640e/mzaf_7572924612792832400.plus.aac.p.m4a'),
        (@album, 9, 'Me', 128, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b7/9e/05/b79e0565-4459-c4eb-1f4c-3f2fb0943c70/mzaf_14460218500400398089.plus.aac.p.m4a'),
        (@album, 10, 'Like It', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2a/5c/90/2a5c907c-1430-47c1-cd56-122668d119eb/mzaf_6334454704449349691.plus.aac.p.m4a'),
        (@album, 11, 'Just Might', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/48/17/00/481700a9-1b47-cd12-bb70-cd28810a6042/mzaf_2104545289034007587.plus.aac.p.m4a'),
        (@album, 12, 'Stretch You Out (feat. A Boogie wit da Hoodie)', 143, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/af/f2/6d/aff26d38-a95b-9704-671b-963efb531df7/mzaf_16580155046752422534.plus.aac.p.m4a'),
        (@album, 13, 'Off of You', 125, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/42/dc/c1/42dcc194-fa83-6913-dbdd-51fbc1a037e8/mzaf_7450202803885445775.plus.aac.p.m4a'),
        (@album, 14, 'Anna Mae', 138, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a6/d1/e8/a6d1e8ab-b858-440c-8695-f44e88508d89/mzaf_2797885846647451936.plus.aac.p.m4a'),
        (@album, 15, 'I''ll Kill You (feat. Jhené Aiko)', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e7/b8/5b/e7b85b02-4d5a-08e4-7985-94614523c95e/mzaf_14770440852885336715.plus.aac.p.m4a'),
        (@album, 16, 'Nobody Else', 233, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1f/cf/46/1fcf464c-f6c9-3653-16da-91e76796a326/mzaf_8814273959504342544.plus.aac.p.m4a'),
        (@album, 17, 'Playing Games', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e5/38/73/e538738a-e7a7-f753-6c45-76254ce68a31/mzaf_9767775617659132036.plus.aac.p.m4a'),
        (@album, 18, 'Girls Need Love (Remix)', 222, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8b/1f/2c/8b1f2c86-2e1e-a2f9-83d8-0352f620fe00/mzaf_9765329704612098433.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Drake - Take Care Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Over My Dead Body', 273, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0d/a6/c5/0da6c557-111f-7e52-2f6d-4a78323f7e10/mzaf_6886713397690798297.plus.aac.p.m4a'),
        (@album, 2, 'Shot for Me', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d6/6a/66/d66a6639-4674-d57e-86cc-5c63dce029c7/mzaf_13119645958439458499.plus.aac.p.m4a'),
        (@album, 3, 'Headlines', 236, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c0/e4/dc/c0e4dc7c-6cfc-4609-5128-a819087bf8cc/mzaf_1788047019579219846.plus.aac.p.m4a'),
        (@album, 4, 'Crew Love (feat. The Weeknd)', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8f/fe/73/8ffe73a3-85e4-174b-35a8-0bb71bf73730/mzaf_11076272330288107983.plus.aac.p.m4a'),
        (@album, 5, 'Take Care (feat. Rihanna)', 277, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5a/19/97/5a199741-98ae-7aac-9d2a-21a312ec7129/mzaf_7987474604318601481.plus.aac.p.m4a'),
        (@album, 6, 'Marvin''s Room', 347, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/26/d0/65/26d06539-798c-9e71-d354-1553e7609169/mzaf_401422417974588074.plus.aac.p.m4a'),
        (@album, 7, 'Buried Alive Interlude (feat. Kendrick Lamar)', 151, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/07/4d/6e/074d6e93-9d3a-2719-a7b5-3f2fa1bbe98c/mzaf_4868442634869816759.plus.aac.p.m4a'),
        (@album, 8, 'Under Ground Kings', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/72/60/3f/72603f8d-0b40-1fa3-4c0c-b304b5e0a11c/mzaf_13501143805474296963.plus.aac.p.m4a'),
        (@album, 9, 'We''ll Be Fine (feat. Birdman)', 248, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/55/3d/05/553d051f-f00c-8251-85c7-2e24bbe4e75b/mzaf_6145389772992436392.plus.aac.p.m4a'),
        (@album, 10, 'Make Me Proud (feat. Nicki Minaj)', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ef/e3/3f/efe33f47-4c51-2cb5-88a8-1294d7239443/mzaf_15070892740966031793.plus.aac.p.m4a'),
        (@album, 11, 'Lord Knows (feat. Rick Ross)', 308, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8a/12/8f/8a128fba-1765-6fc9-3235-a74971ed4d1e/mzaf_15832125523885084197.plus.aac.p.m4a'),
        (@album, 12, 'Cameras / Good Ones Go Interlude', 435, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8c/8e/db/8c8edb38-83e9-103d-d408-57bc3d70577b/mzaf_17529471160007416043.plus.aac.p.m4a'),
        (@album, 13, 'Doing It Wrong', 265, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b2/0a/49/b20a49c1-698d-f12a-ea97-cc3d922a60e2/mzaf_2944507134427831179.plus.aac.p.m4a'),
        (@album, 14, 'The Real Her (feat. Lil Wayne & Andre 3000)', 321, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/60/44/28/604428e0-8578-db05-4fba-acdcdba340cf/mzaf_5180285731309717357.plus.aac.p.m4a'),
        (@album, 15, 'Look What You''ve Done', 302, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d1/5f/09/d15f098e-4b5c-c444-71cf-8d8d16d37814/mzaf_10308930468598251129.plus.aac.p.m4a'),
        (@album, 16, 'HYFR (Hell Ya F***ing Right) [feat. Lil Wayne]', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9f/7e/8f/9f7e8f74-0f7b-20ac-82a2-41f6df030b16/mzaf_18047490086005693686.plus.aac.p.m4a'),
        (@album, 17, 'Practice', 238, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ed/75/95/ed7595fe-26f9-a6cf-a346-f067d8c04c0f/mzaf_6777011532530658964.plus.aac.p.m4a'),
        (@album, 18, 'The Ride', 351, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f9/be/55/f9be557f-3fe4-7747-0da8-93a895b9fd56/mzaf_18214606728832435994.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Lana Del Rey - Born to Die Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Born To Die', 286, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/72/e3/76/72e376ca-73de-8756-f42a-d8c3e6a3267c/mzaf_10922690526896447259.plus.aac.p.m4a'),
        (@album, 2, 'Off To The Races', 300, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bc/f2/9d/bcf29d9b-ef39-eafe-094a-366138595843/mzaf_4811881841956321402.plus.aac.p.m4a'),
        (@album, 3, 'Blue Jeans', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/07/87/d9/0787d993-fb8c-24a8-d1a8-fb2ccbd3cb13/mzaf_17880871014639231076.plus.aac.p.m4a'),
        (@album, 4, 'Video Games', 282, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/67/07/50/670750ec-42f9-fcf2-feef-9c4faa873ce8/mzaf_16864780503903222714.plus.aac.p.m4a'),
        (@album, 5, 'Diet Mountain Dew', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/84/88/3b84880a-3846-966b-5872-8d7aa36a3d77/mzaf_7951512050429714885.plus.aac.p.m4a'),
        (@album, 6, 'National Anthem', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/38/d4/3f/38d43fc3-f9d7-50cf-2266-2251ff79e367/mzaf_18217312849400602878.plus.aac.p.m4a'),
        (@album, 7, 'Dark Paradise', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/97/b8/55/97b855a5-fb24-2286-d12a-e795a856e12a/mzaf_8952926871444869764.plus.aac.p.m4a'),
        (@album, 8, 'Radio', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c5/03/2e/c5032ebb-00fe-57de-726e-5312b861cf82/mzaf_10888480383318372672.plus.aac.p.m4a'),
        (@album, 9, 'Carmen', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/37/50/13/375013cb-c638-ad71-7d07-0a73fe41c670/mzaf_3563904539921148885.plus.aac.p.m4a'),
        (@album, 10, 'Million Dollar Man', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/59/cb/fc/59cbfc0f-931d-f7ac-bf2c-56f150ffd219/mzaf_6131675142732054706.plus.aac.p.m4a'),
        (@album, 11, 'Summertime Sadness', 265, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/f4/61/08f46178-2df7-679a-e80f-57da39d295dd/mzaf_11510564963570876698.plus.aac.p.m4a'),
        (@album, 12, 'This Is What Makes Us Girls', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ca/4a/55/ca4a55c7-858f-e146-9afe-bc89d671aa69/mzaf_17227637931618789767.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Clairo - Charm Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Nomad', 226, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/eb/a3/33/eba33347-cf45-9d7d-74f7-4ccfd2d2eaf5/mzaf_2279638811993864870.plus.aac.p.m4a'),
        (@album, 2, 'Sexy to Someone', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ea/c7/f5/eac7f557-744e-8e60-234a-d8c8bd05083d/mzaf_3249852329690523100.plus.aac.p.m4a'),
        (@album, 3, 'Second Nature', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2e/2b/d9/2e2bd98d-d4a6-2093-268a-81334e1170a1/mzaf_11746781760737448444.plus.aac.p.m4a'),
        (@album, 4, 'Slow Dance', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/84/4d/94844dbe-8e46-a524-7f55-fce925016c67/mzaf_17739811468129888029.plus.aac.p.m4a'),
        (@album, 5, 'Thank You', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a0/3f/b7/a03fb71d-6081-b483-b0c0-cc3b9ccc6f75/mzaf_2221989972721592513.plus.aac.p.m4a'),
        (@album, 6, 'Terrapin', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/df/9e/28/df9e28cf-2572-83e7-4af5-e2736d0ee843/mzaf_6736950541169254627.plus.aac.p.m4a'),
        (@album, 7, 'Juna', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/27/d5/3c/27d53ce4-078a-6a6d-a9a3-17262fadbaf2/mzaf_16775832885644337028.plus.aac.p.m4a'),
        (@album, 8, 'Add Up My Love', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2e/f5/d9/2ef5d983-354c-a0c5-e46d-7b883b1dc6f6/mzaf_3533878356687652846.plus.aac.p.m4a'),
        (@album, 9, 'Echo', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f0/25/52/f02552b4-a5e1-301a-354f-90e5c09a6ced/mzaf_6522311359814069670.plus.aac.p.m4a'),
        (@album, 10, 'Glory of the Snow', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6a/40/60/6a4060b9-3420-bc97-6c4c-a01bb994d16b/mzaf_15204617938952882886.plus.aac.p.m4a'),
        (@album, 11, 'Pier 4', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c3/65/23/c365231e-91be-c737-bce5-774aed9a1c95/mzaf_6298136447767842193.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Laufey - Bewitched Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Dreamer', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2d/a5/94/2da594df-8b60-622f-7da9-0c2603e8a9d0/mzaf_9173713763010620771.plus.aac.p.m4a'),
        (@album, 2, 'Second Best', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/28/06/35/2806353e-4cd8-4aa2-eb29-74189d6e7d5b/mzaf_16769445324092041749.plus.aac.p.m4a'),
        (@album, 3, 'Haunted', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7a/ea/ae/7aeaae01-9018-0a2d-ff4a-cf089c6dff56/mzaf_14539657337427221348.plus.aac.p.m4a'),
        (@album, 4, 'Must Be Love', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/01/e1/c3/01e1c3ac-f794-8be3-d660-0eb6dfd764c3/mzaf_12838602522589956430.plus.aac.p.m4a'),
        (@album, 5, 'While You Were Sleeping', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d2/1e/4c/d21e4ce7-8ab0-7bd2-f281-c17e13bc8550/mzaf_13018165430166816057.plus.aac.p.m4a'),
        (@album, 6, 'Lovesick', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8c/b3/9e/8cb39e4b-73bf-2c00-22a3-713ae48f3750/mzaf_15489247557846337215.plus.aac.p.m4a'),
        (@album, 7, 'California and Me (feat. Philharmonia Orchestra)', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bc/d4/81/bcd4815d-5b36-ae7c-5568-4e2f2ff8c8ba/mzaf_10971875282254070902.plus.aac.p.m4a'),
        (@album, 8, 'Nocturne (Interlude)', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/da/23/45/da234555-c2d5-5323-8c29-6e5ada8854ca/mzaf_5932079527774908743.plus.aac.p.m4a'),
        (@album, 9, 'Promise', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/91/e1/95/91e1955e-ac99-64fc-2315-4ce8d4881589/mzaf_10067315834237608158.plus.aac.p.m4a'),
        (@album, 10, 'From The Start', 170, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b1/90/96/b190963f-8e5e-9b41-9eaa-5b0c6a6e187a/mzaf_13234981298659947368.plus.aac.p.m4a'),
        (@album, 11, 'Misty', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bb/aa/68/bbaa68a8-6704-c773-e839-34cebdea7dff/mzaf_3961837863585105566.plus.aac.p.m4a'),
        (@album, 12, 'Serendipity', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7c/c4/06/7cc406c0-988e-1110-095e-7fbfb1fa8d04/mzaf_11653256589180367560.plus.aac.p.m4a'),
        (@album, 13, 'Letter To My 13 Year Old Self', 263, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ba/f1/cb/baf1cb42-1c72-993e-58ab-d693b05f7ccb/mzaf_14047955756931332299.plus.aac.p.m4a'),
        (@album, 14, 'Bewitched', 247, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/68/21/0868210b-a3a5-f0a7-867e-0bee4505bb2c/mzaf_11644902104139205447.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Nicki Minaj - Pink Friday Vinyl (2LP)');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'I’m the Best', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ad/2a/09/ad2a09ea-615e-8ad4-11f7-67d373355499/mzaf_17244771357678055127.plus.aac.p.m4a'),
        (@album, 2, 'Roman''s Revenge (feat. Eminem)', 276, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bd/6e/1a/bd6e1aae-544e-51a7-7ece-dcba73ed6def/mzaf_5107796416980280002.plus.aac.p.m4a'),
        (@album, 3, 'Did It On’em', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d8/07/65/d807653f-c5f2-8cda-e21a-a3b2fd754dee/mzaf_8625726082054400639.plus.aac.p.m4a'),
        (@album, 4, 'Right Thru Me', 236, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bf/8a/d0/bf8ad099-6308-5195-03dd-a24b18de02ff/mzaf_13425677921720837077.plus.aac.p.m4a'),
        (@album, 5, 'Fly (feat. Rihanna)', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f1/df/a3/f1dfa341-504c-591b-2bcc-2c5f1e73f65f/mzaf_11105817117733106469.plus.aac.p.m4a'),
        (@album, 6, 'Save Me', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/39/f1/d0/39f1d057-ff95-ce73-f625-5606edc0ecc4/mzaf_9979644455425164706.plus.aac.p.m4a'),
        (@album, 7, 'Moment 4 Life (feat. Drake)', 279, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/85/c1/bd/85c1bd28-1990-21b7-b969-dec01ade973f/mzaf_11861110181216743114.plus.aac.p.m4a'),
        (@album, 8, 'Check It Out', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/10/fc/9410fc24-dc70-ecb9-8463-c7f134d2a186/mzaf_3939824424615024401.plus.aac.p.m4a'),
        (@album, 9, 'Blazin (feat. Kanye West)', 302, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/05/3a/5b/053a5b43-241c-f649-daf8-1a59a087f476/mzaf_16752753220582553332.plus.aac.p.m4a'),
        (@album, 10, 'Here I Am', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/40/2a/22/402a22b9-5902-c672-eb86-db4c88359ff5/mzaf_12595031981257837644.plus.aac.p.m4a'),
        (@album, 11, 'Dear Old Nicki', 233, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d9/5e/44/d95e44ae-83c7-08c9-5bad-0a186992c18d/mzaf_9259314077584811980.plus.aac.p.m4a'),
        (@album, 12, 'Your Love', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8b/d6/e8/8bd6e8b5-daee-b5f3-a203-9befaea0deb5/mzaf_5827007014582093903.plus.aac.p.m4a'),
        (@album, 13, 'Last Chance (feat. Natasha Bedingfield)', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1d/b0/34/1db03412-6118-99ba-f927-c054c18af219/mzaf_5080256752030876597.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Marías - Submarine Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Ride', 81, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dc/3c/e8/dc3ce8c9-197a-e789-0822-c28ae6b97616/mzaf_8623925450763811034.plus.aac.p.m4a'),
        (@album, 2, 'Hamptons', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/af/99/95/af9995ff-a227-5b7b-4c34-dac5e0820194/mzaf_68898930282419819.plus.aac.p.m4a'),
        (@album, 3, 'Echo', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/64/1f/cc/641fcc8a-dc3f-3592-e4b0-b61700fc5c28/mzaf_17882161234223582412.plus.aac.p.m4a'),
        (@album, 4, 'Run Your Mouth', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4a/87/75/4a87756a-532f-41e6-e4b1-195d4221f487/mzaf_8294013882689882796.plus.aac.p.m4a'),
        (@album, 5, 'Real Life', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/32/37/08/32370898-f0a4-a317-e495-8823c521665b/mzaf_5795440319561066810.plus.aac.p.m4a'),
        (@album, 6, 'Blur', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/24/fd/1d/24fd1d77-e368-8fe4-ff74-c8e0e07b477c/mzaf_7061565494587449627.plus.aac.p.m4a'),
        (@album, 7, 'Paranoia', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/de/03/18/de031832-1e42-f4ae-2d8a-131e7a217a16/mzaf_15221259954843346813.plus.aac.p.m4a'),
        (@album, 8, 'Lejos de Ti', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d8/19/ce/d819ce54-fdd4-3d4c-c1be-ceb476f258d1/mzaf_15502293888795024142.plus.aac.p.m4a'),
        (@album, 9, 'Love You Anyway', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/63/65/09/6365090f-1081-1170-1602-b53614e1c0cc/mzaf_568329332892251053.plus.aac.p.m4a'),
        (@album, 10, 'Ay No Puedo', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/37/ab/49/37ab498a-2c37-564e-1032-d3ec1d35a7cb/mzaf_9133732555991365141.plus.aac.p.m4a'),
        (@album, 11, 'No One Noticed', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/46/59/68/465968ed-5c6d-0f97-167d-6f53b74793fc/mzaf_12576584058255046082.plus.aac.p.m4a'),
        (@album, 12, 'Vicious Sensitive Robot', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/21/fb/e5/21fbe523-1157-cf8a-b371-587538763cfe/mzaf_11057490132562283619.plus.aac.p.m4a'),
        (@album, 13, 'If Only', 156, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/63/27/84/632784fb-57cf-6148-af50-d21bf1b98dce/mzaf_15924940765342097860.plus.aac.p.m4a'),
        (@album, 14, 'Sienna', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/94/b3/c3/94b3c3c1-4eba-4239-fa31-3d8bbea65b28/mzaf_5004823772581160721.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Yo La Tengo - And Then Nothing Turned Itself Inside-Out Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Everyday', 392, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e5/85/98/e58598bc-b5f3-878f-5cd0-9f6d3d9dbea6/mzaf_17842942872623716038.plus.aac.p.m4a'),
        (@album, 2, 'Our Way to Fall', 258, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7b/05/61/7b056119-6e2b-af16-b6cc-c3fa6ba30ccd/mzaf_14702082125452121973.plus.aac.p.m4a'),
        (@album, 3, 'Saturday', 258, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/58/6f/a5/586fa59b-9ae3-5643-3b7c-b2330da8527e/mzaf_12641851597175122042.plus.aac.p.m4a'),
        (@album, 4, 'Let''s Save Tony Orlando''s House', 299, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bd/34/3a/bd343af6-b17c-3f43-2b13-e26ba73f2d41/mzaf_11447102860489724079.plus.aac.p.m4a'),
        (@album, 5, 'Last Days of Disco', 388, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b2/ec/1b/b2ec1b73-04d1-8258-ed1a-762c13bbc90f/mzaf_16654310190861718391.plus.aac.p.m4a'),
        (@album, 6, 'The Crying of Lot G', 285, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/25/38/ef/2538ef87-77af-dd59-bde3-bea1e68b8734/mzaf_18240110080413504769.plus.aac.p.m4a'),
        (@album, 7, 'You Can Have It All', 277, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/35/56/8b/35568bd7-d7ea-8591-5d0e-6e3fb906e77c/mzaf_4249790047453333837.plus.aac.p.m4a'),
        (@album, 8, 'Tears Are in Your Eyes', 275, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6d/61/5e/6d615e79-e802-5fdf-cb78-9f8108f52e1e/mzaf_1387019877362000845.plus.aac.p.m4a'),
        (@album, 9, 'Cherry Chapstick', 372, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/97/e3/4a/97e34a6c-e572-0943-59d5-668218c7101f/mzaf_6613268098435421592.plus.aac.p.m4a'),
        (@album, 10, 'From Black to Blue', 287, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0a/de/0e/0ade0e96-d0eb-7990-2faa-c6d1ac1d384d/mzaf_12646484027811065000.plus.aac.p.m4a'),
        (@album, 11, 'Madeline', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b1/88/2c/b1882c2a-8261-2c27-a768-8d41de57b2dc/mzaf_14740934877721848990.plus.aac.p.m4a'),
        (@album, 12, 'Tired Hippo', 287, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/64/1b/ea/641bea5d-7d58-824a-83c3-fdeed1114d79/mzaf_17697406239451258834.plus.aac.p.m4a'),
        (@album, 13, 'Night Falls on Hoboken', 1062, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/45/4a/eb/454aeb87-b6d8-eea4-aea7-b8293a056d36/mzaf_8067841526757710141.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Ariana Grande - thank u, next Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'imagine', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a0/d7/e8/a0d7e88e-3a96-18c1-6360-53160b185732/mzaf_11851770940343250582.plus.aac.p.m4a'),
        (@album, 2, 'needy', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/34/71/80/3471809a-e61a-2ae8-d27c-163a3d9afb89/mzaf_14654989245127930329.plus.aac.p.m4a'),
        (@album, 3, 'NASA', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/32/59/0e/32590e4f-b6de-5cba-0f8b-9a6c5803dcf2/mzaf_1921720784067133208.plus.aac.p.m4a'),
        (@album, 4, 'bloodline', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/69/93/d2/6993d2fd-552a-1405-b881-d9e29a892db9/mzaf_10913675113634460842.plus.aac.p.m4a'),
        (@album, 5, 'fake smile', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c6/f6/12/c6f612d2-5c62-7d17-fd90-a413ca91914f/mzaf_14230462155424431740.plus.aac.p.m4a'),
        (@album, 6, 'bad idea', 267, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d9/ba/7b/d9ba7b6b-fc92-902c-afdc-66414f8bf496/mzaf_7203509087118317775.plus.aac.p.m4a'),
        (@album, 7, 'make up', 141, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d9/64/d2/d964d2ca-fb18-5688-12fc-9633e6026465/mzaf_6516976829817943054.plus.aac.p.m4a'),
        (@album, 8, 'ghostin', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ac/ef/aa/acefaa3a-f2a4-8e5a-697f-067d79cf0f3f/mzaf_14160304074994936008.plus.aac.p.m4a'),
        (@album, 9, 'in my head', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bd/e9/ae/bde9aed3-19a1-6409-6ab5-81df7a305fe5/mzaf_5011950890306781588.plus.aac.p.m4a'),
        (@album, 10, '7 rings', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d5/c8/f3/d5c8f31b-1c8f-93ed-e78b-8c0bce3e8b66/mzaf_14456154925680073521.plus.aac.p.m4a'),
        (@album, 11, 'thank u, next', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/89/96/16/8996169e-2309-a298-f6f0-e7c52fe8e176/mzaf_590631660224715451.plus.aac.p.m4a'),
        (@album, 12, 'break up with your girlfriend, i''m bored', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dd/f8/a9/ddf8a959-42af-53c8-5dfa-4ff4844652fd/mzaf_13002311379380859940.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Brent Faiyaz - Larger Than Life Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Tim''s Intro', 125, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/74/bb/f4/74bbf416-9350-91fb-df77-b17b519d2802/mzaf_17381577979648937383.plus.aac.p.m4a'),
        (@album, 2, 'Last One Left (feat. Lil Gray & Missy Elliott)', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4f/20/ea/4f20ead5-548a-3648-0ad6-f27f938a1036/mzaf_1549694101020605250.plus.aac.p.m4a'),
        (@album, 3, 'Forever Yours', 96, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/be/fd/d5/befdd576-3285-1ebb-e507-eb8b107456d5/mzaf_1478466319518177631.plus.aac.p.m4a'),
        (@album, 4, 'Best Time', 83, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0b/0f/2a/0b0f2a14-2bb4-c873-69a5-ece5ec6e180a/mzaf_2056139745582644910.plus.aac.p.m4a'),
        (@album, 5, 'Big Mad Skit', 79, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4c/c1/58/4cc158e8-00da-d451-a5d2-2b757a73ca60/mzaf_12071199922811718003.plus.aac.p.m4a'),
        (@album, 6, 'Moment of Your Life (feat. Coco Jones)', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0f/b1/89/0fb18992-9487-c463-32f7-89504efa4e03/mzaf_6458053486844158285.plus.aac.p.m4a'),
        (@album, 7, 'Outside All Night', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f0/81/bd/f081bd7e-ae6b-41b9-44a3-a153a9e99e91/mzaf_15412035606399638039.plus.aac.p.m4a'),
        (@album, 8, 'Wherever I Go', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ab/70/df/ab70dfae-0214-c6b0-6446-33d39c40c83c/mzaf_2919175312068010861.plus.aac.p.m4a'),
        (@album, 9, 'Upset', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/99/f9/84/99f984ee-dabc-802f-eedf-6c465184d151/mzaf_7305600431999010256.plus.aac.p.m4a'),
        (@album, 10, 'On This Side (feat. CruddyMurda & A$AP ANT)', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/13/c5/10/13c510a3-8c66-4fa5-56c6-6a072a6407dc/mzaf_5563725087686788259.plus.aac.p.m4a'),
        (@album, 11, 'Dawged Em Skit', 64, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/54/14/55/5414550f-53d5-59b1-0b2c-e0ca4c1b3272/mzaf_932291400034585813.plus.aac.p.m4a'),
        (@album, 12, 'Belong To You (feat. Babyface Ray)', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8d/6b/ff/8d6bffb3-ff44-4734-bf2d-286128b5accd/mzaf_16496734179612806993.plus.aac.p.m4a'),
        (@album, 13, 'Wy@', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d5/2a/ae/d52aae71-3f2a-9a98-bf3b-0df97ac401da/mzaf_6144649506575184776.plus.aac.p.m4a'),
        (@album, 14, 'Pistachios', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/d4/c9/47d4c96b-171f-7d5c-c7b9-d2cc067505ce/mzaf_4110467573347437647.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Ravyn Lenae - Bird''s Eye Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Genius', 156, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8a/19/4a/8a194a6c-d319-fc96-dd52-47c91bbf8e46/mzaf_10390838613533090309.plus.aac.p.m4a'),
        (@album, 2, 'Bad Idea', 135, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/38/7a/00/387a005f-1913-fcaa-7a95-031c4c7bccdf/mzaf_12592169407925393836.plus.aac.p.m4a'),
        (@album, 3, 'One Wish (feat. Childish Gambino)', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b6/f0/3d/b6f03d4c-eefb-6a0c-d439-a83bfe715af4/mzaf_7092974857085481096.plus.aac.p.m4a'),
        (@album, 4, 'Dream Girl', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/15/0f/f6/150ff67a-1083-29f8-0633-ec57247cbf94/mzaf_3803002836816701925.plus.aac.p.m4a'),
        (@album, 5, 'Candy', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fc/b9/bb/fcb9bbbd-0d20-a218-1987-637275a19dad/mzaf_1198466067586173087.plus.aac.p.m4a'),
        (@album, 6, 'Love Is Blind', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c7/b9/c5/c7b9c552-b04b-84d7-b014-f877fd72a8eb/mzaf_8710764152389355951.plus.aac.p.m4a'),
        (@album, 7, 'Love Me Not', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e4/56/cd/e456cd7c-d289-553a-9c39-98ca08ca0b4b/mzaf_14810478461288819548.plus.aac.p.m4a'),
        (@album, 8, 'From Scratch', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/48/8e/ec/488eec3f-08dd-1648-d888-d64bed127a1e/mzaf_16919563422047859568.plus.aac.p.m4a'),
        (@album, 9, '1 of 1', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/71/f0/0e/71f00e20-b2df-da11-79f5-4ee73bf54e22/mzaf_4639543118749071634.plus.aac.p.m4a'),
        (@album, 10, 'Pilot', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2c/e7/40/2ce74015-5e79-6ffe-580c-d9fcc7948dc6/mzaf_12259638367537481215.plus.aac.p.m4a'),
        (@album, 11, 'Days', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f2/5c/32/f25c3244-e98d-5683-73a3-c0983f53f9ff/mzaf_11230831681571505587.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Elliott Smith - Either/Or Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Speed Trials', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/da/e0/c7/dae0c7dd-0c85-3cfc-6803-cf21f4f16d21/mzaf_16260452409847949483.plus.aac.p.m4a'),
        (@album, 2, 'Alameda', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3f/79/17/3f79179c-1d6e-2492-36ed-f1bc2450adbe/mzaf_10018735310766707138.plus.aac.p.m4a'),
        (@album, 3, 'Ballad of Big Nothing', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/89/72/d3/8972d377-d9ff-1221-fad1-843ca6fd1666/mzaf_13292623682945097991.plus.aac.p.m4a'),
        (@album, 4, 'Between the Bars', 141, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/56/a7/df/56a7df52-3fb4-1c49-11e7-72438cb07330/mzaf_11460446142122429949.plus.aac.p.m4a'),
        (@album, 5, 'Pictures of Me', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/87/61/83/87618349-76df-ccdf-ae92-8245cd1d1103/mzaf_11805705861352670164.plus.aac.p.m4a'),
        (@album, 6, 'No Name No. 5', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/87/16/8f/87168f46-fae3-5ff1-f923-9f0979390027/mzaf_1425508599471486123.plus.aac.p.m4a'),
        (@album, 7, 'Rose Parade', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c6/0d/14/c60d147c-9099-9fc4-8934-46c444efdbb7/mzaf_12870909294787138171.plus.aac.p.m4a'),
        (@album, 8, 'Punch and Judy', 146, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8b/7c/3d/8b7c3dc6-503f-1a5b-d527-c828a945f4d7/mzaf_2213428870859470917.plus.aac.p.m4a'),
        (@album, 9, 'Angeles', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fb/26/d9/fb26d9d6-ab79-66a9-6b70-06a01953d924/mzaf_8802978192473125000.plus.aac.p.m4a'),
        (@album, 10, 'Cupids Trick', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/99/68/09/99680916-2d54-af00-5a9b-bc59e4e28b21/mzaf_14208414543126290383.plus.aac.p.m4a'),
        (@album, 11, '2:45 Am', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3b/a4/ee/3ba4eecd-ddf9-dacf-b2d7-926c5d95eaa6/mzaf_15741003939375335647.plus.aac.p.m4a'),
        (@album, 12, 'Say Yes', 139, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d7/d8/75/d7d8753d-d4f0-b5ab-0aa7-1b449bfddb96/mzaf_5727001989881383316.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Cranberries - Everybody Else Is Doing It, So Why Can''t We? Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'I Still Do', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c7/53/19/c753192e-3ba1-cbf4-d187-75fddbfeeee3/mzaf_16240351523192928072.plus.aac.p.m4a'),
        (@album, 2, 'Dreams', 274, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e4/ae/02/e4ae022e-cd48-d066-232b-26be0a18e2cd/mzaf_15027192820956206869.plus.aac.p.m4a'),
        (@album, 3, 'Sunday', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/fb/49/18fb495a-e179-df6a-2e8c-2713ca298c87/mzaf_13403747631823865891.plus.aac.p.m4a'),
        (@album, 4, 'Pretty', 136, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/92/ac/8e/92ac8ee9-9816-d6a1-f40d-f8f2626ff2cb/mzaf_10267597735480189334.plus.aac.p.m4a'),
        (@album, 5, 'Waltzing Back', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/37/01/9c/37019cf1-1854-0dee-fee4-ee6825706f36/mzaf_13704298020325272767.plus.aac.p.m4a'),
        (@album, 6, 'Not Sorry', 263, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f6/b8/7a/f6b87a05-6030-b240-6160-b515a7e94797/mzaf_15572642808570899650.plus.aac.p.m4a'),
        (@album, 7, 'Linger', 275, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/a8/83/04a883ce-4300-3cbd-6e6c-4e09f24f082f/mzaf_2608998207305857550.plus.aac.p.m4a'),
        (@album, 8, 'Wanted', 128, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/72/09/b1/7209b13c-e1a4-a416-35a8-f370bfe5b6b5/mzaf_18254040927382875735.plus.aac.p.m4a'),
        (@album, 9, 'Still Can''t...', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7d/b6/79/7db67925-730c-711d-b70a-7802ab45427b/mzaf_6912640021286058227.plus.aac.p.m4a'),
        (@album, 10, 'I Will Always', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ff/6b/db/ff6bdba9-38d2-b805-8df1-34f469e496d1/mzaf_9552491817148360390.plus.aac.p.m4a'),
        (@album, 11, 'How', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ba/0e/b2/ba0eb203-8bfc-e53f-50bb-6c54ebdc3d5b/mzaf_8738692280766487462.plus.aac.p.m4a'),
        (@album, 12, 'Put Me Down', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b4/90/9f/b4909ff4-8d85-e539-fbd7-851f932575be/mzaf_942527010929604950.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = '88rising - Head In The Clouds II Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'These Nights', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ac/21/bf/ac21bf1a-e3ce-4af1-23cc-f4bced22c03b/mzaf_10630675904148770121.plus.aac.p.m4a'),
        (@album, 2, 'Strange Land', 176, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4e/37/67/4e3767d5-e23f-223b-6d1f-4f4b89d716b1/mzaf_241670782198330735.plus.aac.p.m4a'),
        (@album, 3, 'Need Is Your Love', 159, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c1/e0/df/c1e0dff4-9bd2-2373-e491-59a3f70f1a71/mzaf_15939208646838923408.plus.aac.p.m4a'),
        (@album, 4, 'Tequila Sunrise (feat. AUGUST 08 & Goldlink)', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a7/30/47/a7304768-42c0-5d10-0a21-576e90b8f92b/mzaf_200173922754947075.plus.aac.p.m4a'),
        (@album, 5, 'Walking (feat. Swae Lee & Major Lazer)', 167, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/31/32/b2/3132b20c-367b-bf18-6718-15720f67f373/mzaf_14451996356989992466.plus.aac.p.m4a'),
        (@album, 6, 'Breathe', 125, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/00/1d/54/001d5486-49ce-7956-54fa-d8e55f33b24e/mzaf_11952969358144192624.plus.aac.p.m4a'),
        (@album, 7, 'Shouldn''t Couldn''t Wouldn''t', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dc/5e/88/dc5e8890-14e4-f000-0828-7cc7d90c6202/mzaf_12097565054653615729.plus.aac.p.m4a'),
        (@album, 8, 'Just Used Music Again', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/46/32/11/463211e3-f5ca-f6a5-3214-dd9929552459/mzaf_14692396309662958864.plus.aac.p.m4a'),
        (@album, 9, 'Indigo', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c1/cc/88/c1cc8878-4817-d16c-b424-81bbc95a36f3/mzaf_18264411190838482323.plus.aac.p.m4a'),
        (@album, 10, 'Hopscotch (feat. Barney Bones & Rich Brian)', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f6/64/ec/f664ecc4-918f-b1ac-4e63-b85fdc80d38f/mzaf_7158699455877792766.plus.aac.p.m4a'),
        (@album, 11, 'Calculator', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/09/49/1809498b-e638-e656-f336-ca2db290b094/mzaf_12100492178080857590.plus.aac.p.m4a'),
        (@album, 12, 'La La Lost You', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/74/9e/ef/749eeff6-5b07-0899-c301-2959aadf33bb/mzaf_16505799655687481226.plus.aac.p.m4a'),
        (@album, 13, 'Hold Me Down', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/90/10/52/901052d8-f2a9-d80f-3a6a-02f5fc3fc2d4/mzaf_1434371092125859189.plus.aac.p.m4a'),
        (@album, 14, 'I Love You 3000 II', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/97/c9/9c/97c99c61-a55d-b917-6828-3a1ee5630c1b/mzaf_7469138797027786118.plus.aac.p.m4a'),
        (@album, 15, '2 The Face', 152, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d5/15/8d/d5158ddf-8168-00ed-55be-25dc9e073afd/mzaf_10096503137209373503.plus.aac.p.m4a'),
        (@album, 16, 'Gold Coast', 242, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0f/80/c9/0f80c991-ae04-d44a-22a0-f911d55e1965/mzaf_3300213047877210982.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Lana Del Rey - Ultraviolence Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Cruel World', 399, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/70/bf/3b/70bf3bb0-bceb-725d-fa5e-2c83023d89b2/mzaf_2615016716005373531.plus.aac.p.m4a'),
        (@album, 2, 'Ultraviolence', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ca/8c/e3/ca8ce3a5-45b0-40d5-b707-f8b0b1fbad7a/mzaf_17168035056813853867.plus.aac.p.m4a'),
        (@album, 3, 'Shades of Cool', 342, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4f/1e/94/4f1e9427-e4a7-82b8-6058-cd5f2b3d3d3d/mzaf_13696899592380091542.plus.aac.p.m4a'),
        (@album, 4, 'Brooklyn Baby', 352, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f8/fa/e5/f8fae5a9-98d9-c189-0ae3-bd1a75d8d51b/mzaf_11055930379400269583.plus.aac.p.m4a'),
        (@album, 5, 'West Coast', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6c/8c/c3/6c8cc387-4f8e-0727-6add-af38253bab81/mzaf_11688334206392129516.plus.aac.p.m4a'),
        (@album, 6, 'Sad Girl', 318, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/99/d7/dc/99d7dcb7-dec9-fd68-ce0c-292192c099b6/mzaf_13759420228350499786.plus.aac.p.m4a'),
        (@album, 7, 'Pretty When You Cry', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b3/77/98/b37798ae-6f49-b171-4efb-0980e35e4f90/mzaf_4231890843849739721.plus.aac.p.m4a'),
        (@album, 8, 'Money Power Glory', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/36/f0/ec/36f0ec5d-4924-f47c-8a3c-ffe47c304b89/mzaf_15670080970519955070.plus.aac.p.m4a'),
        (@album, 9, 'F****d My Way Up to the Top', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/40/f3/f4/40f3f499-322e-f32f-c87b-78ec55a528fe/mzaf_18181544798434772064.plus.aac.p.m4a'),
        (@album, 10, 'Old Money', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fd/13/05/fd130500-c2e6-beec-d3e4-4b7402ec6bff/mzaf_7737158647379832065.plus.aac.p.m4a'),
        (@album, 11, 'The Other Woman', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8e/ad/39/8ead3941-fd0f-608b-69b3-1b4a0a3d4377/mzaf_13770128070959627133.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Ariana Grande - eternal sunshine Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'intro (end of the world)', 92, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e9/44/09/e9440905-44ce-23d7-aef0-9cb5999fcce7/mzaf_10398157754763542360.plus.aac.p.m4a'),
        (@album, 2, 'bye', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8e/2d/62/8e2d62ff-1d77-886b-1189-7e143aea7f9f/mzaf_14738301067585400764.plus.aac.p.m4a'),
        (@album, 3, 'don''t wanna break up again', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/31/2e/59/312e59b8-3f75-a99b-c244-1a1f09eaff36/mzaf_11849007986098566542.plus.aac.p.m4a'),
        (@album, 4, 'Saturn Returns Interlude', 42, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/81/66/f4/8166f4fe-afc0-3988-725e-ad6a8d139255/mzaf_10005544714453475801.plus.aac.p.m4a'),
        (@album, 5, 'eternal sunshine', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ea/46/32/ea46327b-0016-29e5-2565-ce64c0274d84/mzaf_10872204424660760016.plus.aac.p.m4a'),
        (@album, 6, 'supernatural', 163, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a6/6a/1a/a66a1ad9-0992-a3fc-0e22-971705c5d601/mzaf_9974994543817695299.plus.aac.p.m4a'),
        (@album, 7, 'true story', 163, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b2/05/c1/b205c16d-189a-1a6a-3c4c-52164ce7b02b/mzaf_11192952760239131326.plus.aac.p.m4a'),
        (@album, 8, 'the boy is mine', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/30/df/e6/30dfe63f-a4d2-71d4-dc41-f5a5b0e2400a/mzaf_5266666742732874880.plus.aac.p.m4a'),
        (@album, 9, 'yes, and?', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e7/1b/44/e71b4474-f845-3a62-8c3b-ac9f1cde4fc6/mzaf_12778354544784808546.plus.aac.p.m4a'),
        (@album, 10, 'we can''t be friends (wait for your love)', 229, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/63/f1/45/63f1452d-5087-18b1-4426-52cd1f10bc06/mzaf_5211000209678891014.plus.aac.p.m4a'),
        (@album, 11, 'i wish i hated you', 154, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/71/59/e0/7159e0c4-9583-38bc-f3d9-348b5af39b2e/mzaf_11590783562964164919.plus.aac.p.m4a'),
        (@album, 12, 'imperfect for you', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3d/1c/c3/3d1cc3b5-33a2-6188-70f9-45e7c7fcde91/mzaf_4560021946568234863.plus.aac.p.m4a'),
        (@album, 13, 'ordinary things (feat. Nonna)', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/95/8a/b0/958ab071-94a3-a266-3e92-21184d30f7a8/mzaf_9209007184452629392.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Her''s - Invitation to Her''s Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Harvey', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d6/11/18/d6111876-451a-8b16-07a4-2c9e9718e17e/mzaf_5162471875229834970.plus.aac.p.m4a'),
        (@album, 2, 'Mannie''s Smile', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/95/96/bb/9596bb02-6da0-c837-12d3-1e23240c55c2/mzaf_4585674262532184540.plus.aac.p.m4a'),
        (@album, 3, 'If You Know What''s Right', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ca/7a/58/ca7a585b-3d3b-06d4-1997-c0ba9e6f5e06/mzaf_14769969456697069552.plus.aac.p.m4a'),
        (@album, 4, 'Carry the Doubt', 281, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f8/70/c4/f870c475-d8c8-17a4-2fe0-13e56eabe066/mzaf_7828056900441891133.plus.aac.p.m4a'),
        (@album, 5, 'Low Beam', 269, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b3/cd/8e/b3cd8ebb-662a-2a9d-d90a-5f396b18fa24/mzaf_5204158993473143398.plus.aac.p.m4a'),
        (@album, 6, 'Breathing Easy', 289, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/94/ee/b1/94eeb1cc-2bca-9498-2df3-9a288ebf9cbd/mzaf_16365020301472664643.plus.aac.p.m4a'),
        (@album, 7, 'Blue Lips', 222, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1d/fb/d7/1dfbd70d-1d3c-35a5-4459-cf8a42d770ae/mzaf_7687927234586206377.plus.aac.p.m4a'),
        (@album, 8, 'She Needs Him', 314, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/20/7d/6d/207d6dfd-fd34-93a0-931c-9e06e2ff9c7e/mzaf_3857487426902115925.plus.aac.p.m4a'),
        (@album, 9, 'Love on the Line (Call Now)', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bc/a6/80/bca68082-7d87-1d81-e866-7b28c3effbcf/mzaf_4734606636243850780.plus.aac.p.m4a'),
        (@album, 10, 'Don''t Think It Over', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/87/a7/a5/87a7a577-1a70-11d3-8dd4-c1333e286da3/mzaf_15373474224141971503.plus.aac.p.m4a'),
        (@album, 11, 'Under Wraps', 303, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fa/78/a6/fa78a6d1-ddd4-b487-3732-5a19800ecdd1/mzaf_5574126581558427743.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Beach House - Depression Cherry Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Levitation', 355, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/22/61/94/22619497-8711-7728-00d2-610dd91a5f25/mzaf_17920051987518094785.plus.aac.p.m4a'),
        (@album, 2, 'Sparks', 321, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cb/89/ce/cb89cecc-834e-15f8-d425-0108bedb4c26/mzaf_4981919957739170741.plus.aac.p.m4a'),
        (@album, 3, 'Space Song', 320, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/41/61/14/416114cc-282e-4c76-2808-a3eb9c3f973d/mzaf_6665874998714897722.plus.aac.p.m4a'),
        (@album, 4, 'Beyond Love', 265, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9a/ac/f7/9aacf7d1-193f-423e-a561-42076dc9499b/mzaf_16480346723599537784.plus.aac.p.m4a'),
        (@album, 5, '10:37', 229, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/90/35/2c/90352c28-ac7c-6623-35fb-831bcaa744b7/mzaf_11629871261784577582.plus.aac.p.m4a'),
        (@album, 6, 'PPP', 369, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a3/00/79/a30079fc-aa98-1b3e-aa98-313329dc2ecd/mzaf_3066637183745035498.plus.aac.p.m4a'),
        (@album, 7, 'Wildflower', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2b/a3/98/2ba39842-6bce-e1cb-0abf-5399fc73aaaf/mzaf_6656661897852076612.plus.aac.p.m4a'),
        (@album, 8, 'Bluebird', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f0/f3/e0/f0f3e056-189e-814d-fcaf-578aa061b68e/mzaf_4872465642891504366.plus.aac.p.m4a'),
        (@album, 9, 'Days of Candy', 376, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/92/46/a8/9246a83b-40e5-6c5d-f4be-754bff613d4b/mzaf_14003384802182086373.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Jhené Aiko - Sail Out Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'The Vapors (feat. Vince Staples)', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9c/3f/4a/9c3f4a79-9378-3ddf-1f5b-8b7642b9109c/mzaf_3054662413289527622.plus.aac.p.m4a'),
        (@album, 2, 'Bed Peace (feat. Childish Gambino)', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/90/d0/06/90d006b5-b480-0193-b06c-01f01a393e12/mzaf_15839276319276210348.plus.aac.p.m4a'),
        (@album, 3, 'Stay Ready (What a Life) [feat. Kendrick Lamar]', 383, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b4/e4/54/b4e454ab-096f-07ab-b720-fad68995581a/mzaf_7205036915612882452.plus.aac.p.m4a'),
        (@album, 4, 'Wth (feat. Ab-Soul)', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e2/bc/05/e2bc051f-3560-adca-c948-33213bb2b39d/mzaf_18080251855348557153.plus.aac.p.m4a'),
        (@album, 5, 'The Worst', 255, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0b/ef/6d/0bef6dee-c1bf-6b8c-5a6a-c79f0a828aec/mzaf_11115263306430126803.plus.aac.p.m4a'),
        (@album, 6, '3:16AM', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/67/e8/8d/67e88dad-6406-9eb4-e95d-c92821e8acbe/mzaf_16947460609965242125.plus.aac.p.m4a'),
        (@album, 7, 'Comfort Inn Ending (Freestyle)', 322, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/71/42/b0/7142b0e2-d594-3821-cd8e-c9b7274eb018/mzaf_1365959868252671132.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Drake - Nothing Was The Same Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Tuscan Leather', 366, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a2/67/eb/a267ebf0-b371-607f-4c96-73bd2f97d987/mzaf_7207546004152649116.plus.aac.p.m4a'),
        (@album, 2, 'Furthest Thing', 267, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d9/5e/b4/d95eb433-44a4-632e-f9b3-d7a50b93eae4/mzaf_4105302385743460076.plus.aac.p.m4a'),
        (@album, 3, 'Started From the Bottom', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8a/a9/ad/8aa9ad46-cd3a-a72f-c325-f6d4be150d95/mzaf_13219736619442703133.plus.aac.p.m4a'),
        (@album, 4, 'Wu-Tang Forever', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/28/0e/52280e3b-8e45-ef62-4c46-99735c37d33d/mzaf_6074783982405512072.plus.aac.p.m4a'),
        (@album, 5, 'Own It', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a0/f3/af/a0f3aff5-3951-d3cc-2d9c-5315191574dc/mzaf_14155515716727930741.plus.aac.p.m4a'),
        (@album, 6, 'Worst Behavior', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f8/8e/44/f88e44a7-4336-c888-fbae-1a9f88dcefdf/mzaf_18181940531921551305.plus.aac.p.m4a'),
        (@album, 7, 'From Time (feat. Jhene Aiko)', 322, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/98/dd/53/98dd53d7-77f9-ff90-3741-6879c98f1a48/mzaf_7216058095280714956.plus.aac.p.m4a'),
        (@album, 8, 'Hold On, We''re Going Home (feat. Majid Jordan)', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/47/d4/3f/47d43f7d-d4d0-b6cf-1a75-232d111900e5/mzaf_6378069998933425888.plus.aac.p.m4a'),
        (@album, 9, 'Connect', 296, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e1/13/bd/e113bdcb-9311-1987-5cbc-83b9b7354e7b/mzaf_8394588696631191391.plus.aac.p.m4a'),
        (@album, 10, 'The Language', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/32/77/2d/32772da3-d3ac-afb8-b4ac-c5cb7bc0980a/mzaf_18395531474851676569.plus.aac.p.m4a'),
        (@album, 11, '305 To My City (feat. Detail)', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ce/3c/28/ce3c28e9-b7ba-f6a6-2c90-875ebe9919a8/mzaf_14415532640726969941.plus.aac.p.m4a'),
        (@album, 12, 'Too Much', 262, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fe/1d/7a/fe1d7a48-f292-6677-cb5c-6746f8e3009a/mzaf_15568421188680467853.plus.aac.p.m4a'),
        (@album, 13, 'Pound Cake / Paris Morton Music 2 (feat. JAŸ-Z)', 434, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/67/12/39/6712393a-4a93-3534-2acc-e89513999cc8/mzaf_10310651372727865752.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Omar Apollo - Apolonio Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'I''m Amazing', 143, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b4/3b/ab/b43babc7-5c59-fdc1-a4a1-99833c46aa23/mzaf_15522716881591990839.plus.aac.p.m4a'),
        (@album, 2, 'Kamikaze', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fa/63/37/fa6337da-b8df-e706-9fb5-54ded3f425d7/mzaf_4537736995521268750.plus.aac.p.m4a'),
        (@album, 3, 'Want U Around (feat. Ruel)', 248, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ec/80/c5/ec80c59d-398f-35ad-cd12-66581c8d7f3f/mzaf_1021443376023172513.plus.aac.p.m4a'),
        (@album, 4, 'Stayback', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ed/9b/95/ed9b9544-1e11-8550-51d3-febeb3084c5d/mzaf_6738246744683637503.plus.aac.p.m4a'),
        (@album, 5, 'Hey Boy (feat. Kali Uchis)', 102, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/98/22/af/9822af28-83df-d5b6-391e-fb97baf1fbf3/mzaf_13950634700749592677.plus.aac.p.m4a'),
        (@album, 6, 'Dos Uno Nueve (219)', 187, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/62/14/36/62143679-83c6-53d7-e5b6-59fed96646b0/mzaf_14577933786882629168.plus.aac.p.m4a'),
        (@album, 7, 'Useless', 184, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0d/88/78/0d887857-ba1a-8b20-cdb0-630d5a66774f/mzaf_4886139993459592471.plus.aac.p.m4a'),
        (@album, 8, 'Bi Fren', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cb/6e/e4/cb6ee47a-085f-d678-56b5-7d31c68f6ef9/mzaf_11795955427206620169.plus.aac.p.m4a'),
        (@album, 9, 'The Two of Us', 152, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8e/23/98/8e23986a-d030-29b7-7ca7-6b27904db6cb/mzaf_18298887774152481707.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Childish Gambino - Camp Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Outside', 270, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/1f/7b/521f7bf6-9518-b579-49da-8c68d4070500/mzaf_8938115885590139287.plus.aac.p.m4a'),
        (@album, 2, 'Fire Fly', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1f/96/15/1f961512-621a-31d4-c795-b94eb949fe6c/mzaf_15407055682393076631.plus.aac.p.m4a'),
        (@album, 3, 'Bonfire', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2d/16/8b/2d168b95-0342-0383-9de4-2e8382bc9730/mzaf_16913284329655234218.plus.aac.p.m4a'),
        (@album, 4, 'All the Shine', 346, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/7c/3f/5f7c3fe6-3e4d-317c-0240-72d16be8baed/mzaf_5826829391535277560.plus.aac.p.m4a'),
        (@album, 5, 'Letter Home', 104, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9c/a4/4c/9ca44cd9-3e9c-a238-1028-4d125374042c/mzaf_8075503992837180324.plus.aac.p.m4a'),
        (@album, 6, 'Heartbeat', 266, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3c/b1/0c/3cb10cb5-2017-884e-f4d1-f41f5af421ae/mzaf_3561904962075461337.plus.aac.p.m4a'),
        (@album, 7, 'Backpackers', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/43/ad/2d/43ad2d53-416d-4b9e-aacf-c1c9e153f3b9/mzaf_9928570085382545033.plus.aac.p.m4a'),
        (@album, 8, 'Les', 317, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fd/27/4f/fd274fcc-f13b-9836-ccd1-2b98a81cffbc/mzaf_1478268072062436819.plus.aac.p.m4a'),
        (@album, 9, 'Hold You Down', 293, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/58/bc/52/58bc52c5-06a2-2698-0409-eed287a41c99/mzaf_1443872012133713746.plus.aac.p.m4a'),
        (@album, 10, 'Kids', 298, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1f/6c/69/1f6c69d3-3368-9de8-ba59-97cc3a66994b/mzaf_8528606215561104836.plus.aac.p.m4a'),
        (@album, 11, 'You See Me', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6d/46/41/6d464192-bd9a-2e27-34a7-e174eb2acc75/mzaf_4273178163417498533.plus.aac.p.m4a'),
        (@album, 12, 'Sunrise', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7f/e5/f0/7fe5f0f1-4520-de2f-fdbb-b6f0d07a8426/mzaf_14206234156814833954.plus.aac.p.m4a'),
        (@album, 13, 'That Power', 462, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8a/38/87/8a3887b9-8748-c004-978a-2eb731882830/mzaf_2880140301106528803.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Mac DeMarco - 2 Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Cooking Up Something Good', 161, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/fb/a7/5ffba7fb-85e4-70b7-ad05-f35a1910ca47/mzaf_3523318096897528944.plus.aac.p.m4a'),
        (@album, 2, 'Dreaming', 147, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/49/8d/da/498ddad5-244d-0f71-e361-2c6e24e72b96/mzaf_18294685987970915975.plus.aac.p.m4a'),
        (@album, 3, 'Freaking Out the Neighborhood', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/90/a8/13/90a81362-1e20-f296-3554-f8dc647fb092/mzaf_13147537885131194890.plus.aac.p.m4a'),
        (@album, 4, 'Annie', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/15/67/ec/1567ece4-f017-4903-b52f-339f9f364ca5/mzaf_18253174164234069120.plus.aac.p.m4a'),
        (@album, 5, 'Ode to Viceroy', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fa/06/ba/fa06ba2f-842d-74bf-7df2-616b0a153a19/mzaf_12599928058864444600.plus.aac.p.m4a'),
        (@album, 6, 'Robson Girl', 176, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/91/d4/f7/91d4f708-4d21-9d6e-5a6b-8a57e05c2ad2/mzaf_17940513472374427294.plus.aac.p.m4a'),
        (@album, 7, 'The Stars Keep On Calling My Name', 143, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/61/18/c4/6118c4db-a019-18c1-c242-651b9e4bdd0d/mzaf_13313412474395596281.plus.aac.p.m4a'),
        (@album, 8, 'My Kind of Woman', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7e/bf/72/7ebf72cd-fc0b-c9e6-5d49-055340bebb79/mzaf_13109146140882259169.plus.aac.p.m4a'),
        (@album, 9, 'Boe Zaah', 101, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/98/ca/9498ca96-bb37-7ec4-2be2-96a9e3b3258b/mzaf_18408254296457773290.plus.aac.p.m4a'),
        (@album, 10, 'Sherrill', 150, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ae/4a/ba/ae4aba23-e6ca-3fbe-f40c-2a8422841e12/mzaf_13890110289002005807.plus.aac.p.m4a'),
        (@album, 11, 'Still Together', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e2/46/ee/e246ee67-ccf5-4121-0f8d-2a985bd0d0bb/mzaf_1265995662854408183.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Paramore - Paramore Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Fast In My Car', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bd/48/33/bd483335-5d6d-54ef-f17d-210678fd0488/mzaf_6967275472564570403.plus.aac.p.m4a'),
        (@album, 2, 'Now', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1d/69/d7/1d69d702-3688-1075-5a56-ddf5dd942f6f/mzaf_9866926621499799115.plus.aac.p.m4a'),
        (@album, 3, 'Grow Up', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6d/16/da/6d16da36-2e31-a739-4f40-d9785e44e184/mzaf_6789647649963175422.plus.aac.p.m4a'),
        (@album, 4, 'Daydreaming', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/25/56/4c/25564c5a-e21e-5a91-c112-b2d665ca346c/mzaf_7134720530124667902.plus.aac.p.m4a'),
        (@album, 5, 'Interlude: Moving On', 90, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a3/fd/a2/a3fda226-a43c-d937-0086-f1e57a4d1fd9/mzaf_4379649807095347748.plus.aac.p.m4a'),
        (@album, 6, 'Ain''t It Fun', 297, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/70/32/af/7032af75-739e-92a0-06d2-57cfe24b764f/mzaf_13313070376586254935.plus.aac.p.m4a'),
        (@album, 7, 'Part II', 281, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/65/ca/77/65ca777b-6d4a-5754-d816-d089c8432b58/mzaf_18045522315933415620.plus.aac.p.m4a'),
        (@album, 8, 'Last Hope', 310, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2d/f6/fe/2df6fe5b-f57c-5a0e-2144-85978b826711/mzaf_3551721453779513514.plus.aac.p.m4a'),
        (@album, 9, 'Still Into You', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/eb/a5/2b/eba52b2a-4b67-feec-d164-18d62272389b/mzaf_9008510425763008488.plus.aac.p.m4a'),
        (@album, 10, 'Anklebiters', 138, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6e/30/68/6e306865-c55a-0d74-f176-51f2fcac4b5f/mzaf_16218310054483585680.plus.aac.p.m4a'),
        (@album, 11, 'Interlude: Holiday', 70, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bb/c2/a7/bbc2a716-e93f-794c-480e-7dbf23641943/mzaf_13976394780643839948.plus.aac.p.m4a'),
        (@album, 12, 'Proof', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8a/b7/ee/8ab7eea6-2057-2753-d87a-316cd5b237c9/mzaf_3333211168404872417.plus.aac.p.m4a'),
        (@album, 13, 'Hate To See Your Heart Break', 309, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/84/88/02/84880279-bf19-7822-f741-f6eef72ba3c3/mzaf_2042417528314293974.plus.aac.p.m4a'),
        (@album, 14, '(One of Those) Crazy Girls', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/62/61/63/62616316-3fa4-c9fa-7f90-13d7eee44c38/mzaf_6443458356365829223.plus.aac.p.m4a'),
        (@album, 15, 'Interlude: I''m Not Angry Anymore', 53, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cf/e5/22/cfe52240-2756-1f19-e6ce-845b2ccb9c4b/mzaf_1062026226318355561.plus.aac.p.m4a'),
        (@album, 16, 'Be Alone', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/30/39/d3/3039d356-8dea-05eb-5460-0efcf965c6fa/mzaf_299229426127704570.plus.aac.p.m4a'),
        (@album, 17, 'Future', 473, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ee/8f/71/ee8f717e-2caf-ee90-f2d1-aec3c6c7d3cd/mzaf_17751376117133999596.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'beabadoobee - Beatopia Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Beatopia Cultsong', 152, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ba/b1/d8/bab1d8c0-324b-f8f9-4397-e2298710f3b8/mzaf_9376554292610697244.plus.aac.p.m4a'),
        (@album, 2, '10:36', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/55/59/1f/55591fcb-867a-8e4c-976d-081b10d96d79/mzaf_12025630440650283603.plus.aac.p.m4a'),
        (@album, 3, 'Sunny Day', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/51/27/24/512724c6-b302-8340-33f7-1fe533768e05/mzaf_15768586301382131929.plus.aac.p.m4a'),
        (@album, 4, 'See you Soon', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2c/1b/06/2c1b06d1-4d4e-7ea3-5ea4-36f72fb1fea7/mzaf_1646612368060030832.plus.aac.p.m4a'),
        (@album, 5, 'Ripples', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a3/41/05/a3410520-83a0-70e7-2074-bbba491040e9/mzaf_11352283929976316511.plus.aac.p.m4a'),
        (@album, 6, 'The Perfect Pair', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5c/b1/2e/5cb12e2a-0591-cfe3-58e1-397522db385e/mzaf_17061270472463035816.plus.aac.p.m4a'),
        (@album, 7, 'Broken Cd', 170, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/78/82/00/78820023-eb83-5356-d40b-a9dcbe1280f1/mzaf_6076678259137095350.plus.aac.p.m4a'),
        (@album, 8, 'Talk', 158, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7b/90/8f/7b908f1c-a8b1-4b96-22ca-a5be2cf98f42/mzaf_4707609357668168579.plus.aac.p.m4a'),
        (@album, 9, 'Lovesong', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a4/04/16/a4041669-18bc-ed01-0009-585c6f02867a/mzaf_3378360614874860544.plus.aac.p.m4a'),
        (@album, 10, 'Pictures of Us', 279, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f5/0a/10/f50a10f4-97f2-91db-db2f-90847b042756/mzaf_5216034210883400761.plus.aac.p.m4a'),
        (@album, 11, 'Fairy Song', 164, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2f/21/92/2f2192c0-dcb0-c43b-4d3b-fc5a900f4faa/mzaf_6130027899029838015.plus.aac.p.m4a'),
        (@album, 12, 'Don’t Get the Deal', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/95/70/1d/95701d51-b639-aed5-7047-45c697897860/mzaf_7211400870175853509.plus.aac.p.m4a'),
        (@album, 13, 'Tinkerbell Is Overrated', 228, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c1/58/dc/c158dcb5-e07c-b93c-a39a-b6497c1cda6d/mzaf_17326614694419464833.plus.aac.p.m4a'),
        (@album, 14, 'You’re Here That’s the Thing', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c5/f1/9e/c5f19eb4-70b7-c35d-40ba-4fc1826f493f/mzaf_7371511178963055047.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Smiths - The Queen Is Dead Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'The Queen Is Dead', 385, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/04/6f/52046f81-4531-b2d8-3727-be2046354381/mzaf_14364169042073077301.plus.aac.p.m4a'),
        (@album, 2, 'Frankly, Mr. Shankly', 139, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ac/59/99/ac599974-226d-0a6d-70ed-e141da6b29ae/mzaf_5591581770428210340.plus.aac.p.m4a'),
        (@album, 3, 'I Know It''s Over', 350, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/19/bc/48/19bc48e0-ca37-3720-e361-1f52ab4e8056/mzaf_4827638567725072885.plus.aac.p.m4a'),
        (@album, 4, 'Never Had No One Ever', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/96/df/aa/96dfaac6-f941-a31c-cb18-bf44e1ced89d/mzaf_11377029450602406688.plus.aac.p.m4a'),
        (@album, 5, 'Cemetry Gates', 161, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dc/05/97/dc0597cc-597b-6395-abc5-a1d9ce81e6bc/mzaf_6198674101549609937.plus.aac.p.m4a'),
        (@album, 6, 'Bigmouth Strikes Again', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/db/76/d5/db76d58b-74a8-6356-96bb-0261ff2dc052/mzaf_17458716525709998670.plus.aac.p.m4a'),
        (@album, 7, 'The Boy with the Thorn In His Side', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3d/9f/33/3d9f3302-af1f-0df2-2614-e4a0a127a8c9/mzaf_4695363399557181162.plus.aac.p.m4a'),
        (@album, 8, 'Vicar In a Tutu', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cf/43/d4/cf43d439-bb5a-a619-de41-269ee27735f6/mzaf_9029119757890164501.plus.aac.p.m4a'),
        (@album, 9, 'There Is a Light That Never Goes Out', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4e/c9/1d/4ec91df8-8524-b6ac-812c-fb38054be09d/mzaf_3253228293752173874.plus.aac.p.m4a'),
        (@album, 10, 'Some Girls Are Bigger Than Others', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/63/ef/21/63ef21f4-6f2d-8f14-b06b-2afc9730a85b/mzaf_15384574213434465485.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Bryson Tiller - A N N I V E R S A R Y Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Years Go By', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/21/d0/d1/21d0d1e6-5b0b-6a5f-b980-15e88b6c6c5b/mzaf_6222975572121210370.plus.aac.p.m4a'),
        (@album, 2, 'Always Forever', 170, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/86/c4/c0/86c4c0b3-a394-7ecf-e3d6-06293736266a/mzaf_14366249716878665057.plus.aac.p.m4a'),
        (@album, 3, 'I''m Ready For You', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a0/b6/04/a0b6046c-c546-a791-927d-29966f3a5c69/mzaf_13705453826739311647.plus.aac.p.m4a'),
        (@album, 4, 'Things Change', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b9/ed/13/b9ed134f-2073-3cd1-98fb-e18f35d370fd/mzaf_605141332701126917.plus.aac.p.m4a'),
        (@album, 5, 'Timeless Interlude', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/75/e7/30/75e7301a-162e-8e37-b058-5ee861596b45/mzaf_817752939819006017.plus.aac.p.m4a'),
        (@album, 6, 'Sorrows', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b7/14/a0/b714a033-4742-5ba2-df16-2d662e6bcb35/mzaf_5553305638459470956.plus.aac.p.m4a'),
        (@album, 7, 'Inhale', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fb/c2/8c/fbc28c12-70f2-ba22-26b0-80f787338009/mzaf_3592824183451277988.plus.aac.p.m4a'),
        (@album, 8, 'Outta Time (feat. Drake)', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b6/df/96/b6df9660-9028-fd4a-d4a7-4e81b220ce35/mzaf_9878762408772498620.plus.aac.p.m4a'),
        (@album, 9, 'Keep Doing What You''re Doing', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/53/4d/f3/534df314-db4b-9693-9ced-ea18e5245c9f/mzaf_8156563037728126135.plus.aac.p.m4a'),
        (@album, 10, 'Next To You', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/62/8c/49/628c4972-7ea0-2731-3336-406291a95255/mzaf_12638763809083137728.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Weeknd - Starboy Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Starboy (feat. Daft Punk)', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/11/71/d6/1171d6ad-3c96-e027-2af6-58028426588c/mzaf_15137631797407745471.plus.aac.p.m4a'),
        (@album, 2, 'Party Monster', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/37/15/c0/3715c0eb-a4a1-0418-4878-f55ed1ce7649/mzaf_9895791806045730359.plus.aac.p.m4a'),
        (@album, 3, 'False Alarm', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/df/5e/37/df5e37a5-8109-8774-a69b-d3eea63b4dba/mzaf_16552955584763076759.plus.aac.p.m4a'),
        (@album, 4, 'Reminder', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3c/ed/2b/3ced2b18-e2a1-bee5-fba5-5615e35d94d9/mzaf_6009855337406075459.plus.aac.p.m4a'),
        (@album, 5, 'Rockin’', 233, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/14/57/cf/1457cf78-6c7c-b738-2fba-ad23284365d3/mzaf_14765790082550942571.plus.aac.p.m4a'),
        (@album, 6, 'Secrets', 266, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ee/b1/ed/eeb1ed4f-d75b-d599-946f-ff082a87ae14/mzaf_9618230753274113897.plus.aac.p.m4a'),
        (@album, 7, 'True Colors', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1e/79/e1/1e79e128-f95b-0d5a-838f-9e75ef4e4431/mzaf_3110052704160092629.plus.aac.p.m4a'),
        (@album, 8, 'Stargirl Interlude (feat. Lana Del Rey)', 112, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e5/2e/b5/e52eb50c-f64a-33fa-5320-e88e732bce9c/mzaf_7957856919968256868.plus.aac.p.m4a'),
        (@album, 9, 'Sidewalks (feat. Kendrick Lamar)', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5c/5c/16/5c5c163d-0c22-3e67-918b-59be10752351/mzaf_12703892453334512018.plus.aac.p.m4a'),
        (@album, 10, 'Six Feet Under', 238, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ad/47/d9/ad47d99b-3826-2f85-fa64-03aba4ddf2d3/mzaf_365776660976782613.plus.aac.p.m4a'),
        (@album, 11, 'Love To Lay', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/17/6c/b6/176cb63e-870a-1593-1e87-21cc8ded4659/mzaf_18340543189075461915.plus.aac.p.m4a'),
        (@album, 12, 'A Lonely Night', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7e/c9/4b/7ec94b46-4649-5856-1a50-11cb3ea1d445/mzaf_6052324394701589451.plus.aac.p.m4a'),
        (@album, 13, 'Attention', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d0/02/ea/d002ea66-e402-bcff-0e42-5c9a2cf64930/mzaf_4079973877587648089.plus.aac.p.m4a'),
        (@album, 14, 'Ordinary Life', 222, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c9/7f/83/c97f8355-1b14-fd2d-d9b8-725174922379/mzaf_9990931958146165492.plus.aac.p.m4a'),
        (@album, 15, 'Nothing Without You', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/ab/ec/08abecdc-4cf3-53e2-a187-dac4acafdfa4/mzaf_10295782588602556837.plus.aac.p.m4a'),
        (@album, 16, 'All I Know (feat. Future)', 321, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/24/1a/72/241a7234-2a09-0902-2168-60991031ec13/mzaf_3267257610569336908.plus.aac.p.m4a'),
        (@album, 17, 'Die For You', 260, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/87/d8/37/87d8378f-9e83-d456-8ed8-3fb84a8a61d7/mzaf_4075605077089564813.plus.aac.p.m4a'),
        (@album, 18, 'I Feel It Coming (feat. Daft Punk)', 269, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e5/81/e4/e581e42e-d7c0-41cd-0255-43a7bb4b9090/mzaf_11040706153598090279.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Melanie Martinez - Cry Baby Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Cry Baby', 239, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e3/4d/8c/e34d8c9a-92bf-29d8-93a0-9afb5b875071/mzaf_2294918289613245570.plus.aac.p.m4a'),
        (@album, 2, 'Dollhouse', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/17/d4/65/17d4651e-62ba-bae9-2df2-5a2166ab4ae4/mzaf_12674585356542883419.plus.aac.p.m4a'),
        (@album, 3, 'Sippy Cup', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d5/66/00/d56600cd-312b-86bf-a0d7-15cf87c3a806/mzaf_7610442964444094876.plus.aac.p.m4a'),
        (@album, 4, 'Carousel', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cb/b0/77/cbb077ca-f462-1fb7-e090-fda48a650b97/mzaf_10716466801823717632.plus.aac.p.m4a'),
        (@album, 5, 'Alphabet Boy', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d4/71/cc/d471cca3-264c-443a-0aca-d8dcae6adaac/mzaf_9034220211493549736.plus.aac.p.m4a'),
        (@album, 6, 'Soap', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/24/a2/9f/24a29f0d-d8c3-2e84-2ecf-bc7dbef31b40/mzaf_6975471876535828891.plus.aac.p.m4a'),
        (@album, 7, 'Training Wheels', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e5/3e/3f/e53e3f31-f07a-d05b-ad4a-21fb1c23f002/mzaf_13214801647319226104.plus.aac.p.m4a'),
        (@album, 8, 'Pity Party', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/af/71/ce/af71ce4c-5cec-0315-44f3-365e587c0d0f/mzaf_15307047384381070390.plus.aac.p.m4a'),
        (@album, 9, 'Tag, You''re It', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/82/fc/ee/82fceed3-cc61-c103-bad4-14e0b98cd500/mzaf_12041392493519232521.plus.aac.p.m4a'),
        (@album, 10, 'Milk and Cookies', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/69/b6/8b/69b68bb1-e9a2-bcb4-f871-0f2234d3beaf/mzaf_11646230631061238820.plus.aac.p.m4a'),
        (@album, 11, 'Pacify Her', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c1/1d/24/c11d24db-e411-6acf-d7b1-d033d62251ce/mzaf_1118594190737087866.plus.aac.p.m4a'),
        (@album, 12, 'Mrs. Potato Head', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/37/a1/19/37a11915-a549-4765-987b-461bd8b9db1d/mzaf_5571527435480821417.plus.aac.p.m4a'),
        (@album, 13, 'Mad Hatter', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/03/a7/fe/03a7feb6-ef34-83f4-01b5-ed70dfebaf7c/mzaf_11791955669343374861.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Justin Bieber - Believe Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'All Around the World (feat. Ludacris)', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/78/58/2f/78582f49-64a5-d66a-547b-1f4c292780be/mzaf_17665043077610089214.plus.aac.p.m4a'),
        (@album, 2, 'Boyfriend', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c4/e5/71/c4e5714a-52e9-596b-1b9b-d3b200c36601/mzaf_7204027883479113371.plus.aac.p.m4a'),
        (@album, 3, 'As Long As You Love Me (feat. Big Sean)', 229, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ae/12/a6/ae12a609-3753-7bea-b816-ba5fc7756005/mzaf_15756886940577978021.plus.aac.p.m4a'),
        (@album, 4, 'Catching Feelings', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/44/cd/06/44cd06f9-e3e8-1622-208b-a8bdb51f87ba/mzaf_1370319166574377454.plus.aac.p.m4a'),
        (@album, 5, 'Take You', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/0a/3c/040a3c20-137d-acc5-1760-7317ba607505/mzaf_16437086429062360715.plus.aac.p.m4a'),
        (@album, 6, 'Right Here (feat. Drake)', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f9/70/70/f9707091-6b6e-abb3-72de-b269522bb19f/mzaf_8259293126886762442.plus.aac.p.m4a'),
        (@album, 7, 'Fall', 248, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ad/bb/0f/adbb0fab-bf9d-3230-d9a0-1e4063eba313/mzaf_373228875953013388.plus.aac.p.m4a'),
        (@album, 8, 'Die In Your Arms', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ad/8e/ab/ad8eaba9-eef3-d90d-75cd-bb334294c193/mzaf_13434259348192777203.plus.aac.p.m4a'),
        (@album, 9, 'Thought of You', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/45/17/d8/4517d81b-1cdc-7aca-4a5e-c462e0139419/mzaf_4149292207848006368.plus.aac.p.m4a'),
        (@album, 10, 'Beauty and a Beat (feat. Nicki Minaj)', 228, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/de/1c/89/de1c8933-76c3-ab04-2823-613095558263/mzaf_8803063399809023167.plus.aac.p.m4a'),
        (@album, 11, 'One Love', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e1/2c/c3/e12cc3a5-1b80-da21-6673-17838550cee7/mzaf_13581299704604747600.plus.aac.p.m4a'),
        (@album, 12, 'Be Alright', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4e/a9/ad/4ea9ad4c-6ec4-fd15-d57c-8997de41acde/mzaf_13372384789893086187.plus.aac.p.m4a'),
        (@album, 13, 'Believe', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/78/ca/5f/78ca5fc4-b1c4-139c-be40-d726a582b13b/mzaf_9347258965622006382.plus.aac.p.m4a'),
        (@album, 14, 'Love Me Like You Do', 279, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f0/76/e5/f076e5d3-74b8-96ce-8c01-3ba37480c4c2/mzaf_9725839272709925990.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Kooks - Inside In / Inside Out Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Seaside', 99, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d9/57/10/d95710be-8c81-2409-e8e5-f926db0a9f16/mzaf_6929873218807685098.plus.aac.p.m4a'),
        (@album, 2, 'See the World', 158, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c2/ad/0e/c2ad0e26-98b6-6154-a8b2-4c22ff17d870/mzaf_9997270205773368540.plus.aac.p.m4a'),
        (@album, 3, 'Sofa Song', 133, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/14/0e/5f140e29-8cd4-2e09-ea96-c2fa3e28d1a1/mzaf_1554656831929139266.plus.aac.p.m4a'),
        (@album, 4, 'Eddie''s Gun', 133, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/40/a6/ba/40a6baca-4b61-27de-cf0d-8467d5759b0d/mzaf_6759331015637629222.plus.aac.p.m4a'),
        (@album, 5, 'Ooh La', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/58/75/7f/58757f6f-33d8-9a77-eeff-efd6233c5983/mzaf_3859808073076934107.plus.aac.p.m4a'),
        (@album, 6, 'You Don''t Love Me', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/90/65/c9/9065c9bc-122e-d3ec-5fca-14bb37589e2d/mzaf_16197094321325390730.plus.aac.p.m4a'),
        (@album, 7, 'She Moves In Her Own Way', 169, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/81/9c/2c/819c2c45-a4a1-99ce-49dd-5fa509cb4e2e/mzaf_3763854230109372099.plus.aac.p.m4a'),
        (@album, 8, 'Matchbox', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/da/eb/9a/daeb9acc-5411-9210-0c6f-622b110299ea/mzaf_3679630161583376975.plus.aac.p.m4a'),
        (@album, 9, 'Naive', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ca/1e/23/ca1e235d-00a1-a303-3aec-31162469f0f0/mzaf_5531109067547919554.plus.aac.p.m4a'),
        (@album, 10, 'I Want You', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5e/a1/74/5ea17442-0c28-e014-e171-7ec316225030/mzaf_15055368979214188647.plus.aac.p.m4a'),
        (@album, 11, 'If Only', 121, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/22/b6/d7/22b6d7b9-d4b9-a5a1-f83c-6c9d3cfbb222/mzaf_6332590892102198863.plus.aac.p.m4a'),
        (@album, 12, 'Jackie Big T**s', 153, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/41/e6/39/41e639cc-012e-4778-7e30-0dc2e98b97e0/mzaf_1204195887086945052.plus.aac.p.m4a'),
        (@album, 13, 'Time Awaits', 309, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/37/e7/5a/37e75aa5-11f7-0057-981c-5f7aab38bf82/mzaf_1088006784127145565.plus.aac.p.m4a'),
        (@album, 14, 'Got No Love', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c5/62/d2/c562d243-6cee-4b08-c795-68f68cbef443/mzaf_10323817950200967378.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Drake - If You''re Reading This It''s Too Late Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Legend', 242, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/68/02/3b/68023ba0-0f1a-7310-87ab-3d9cad681b20/mzaf_10277585398999527714.plus.aac.p.m4a'),
        (@album, 2, 'Energy', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/51/a1/30/51a130db-4652-4631-244a-d3e9de7d2a7b/mzaf_6014613304874008492.plus.aac.p.m4a'),
        (@album, 3, '10 Bands', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/99/3d/40/993d4032-09c2-9c9f-9872-85893cdce3f0/mzaf_14827438121760408681.plus.aac.p.m4a'),
        (@album, 4, 'Know Yourself', 276, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/06/47/e4/0647e407-32b5-7a26-18fb-3c972a724c43/mzaf_17459472232357740292.plus.aac.p.m4a'),
        (@album, 5, 'No Tellin''', 311, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ef/69/e4/ef69e4ed-e35a-a712-1773-3743403e067f/mzaf_10652484164634703571.plus.aac.p.m4a'),
        (@album, 6, 'Madonna', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2f/3d/f2/2f3df229-712b-201a-7d14-dbae1779e23e/mzaf_3321214671002338579.plus.aac.p.m4a'),
        (@album, 7, '6 God', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/21/33/f7/2133f7f7-8ff6-c7e7-dc7e-80a331c78c90/mzaf_9932425907203842305.plus.aac.p.m4a'),
        (@album, 8, 'Star67', 295, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5d/8e/99/5d8e9932-1902-bd33-92e9-c07163e6418a/mzaf_2987139433213336733.plus.aac.p.m4a'),
        (@album, 9, 'Preach (feat. PARTYNEXTDOOR)', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/89/ce/0e/89ce0e94-bd80-d663-f850-b8ce1dd87cd0/mzaf_1677542350023213408.plus.aac.p.m4a'),
        (@album, 10, 'Wednesday Night Interlude (feat. PARTYNEXTDOOR)', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/71/bb/56/71bb56d3-82ee-ef31-0797-0f0467403f1c/mzaf_13341693580123044881.plus.aac.p.m4a'),
        (@album, 11, 'Used To (feat. Lil Wayne)', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/85/9a/1a/859a1a04-e011-e341-7494-eec1ec6481c4/mzaf_17274728727911337055.plus.aac.p.m4a'),
        (@album, 12, '6 Man', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b3/2a/d0/b32ad08a-cab9-8dae-5028-e603126b632e/mzaf_4190504055268112357.plus.aac.p.m4a'),
        (@album, 13, 'Now & Forever', 281, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c6/f3/3b/c6f33b0e-b446-508a-c32e-ad9019053488/mzaf_14436803578194252390.plus.aac.p.m4a'),
        (@album, 14, 'Company (feat. Travi$ Scott)', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e8/c7/23/e8c72303-7780-de52-cc3b-15d90ba6c0ee/mzaf_17397434328575929771.plus.aac.p.m4a'),
        (@album, 15, 'You & The 6', 265, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/da/0c/5f/da0c5f60-ad8b-254f-b97f-2849f23d9b30/mzaf_4945437374366557890.plus.aac.p.m4a'),
        (@album, 16, 'Jungle', 320, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/0a/2c/6b0a2ce7-8246-d204-abad-3a48142f8751/mzaf_2917837476126060611.plus.aac.p.m4a'),
        (@album, 17, '6PM In New York', 283, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e8/21/72/e821726f-0d26-1cf0-1567-418837765efa/mzaf_16398484871843281069.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'N.E.R.D - In Search Of... Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Lapdance (feat. Vita & Lee Harvey)', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a5/75/10/a57510d3-be53-1357-6016-b6b3fa995c5a/mzaf_6176916066606386833.plus.aac.p.m4a'),
        (@album, 2, 'Things Are Getting Better', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ba/ce/c8/bacec8fa-b392-11d8-7306-9e74f1990bfd/mzaf_7028883744117603029.plus.aac.p.m4a'),
        (@album, 3, 'Brain', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/df/03/b7/df03b704-c4dd-f2f7-29a6-c5a161b3944c/mzaf_14633816272106746512.plus.aac.p.m4a'),
        (@album, 4, 'Provider', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/98/31/5f983156-1b49-17e7-4a36-421052f97431/mzaf_3918722006797014876.plus.aac.p.m4a'),
        (@album, 5, 'Truth Or Dare (feat. Kelis & Pusha T)', 263, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c5/e5/21/c5e521bc-ad22-a529-2584-dd8854ad44bd/mzaf_9566489681067095960.plus.aac.p.m4a'),
        (@album, 6, 'Tape You', 291, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1a/4f/f8/1a4ff8e8-f0db-96d4-a533-f125b55532c7/mzaf_14685322339078136888.plus.aac.p.m4a'),
        (@album, 7, 'Run To the Sun', 292, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f7/3d/cb/f73dcb2f-8a50-c384-a42f-b11de82f2be5/mzaf_9512814008961328061.plus.aac.p.m4a'),
        (@album, 8, 'Baby Doll', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/93/ad/6f/93ad6f6d-3da3-656a-0ec8-0e1840aca67f/mzaf_9879991028085436540.plus.aac.p.m4a'),
        (@album, 9, 'Am I High (feat. Malice)', 289, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/f5/32/6bf532b5-f2da-40de-727a-ba1d6b5876ae/mzaf_14741740367455143382.plus.aac.p.m4a'),
        (@album, 10, 'Rock Star', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/91/cc/4b/91cc4b62-9b1b-ae8c-31bb-c44f7ad8d63b/mzaf_10151506289654368638.plus.aac.p.m4a'),
        (@album, 11, 'Bobby James', 376, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7f/92/b2/7f92b2fd-029d-7b04-dea0-61acd5f62fe4/mzaf_3027515494841142668.plus.aac.p.m4a'),
        (@album, 12, 'Stay Together', 303, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/85/74/e9/8574e9eb-c778-5e68-20a2-59a7be4a1e6d/mzaf_4451679357092707036.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Tears For Fears - Songs From The Big Chair Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Shout', 393, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d8/dc/a2/d8dca290-f445-0f78-f9d9-12104cf4ec3e/mzaf_6118928587616054721.plus.aac.p.m4a'),
        (@album, 2, 'The Working Hour', 392, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/31/01/c0/3101c052-f26e-c180-4961-1b3e6da89bcf/mzaf_1675643822907292719.plus.aac.p.m4a'),
        (@album, 3, 'Everybody Wants to Rule the World', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ed/23/1f/ed231f7c-78cb-3b4d-f312-fc6b7ec09063/mzaf_14579022326895349191.plus.aac.p.m4a'),
        (@album, 4, 'Mothers Talk', 306, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7f/c1/32/7fc132fa-698f-c499-ddc1-99f1de977abc/mzaf_8699160457951680874.plus.aac.p.m4a'),
        (@album, 5, 'I Believe', 295, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/51/65/dd/5165ddcc-7eaa-329e-d636-0fa76bb2bea7/mzaf_3159134793617061556.plus.aac.p.m4a'),
        (@album, 6, 'Broken', 159, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1b/52/0a/1b520a66-1fb6-f775-5f7d-8912c7a91875/mzaf_4054932545860837325.plus.aac.p.m4a'),
        (@album, 7, 'Head Over Heels / Broken', 302, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c8/fb/27/c8fb27aa-3991-1e4d-ac53-1f58aa57d256/mzaf_15533095719793751181.plus.aac.p.m4a'),
        (@album, 8, 'Listen', 414, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/81/1b/69/811b694f-0a0c-f9a3-d9c2-cb9a10a8dbb8/mzaf_5737884379647966905.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Ariana Grande - Sweetener Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'raindrops (an angel cried)', 38, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6a/dd/2f/6add2f38-3d3b-696f-f063-e34667c96770/mzaf_10378680482501112996.plus.aac.p.m4a'),
        (@album, 2, 'blazed (feat. Pharrell Williams)', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/32/7a/0a/327a0a6a-6d26-03c2-6564-3fbda7a8a268/mzaf_9308753435381208300.plus.aac.p.m4a'),
        (@album, 3, 'the light is coming (feat. Nicki Minaj)', 228, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b0/7f/b8/b07fb817-b532-98d6-b96c-71aa930bc72c/mzaf_8951595860440505404.plus.aac.p.m4a'),
        (@album, 4, 'R.E.M', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/76/58/c1/7658c149-c806-252b-999f-f2158f129a09/mzaf_10882776136284871841.plus.aac.p.m4a'),
        (@album, 5, 'God is a woman', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4d/59/5f/4d595ff3-2510-1c45-254e-5d49e0890609/mzaf_7975277321483613582.plus.aac.p.m4a'),
        (@album, 6, 'sweetener', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/21/32/e4/2132e4c7-d15a-09d6-7a55-905d05e710ef/mzaf_6065857603198925125.plus.aac.p.m4a'),
        (@album, 7, 'successful', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/30/1e/45/301e45a7-fb6d-ebea-1c2e-d7ba658f4165/mzaf_8347278987883453223.plus.aac.p.m4a'),
        (@album, 8, 'everytime', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b2/aa/b1/b2aab18d-b134-e8cc-62dd-0f1119468a24/mzaf_17337957529639758878.plus.aac.p.m4a'),
        (@album, 9, 'breathin', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a6/ee/e3/a6eee3e1-dde1-fe07-3926-f5ca33fab076/mzaf_17297864573382371736.plus.aac.p.m4a'),
        (@album, 10, 'no tears left to cry', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8b/a8/85/8ba88586-341e-0bb9-6e49-1f67f7edcd4d/mzaf_16866815274086216089.plus.aac.p.m4a'),
        (@album, 11, 'borderline (feat. Missy Elliott)', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/54/8f/3d/548f3d05-aa1d-1490-7ad9-665557178b85/mzaf_4358924471340111209.plus.aac.p.m4a'),
        (@album, 12, 'better off', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/27/55/4727550c-b146-ab7a-dd94-942cbd92fca1/mzaf_15845179422524458887.plus.aac.p.m4a'),
        (@album, 13, 'goodnight n go', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d8/06/96/d80696de-9d7d-44f3-e04b-039d1b36e545/mzaf_3128989009391418462.plus.aac.p.m4a'),
        (@album, 14, 'pete davidson', 74, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e4/71/fa/e471fab2-ea1e-1e16-54ba-e74cee0cfb77/mzaf_435182525417987907.plus.aac.p.m4a'),
        (@album, 15, 'get well soon', 322, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3e/69/dc/3e69dc64-746d-348c-cc55-8e87310b07de/mzaf_7017774113645880823.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Doja Cat - Vie Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Cards', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b0/45/1d/b0451d78-5ad9-f990-85ad-563413cac5a6/mzaf_15789278128141435020.plus.aac.p.m4a'),
        (@album, 2, 'Jealous Type', 164, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f7/2b/f1/f72bf114-c540-a3e9-df43-9f90b4036c82/mzaf_16698746681325695462.plus.aac.p.m4a'),
        (@album, 3, 'AAAHH MEN!', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fa/6e/2c/fa6e2c30-9162-ea48-73e8-04e94f2c3d7f/mzaf_2249466293865716151.plus.aac.p.m4a'),
        (@album, 4, 'Couples Therapy', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0c/aa/e4/0caae4dc-2fdc-9ffc-43d3-60d8c02617b0/mzaf_14233959698088876175.plus.aac.p.m4a'),
        (@album, 5, 'Gorgeous', 266, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/50/9d/f3/509df377-4055-f688-f5e6-be15072e87b7/mzaf_8333391244863999533.plus.aac.p.m4a'),
        (@album, 6, 'Stranger', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/12/5f/5f/125f5f93-cc61-32ae-6a78-85047c571a9e/mzaf_8505442422709610699.plus.aac.p.m4a'),
        (@album, 7, 'All Mine', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/00/41/60/004160fe-dff2-a0ec-e32f-6b2cf19f72e8/mzaf_993365887060178596.plus.aac.p.m4a'),
        (@album, 8, 'Take Me Dancing (feat. SZA)', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4a/cf/ae/4acfaeda-5387-92e7-4a14-5847965b3e61/mzaf_12030430050919592924.plus.aac.p.m4a'),
        (@album, 9, 'Lipstain', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8c/dd/d6/8cddd6e5-3c1d-02a6-9fb7-7a31d7a9936c/mzaf_9756480507266366781.plus.aac.p.m4a'),
        (@album, 10, 'Silly! Fun!', 153, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fb/e7/ff/fbe7ff9f-6f26-d502-2aec-b0161584b19a/mzaf_599202414830671317.plus.aac.p.m4a'),
        (@album, 11, 'Acts of Service', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d9/a4/03/d9a40319-756d-12a6-9eb1-7e0a811b6cc4/mzaf_7586452132937006939.plus.aac.p.m4a'),
        (@album, 12, 'Make it Up', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a8/85/fe/a885fe03-56a8-da3a-dd1c-e52e96d7af9a/mzaf_12798299536320336439.plus.aac.p.m4a'),
        (@album, 13, 'One More Time', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4c/ae/18/4cae1847-a8a9-6a2e-2d91-6c9c3bcf15cd/mzaf_13294438800348755338.plus.aac.p.m4a'),
        (@album, 14, 'Happy', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/61/6a/69/616a692f-5225-a21b-5933-5f9351ca372c/mzaf_4014637820965418742.plus.aac.p.m4a'),
        (@album, 15, 'Come Back', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/68/ae/3a/68ae3a69-6fe4-3694-a555-0cc76d089cbd/mzaf_17504044845898662821.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Imogen Heap - Speak for Yourself Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Headlock', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/eb/11/ee/eb11eeb3-44d9-ff84-79e5-5b1d564dc8d8/mzaf_10492375838101130878.plus.aac.p.m4a'),
        (@album, 2, 'Goodnight and Go', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/89/86/5c/89865c2e-b387-907e-8132-dc984b817730/mzaf_5084328796037170684.plus.aac.p.m4a'),
        (@album, 3, 'Have You Got It in You?', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/86/07/8a/86078aae-b163-2c89-dcff-d995800202ff/mzaf_18127007492708238254.plus.aac.p.m4a'),
        (@album, 4, 'Loose Ends', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d5/d6/56/d5d656ac-90c3-ec8d-ee2d-effb10a34b1f/mzaf_10187654980377830934.plus.aac.p.m4a'),
        (@album, 5, 'Hide and Seek', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8f/1d/40/8f1d4009-48b0-1f9c-04a6-3fddd77b134b/mzaf_11220985616773579909.plus.aac.p.m4a'),
        (@album, 6, 'Clear the Area', 255, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8a/03/02/8a0302e9-452f-70d2-0b24-fee5163aca38/mzaf_9308724390725360040.plus.aac.p.m4a'),
        (@album, 7, 'Daylight Robbery', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/50/b4/46/50b446a6-4277-668f-8b2e-62235694d444/mzaf_8039240169430790048.plus.aac.p.m4a'),
        (@album, 8, 'The Walk', 314, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/02/f4/7a/02f47a29-e6f1-be96-cb31-4eec7bb5ee2e/mzaf_15916185888465778507.plus.aac.p.m4a'),
        (@album, 9, 'Just for Now', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/49/99/0f/49990f1d-33b8-34ad-7eb5-25806ca8d361/mzaf_7864332620560709118.plus.aac.p.m4a'),
        (@album, 10, 'I Am in Love with You', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/de/7f/19/de7f1938-501c-29ae-8b8c-3ad4cc37301e/mzaf_15443406116035071919.plus.aac.p.m4a'),
        (@album, 11, 'Closing In', 288, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3e/24/40/3e24403a-1aac-4d3c-3b82-83f498ee080e/mzaf_8698374899144854610.plus.aac.p.m4a'),
        (@album, 12, 'The Moment I Said It', 357, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6d/b6/25/6db625d4-0c72-0a6e-c25d-0b7eab649aa0/mzaf_18166888466321345166.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Aaliyah - Age Ain''t Nothing But A Number Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Intro', 90, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e6/08/4f/e6084fac-c21e-454c-ab32-a79a94831899/mzaf_3665530681677470223.plus.aac.p.m4a'),
        (@album, 2, 'Throw Your Hands Up', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/35/1c/66/351c66ab-0f85-2cbb-57d0-49e4b7b1ebdd/mzaf_18311149557089034096.plus.aac.p.m4a'),
        (@album, 3, 'Back & Forth', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2a/8e/dd/2a8eddc3-8334-4c2f-f813-4e08082ae659/mzaf_119956105909621904.plus.aac.p.m4a'),
        (@album, 4, 'Age Ain''t Nothing But a Number', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/54/9b/80/549b803f-3d14-551b-423a-8caca2824c51/mzaf_13890882332062827375.plus.aac.p.m4a'),
        (@album, 5, 'Down With the Clique', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bd/55/b0/bd55b0d9-ec58-d0ea-913a-fd77a577a045/mzaf_14546169016722540833.plus.aac.p.m4a'),
        (@album, 6, 'At Your Best (You Are Love)', 291, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8b/d4/88/8bd4887d-a485-aa08-27a8-b0091db26767/mzaf_13515094531562125103.plus.aac.p.m4a'),
        (@album, 7, 'No One Knows How to Love Me Quite Like You Do', 247, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7f/1e/a4/7f1ea4b7-af7b-c6b0-17ba-4855677c5a88/mzaf_8681017967892290116.plus.aac.p.m4a'),
        (@album, 8, 'I''m So Into You', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/48/a4/39/48a43968-976e-9d04-4b22-efc79629a0b3/mzaf_7081789939479841009.plus.aac.p.m4a'),
        (@album, 9, 'Street Thing', 299, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b0/2c/36/b02c36dc-996c-4776-86cd-27079d54984e/mzaf_7832789366734652610.plus.aac.p.m4a'),
        (@album, 10, 'Young Nation', 280, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4d/63/12/4d63121a-373d-4607-f9dd-7794c0c3df43/mzaf_15050863737536389001.plus.aac.p.m4a'),
        (@album, 11, 'Old School', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5c/b0/2f/5cb02f40-38c0-e8b1-fd53-891baca4366c/mzaf_12056068103677130214.plus.aac.p.m4a'),
        (@album, 12, 'I''m Down', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8b/a9/67/8ba9672b-2cf7-9b91-bd0b-1fbd74cec717/mzaf_4934594981649113600.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Kanye West - Late Registration Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Wake Up Mr. West', 41, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/20/3a/20/203a207f-edae-b57d-b225-ed156a515f03/mzaf_684904041503968691.plus.aac.p.m4a'),
        (@album, 2, 'Heard ''Em Say (feat. Adam Levine)', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c9/53/da/c953da7f-9125-c9a0-0ce9-951f661cb090/mzaf_9532017571221708414.plus.aac.p.m4a'),
        (@album, 3, 'Touch the Sky (feat. Lupe Fiasco)', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/45/03/92/450392a8-9829-b7fd-8a6b-b8b8831d3790/mzaf_14545688503375738268.plus.aac.p.m4a'),
        (@album, 4, 'Gold Digger (feat. Jamie Foxx)', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ec/1c/48/ec1c483c-d196-1c4f-d8e3-320d740c3f96/mzaf_7998854062663791888.plus.aac.p.m4a'),
        (@album, 5, 'Skit #1', 34, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/df/3a/2f/df3a2fe5-86fd-96eb-f540-9668ce9c7811/mzaf_3149332580443559924.plus.aac.p.m4a'),
        (@album, 6, 'Drive Slow (feat. Paul Wall & GLC)', 272, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6c/b9/0e/6cb90edb-c8b8-59db-d3d0-521b2b7d8a01/mzaf_12032607072244485298.plus.aac.p.m4a'),
        (@album, 7, 'My Way Home (feat. Common)', 103, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/67/e6/39/67e639b3-d0d4-30b2-1534-6e448f626c32/mzaf_15145397640250826811.plus.aac.p.m4a'),
        (@album, 8, 'Crack Music (feat. The Game)', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f1/90/87/f190870b-ee6b-9dbd-2f7c-a39d3bedd671/mzaf_14690154123784778216.plus.aac.p.m4a'),
        (@album, 9, 'Roses', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dd/9f/f7/dd9ff77b-33ae-c520-b852-2b6ce27b5e01/mzaf_2623419577469035885.plus.aac.p.m4a'),
        (@album, 10, 'Bring Me Down (feat. Brandy)', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/91/e6/63/91e66381-6a1c-6b37-fbbe-15fefb937d11/mzaf_5648362657179834124.plus.aac.p.m4a'),
        (@album, 11, 'Addiction', 267, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/13/21/9f/13219f8a-5e73-7710-a4cc-a1176258246a/mzaf_16350621067046888317.plus.aac.p.m4a'),
        (@album, 12, 'Skit #2', 31, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ec/56/c3/ec56c382-2f91-4de7-b9bf-bff50a06af19/mzaf_4749146879512284400.plus.aac.p.m4a'),
        (@album, 13, 'Diamonds from Sierra Leone (feat. JAŸ-Z) [Remix]', 233, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/09/f8/6d/09f86d03-b99b-d921-ce67-c1f058195902/mzaf_14079398133785976236.plus.aac.p.m4a'),
        (@album, 14, 'We Major (feat. Nas & Really Doe)', 448, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4d/4b/cf/4d4bcff8-255c-645c-61b2-b5d4959921ca/mzaf_18446646025487766846.plus.aac.p.m4a'),
        (@album, 15, 'Skit #3', 24, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/63/62/3e/63623ede-62bd-b944-99f3-4b0daa6bb017/mzaf_2973836551566510395.plus.aac.p.m4a'),
        (@album, 16, 'Hey Mama', 305, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0a/1b/eb/0a1bebf5-6c63-d832-ac25-acf6fd67b0d9/mzaf_7093098299720802757.plus.aac.p.m4a'),
        (@album, 17, 'Celebration', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/69/34/fe/6934fea1-4ae5-7f98-16d3-e02dfd658a37/mzaf_2256069083774322818.plus.aac.p.m4a'),
        (@album, 18, 'Skit #4', 79, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b6/41/b8/b641b8a1-6768-8728-8d8f-9a52f7008a91/mzaf_12645909589278518324.plus.aac.p.m4a'),
        (@album, 19, 'Gone (feat. Consequence & Cam''ron)', 333, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/60/25/75/60257558-c39c-288b-136e-6eeaaa812c14/mzaf_154659646581141314.plus.aac.p.m4a'),
        (@album, 20, 'Diamonds from Sierra Leone', 238, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f5/09/c2/f509c2ab-d33b-9c89-3f0b-61767f04a33d/mzaf_12280985127280922990.plus.aac.p.m4a'),
        (@album, 21, 'Late', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/da/b2/c2/dab2c24f-9ac6-dec8-c30d-8a5bafed059a/mzaf_481017147409007476.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Men I Trust - Equus Caballus Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'To Ease You', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/61/e7/66/61e76627-f881-f82b-b6cc-446e300b82f6/mzaf_2678722579071702309.plus.aac.p.m4a'),
        (@album, 2, 'Come Back Down', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/84/79/0e/84790ed7-6a52-15d0-cbc3-9ed91563f388/mzaf_15955164529824280286.plus.aac.p.m4a'),
        (@album, 3, 'Hard To See', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/96/a8/32/96a83264-9f39-76ad-dd04-4aa67056a028/mzaf_1269400748977300871.plus.aac.p.m4a'),
        (@album, 4, 'Ring Of Past (2025)', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4d/19/e4/4d19e46f-5ee0-93b9-2271-ec4c39904693/mzaf_18072584596473759195.plus.aac.p.m4a'),
        (@album, 5, 'Another Stone', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cb/5f/b3/cb5fb325-c801-916d-26ee-254e2d916949/mzaf_10174374681260278297.plus.aac.p.m4a'),
        (@album, 6, 'Husk (2025)', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/30/37/bb/3037bb57-0467-d319-7fc7-0e4ba6030d63/mzaf_15484829915063355358.plus.aac.p.m4a'),
        (@album, 7, 'Carried Away', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ab/ce/51/abce5110-42ac-314f-2f08-037794c561a6/mzaf_17831964625344734513.plus.aac.p.m4a'),
        (@album, 8, 'Where I Sit', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fd/d4/b4/fdd4b4a6-9a35-67fc-6f31-8346b305da33/mzaf_17365313964229584352.plus.aac.p.m4a'),
        (@album, 9, 'In My Years', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/71/3d/54/713d54a7-8205-5b61-78ec-8c1223e19d30/mzaf_15382601444783446598.plus.aac.p.m4a'),
        (@album, 10, 'Billie Toppy (2025)', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d7/fa/33/d7fa33b7-5477-23e7-9b6e-ffe332d76ff7/mzaf_14246736733701033688.plus.aac.p.m4a'),
        (@album, 11, 'The Better Half', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/50/ab/fb/50abfb4d-78e0-3c60-b032-0bf62d1203b9/mzaf_3848538793510725964.plus.aac.p.m4a'),
        (@album, 12, 'Worn Down', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d9/bc/cb/d9bccbb1-23bc-d049-8523-ffdfbf099d73/mzaf_2966298817543442502.plus.aac.p.m4a'),
        (@album, 13, 'Eris (Wait)', 118, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ab/49/01/ab4901a1-e684-d38b-5480-ac42a783f504/mzaf_7635183102681786746.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Apples In Stereo - Her Wallpaper Reverie Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'I. Her Room Is a Rainy Garden (Wallpaper Reverie Theme)', 12, 'https://audio-ssl.itunes.apple.com/itunes-assets/Music/28/f9/1b/mzm.jondiizq.aac.p.m4a'),
        (@album, 2, 'II. Morning Breaks (And Roosters Complain)', 21, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/91/fa/96/91fa9648-5c8e-4dbd-b9c8-d3c7df8e4df5/mzaf_13269368905177695929.plus.aac.p.m4a'),
        (@album, 3, 'The Shiney Sea', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/9a/ca/da/9acadaab-c0fa-3dd4-6b11-9963c53e62f5/mzaf_17283835613861614230.plus.aac.p.m4a'),
        (@album, 4, 'III. the Significance of a Floral Print', 38, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/36/c1/b2/36c1b222-0c33-b9a1-322e-20d4e937ee76/mzaf_11152112888096881218.plus.aac.p.m4a'),
        (@album, 5, 'Strawberryfire', 267, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/d0/4e/87/d04e87a1-192f-465c-4e98-ff8dd9261eb3/mzaf_12258839725491183344.plus.aac.p.m4a'),
        (@album, 6, 'IV. from Outside, In Floats a Music Box', 60, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/cc/43/32/cc43328c-9eb3-85c5-204d-94ea7c4e4281/mzaf_2290593032451061098.plus.aac.p.m4a'),
        (@album, 7, 'Ruby', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/cb/04/8c/cb048c72-2146-ccb2-885e-12707443da81/mzaf_12907025411652513819.plus.aac.p.m4a'),
        (@album, 8, 'V. She Looks Through Empty Windows', 15, 'https://audio-ssl.itunes.apple.com/itunes-assets/Music/85/8d/01/mzm.dkefnmry.aac.p.m4a'),
        (@album, 9, 'Questions and Answers', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/a9/e2/6b/a9e26b08-5210-dc97-5359-ae0ad51a3530/mzaf_8475860640618471503.plus.aac.p.m4a'),
        (@album, 10, 'Drifting Patterns', 164, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/1b/36/d0/1b36d094-75ef-22ed-b63e-5da535947521/mzaf_8812557770403433941.plus.aac.p.m4a'),
        (@album, 11, 'Y2K', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/4c/ca/97/4cca976e-0cef-d64d-1da8-e0ce0ef158d4/mzaf_8331039276457311561.plus.aac.p.m4a'),
        (@album, 12, 'VI. Les Amants', 33, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/11/5d/5f/115d5f4e-ce4c-932e-d6fa-5d189d2a3a01/mzaf_10929305101067441802.plus.aac.p.m4a'),
        (@album, 13, 'Benefits of Lying (With Your Friend)', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/91/57/61/91576189-f53a-70a1-ea3b-201190ddc391/mzaf_1095027022437853265.plus.aac.p.m4a'),
        (@album, 14, 'VII. Ruby, Tell Me', 60, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/2e/31/b1/2e31b107-f14c-745a-1ded-46f1c1a3a8c5/mzaf_12294889585248008502.plus.aac.p.m4a'),
        (@album, 15, 'VIII. Together They Dream Into the Evening', 14, 'https://audio-ssl.itunes.apple.com/itunes-assets/Music/53/10/40/mzm.lonysibf.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Childish Gambino - Because the Internet Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'The Library (Intro)', 5, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6b/d3/0b/6bd30ba9-9d91-0386-1950-ab18b81f594b/mzaf_5404265145304883116.plus.aac.p.m4a'),
        (@album, 2, 'I. Crawl', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/22/c0/98/22c0984d-bc60-3b1f-c789-0b1bedaf4d4c/mzaf_6658253267462844736.plus.aac.p.m4a'),
        (@album, 3, 'II. Worldstar', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e4/85/77/e48577d6-d7e3-ddd0-ac6f-3b802526fa35/mzaf_13424289074266919662.plus.aac.p.m4a'),
        (@album, 4, 'Dial Up', 45, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9b/39/76/9b3976f4-f845-4381-34c5-365fd056fc65/mzaf_1936077371150710619.plus.aac.p.m4a'),
        (@album, 5, 'I. The Worst Guys (feat. Chance the Rapper)', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/29/ec/d1/29ecd1b9-87a5-2254-dff2-0fb736a23899/mzaf_8791057905020763405.plus.aac.p.m4a'),
        (@album, 6, 'II. Shadows', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0c/cd/62/0ccd62b8-3b61-78bd-3505-58435f9ef9a3/mzaf_15305739127010883094.plus.aac.p.m4a'),
        (@album, 7, 'III. Telegraph Ave. ("Oakland" By Lloyd)', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/76/b0/3b/76b03bb7-558d-cf40-91e5-afb045e2bf9f/mzaf_15307582746093952578.plus.aac.p.m4a'),
        (@album, 8, 'IV. Sweatpants (feat. Jason Martin)', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/44/51/41/44514199-2dcd-733e-4bd5-efc7942858c4/mzaf_2127139515668334906.plus.aac.p.m4a'),
        (@album, 9, 'V. 3005', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d0/17/c9/d017c9e0-7fcd-15a3-244c-e774777a74d6/mzaf_17767664483505336394.plus.aac.p.m4a'),
        (@album, 10, 'Playing Around Before the Party Starts', 54, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6e/90/00/6e90003e-b83d-3af4-c66c-46a063751fa9/mzaf_4629485413166514361.plus.aac.p.m4a'),
        (@album, 11, 'I. The Party', 91, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/51/14/09/51140932-3082-9892-fa7d-00ea6b55801c/mzaf_6019167319401854002.plus.aac.p.m4a'),
        (@album, 12, 'II. No Exit', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d5/86/d0/d586d00a-b08c-a882-2971-9b61603c29f6/mzaf_13780436934966795719.plus.aac.p.m4a'),
        (@album, 13, 'Death By Numbers', 44, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/24/38/cf/2438cf98-161d-030b-dbf5-bc6c3ba077f3/mzaf_10777748443477614290.plus.aac.p.m4a'),
        (@album, 14, 'I. Flight of the Navigator', 344, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/de/86/ea/de86eade-4a7a-bf6b-f4f8-6dafe64e8e9e/mzaf_14548022164646397656.plus.aac.p.m4a'),
        (@album, 15, 'II. Zealots of Stockholm (Free Information)', 291, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a9/58/04/a958042e-db37-e99f-03c2-88853032a436/mzaf_8589431931708054360.plus.aac.p.m4a'),
        (@album, 16, 'III. Urn', 73, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/67/fd/9e/67fd9e1e-4047-a8f1-0211-acbedb6d1bab/mzaf_15044345788792469608.plus.aac.p.m4a'),
        (@album, 17, 'I. Pink Toes (feat. Jhené Aiko)', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5d/17/7b/5d177bee-344a-b969-8bff-464367b5be2b/mzaf_1961166431309623149.plus.aac.p.m4a'),
        (@album, 18, 'II. Earth: The Oldest Computer (The Last Night) [feat. Azealia Banks]', 282, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/14/a5/46/14a546e9-2b4f-4376-f72d-1705b9cb2fa3/mzaf_3883380789390049972.plus.aac.p.m4a'),
        (@album, 19, 'III. Life: The Biggest Troll (Andrew Auernheimer)', 342, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/16/bb/7c/16bb7c96-5f66-f046-5d67-09fc8ad32dac/mzaf_1764963602322752613.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'MGMT - Oracular Spectacular Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Time to Pretend', 263, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e0/66/3c/e0663cda-7760-58ac-f53a-1e5def2f70e0/mzaf_9832508453428836313.plus.aac.p.m4a'),
        (@album, 2, 'Weekend Wars', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c5/3f/af/c53faf57-7fe6-c3ee-0fee-f32d2ddcd7ae/mzaf_83514745319662332.plus.aac.p.m4a'),
        (@album, 3, 'The Youth', 228, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/76/da/a4/76daa481-1d2e-7fd4-ceb9-121c11b7c17b/mzaf_69848604344446415.plus.aac.p.m4a'),
        (@album, 4, 'Electric Feel', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cb/b4/35/cbb4358f-5a88-69c5-5e8f-4db3f59b2915/mzaf_8008487862830214512.plus.aac.p.m4a'),
        (@album, 5, 'Kids', 303, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5e/d8/7f/5ed87fa5-68f7-f9e5-a5f6-73cb93e03a66/mzaf_7498858739009811987.plus.aac.p.m4a'),
        (@album, 6, '4th Dimensional Transition', 238, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/60/83/39/60833921-3275-1596-16bd-7e3700623531/mzaf_9565128379324094375.plus.aac.p.m4a'),
        (@album, 7, 'Pieces of What', 164, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/44/e6/25/44e62523-4631-3f06-e2f0-e5c5522b5b69/mzaf_15041235670696328715.plus.aac.p.m4a'),
        (@album, 8, 'Of Moons, Birds & Monsters', 287, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/74/e2/0f/74e20f0b-d393-20b8-4d58-2eadc1548d22/mzaf_12134399621344214597.plus.aac.p.m4a'),
        (@album, 9, 'The Handshake', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4e/25/43/4e2543f3-8588-0291-8f65-6b275ed30297/mzaf_7568605086775505618.plus.aac.p.m4a'),
        (@album, 10, 'Future Reflections', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ca/df/18/cadf182d-fb01-552f-62e9-64a055025f7e/mzaf_15779988134166454964.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Bob Marley - Legend Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Is This Love', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/57/b4/86/57b48651-318d-4e27-e486-33f4e5faaa75/mzaf_5322223461518697391.plus.aac.p.m4a'),
        (@album, 2, 'No Woman, No Cry (Live At The Lyceum, London/1975)', 430, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ef/30/c8/ef30c87b-6107-6b0a-2389-6f54c634a4e3/mzaf_11112499637946838929.plus.aac.p.m4a'),
        (@album, 3, 'Could You Be Loved', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/96/b4/0896b437-f975-f94d-52d5-06c5b0c4c937/mzaf_16842992457304565935.plus.aac.p.m4a'),
        (@album, 4, 'Three Little Birds', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/af/fc/90/affc9056-e658-fe90-0f07-a8790d1d7265/mzaf_9608562567489878696.plus.aac.p.m4a'),
        (@album, 5, 'Buffalo Soldier', 258, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/48/c5/e5/48c5e5e9-9655-790a-f342-b5c7bc37f18b/mzaf_4715892456266446601.plus.aac.p.m4a'),
        (@album, 6, 'Get Up, Stand Up', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/62/15/ac/6215acd4-601c-71a3-fe48-cdc1625fad15/mzaf_6370476435791035922.plus.aac.p.m4a'),
        (@album, 7, 'Stir It Up', 331, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/68/0c/ea/680cea2a-4abb-5d0d-15aa-ef7f7b837e52/mzaf_12327912077440848517.plus.aac.p.m4a'),
        (@album, 8, 'One Love / People Get Ready', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/56/57/6b5657e2-9009-1246-6666-0ffdcf407507/mzaf_1900912317911292621.plus.aac.p.m4a'),
        (@album, 9, 'I Shot The Sheriff', 282, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6e/6a/05/6e6a05aa-370c-ad7d-6707-919e82faee65/mzaf_13477469811497434514.plus.aac.p.m4a'),
        (@album, 10, 'Waiting In Vain', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5b/ae/b9/5baeb95a-0cf2-e3c7-0ea1-8489b5c24323/mzaf_7768007102488386710.plus.aac.p.m4a'),
        (@album, 11, 'Redemption Song', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ee/b8/08/eeb8085a-89ab-21e2-0a2a-2699706cca25/mzaf_17798312681077359081.plus.aac.p.m4a'),
        (@album, 12, 'Satisfy My Soul', 272, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a0/0a/03/a00a03e8-47a8-a6b4-eb01-bf4d6980d4d5/mzaf_1258525457990512541.plus.aac.p.m4a'),
        (@album, 13, 'Exodus', 461, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6a/0b/01/6a0b0154-44e8-7e86-f0e9-c7808b281bc9/mzaf_17004008878666782933.plus.aac.p.m4a'),
        (@album, 14, 'Jamming', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/40/b7/0440b7f1-93b1-aa8d-1839-a3b721f3c71b/mzaf_11874546029668576349.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'David Bowie - The Rise and Fall of Ziggy Stardust Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Five Years', 284, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9a/0d/d7/9a0dd737-a348-76bc-63fc-7b9631c49140/mzaf_8387461032515024854.plus.aac.p.m4a'),
        (@album, 2, 'Soul Love', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3b/3e/a2/3b3ea2d0-448a-6791-fd41-e57c366bdad6/mzaf_17765191153382775043.plus.aac.p.m4a'),
        (@album, 3, 'Moonage Daydream', 281, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/39/b1/bf/39b1bf0c-8b3b-fbe3-a303-e69e8ee46918/mzaf_1281832628817630618.plus.aac.p.m4a'),
        (@album, 4, 'Starman', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/af/22/a3/af22a300-39a6-71fd-2933-b09ab5b896cb/mzaf_1685297233127594181.plus.aac.p.m4a'),
        (@album, 5, 'It Ain''t Easy', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/11/cc/72/11cc7223-c6d5-d20a-835f-a81a19528f29/mzaf_4916792598885872100.plus.aac.p.m4a'),
        (@album, 6, 'Lady Stardust', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/94/73/8d/94738d06-5633-b5dc-9a51-d324a64d45de/mzaf_12132613984387838103.plus.aac.p.m4a'),
        (@album, 7, 'Star', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/47/2c/3b472c14-d861-4452-a9cb-ef7e2395e4cb/mzaf_7720196399104605017.plus.aac.p.m4a'),
        (@album, 8, 'Hang on to Yourself', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7e/e0/63/7ee06334-8e19-f0bc-090f-4eb0a913c814/mzaf_7491307762655647783.plus.aac.p.m4a'),
        (@album, 9, 'Ziggy Stardust', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/aa/ec/07/aaec07bf-f18e-3177-a197-414b5438010f/mzaf_7317737316865701540.plus.aac.p.m4a'),
        (@album, 10, 'Suffragette City', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1e/52/de/1e52de24-314f-1cf7-e247-130d50ac9ef0/mzaf_15773259290634523924.plus.aac.p.m4a'),
        (@album, 11, 'Rock ''n'' Roll Suicide', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9a/61/d0/9a61d0bf-8cde-5813-a349-00e0b204d75e/mzaf_8903607175054850279.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Rolling Stones - Goats Head Soup Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Dancing With Mr. D', 292, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/14/93/5c/14935ca7-759c-c85b-03ea-e57510bb4fd7/mzaf_13708334824948044267.plus.aac.p.m4a'),
        (@album, 2, '100 Years Ago', 238, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4c/c5/36/4cc53674-7ff0-06ba-19ed-2800db6200bf/mzaf_1585737503523897241.plus.aac.p.m4a'),
        (@album, 3, 'Coming Down Again', 354, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/36/d2/1b/36d21b2b-64a9-69cc-2d28-a7d1b5cf155d/mzaf_8190576373425710825.plus.aac.p.m4a'),
        (@album, 4, 'Doo Doo Doo Doo Doo (Heartbreaker)', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4d/bb/a7/4dbba75c-3f9c-f75f-9894-0bdca794934d/mzaf_2338281912053438770.plus.aac.p.m4a'),
        (@album, 5, 'Angie', 272, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8d/b2/be/8db2be94-eb8c-f42c-00d2-1fdd20639f51/mzaf_14703098676603789586.plus.aac.p.m4a'),
        (@album, 6, 'Silver Train', 266, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/33/a3/1c/33a31cce-5b9b-e350-0093-2c15174fd4a6/mzaf_12494193986138342684.plus.aac.p.m4a'),
        (@album, 7, 'Hide Your Love', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7f/5f/db/7f5fdbec-e8bc-bc27-7797-e1cd455e0902/mzaf_6867159633231441174.plus.aac.p.m4a'),
        (@album, 8, 'Winter', 329, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/be/93/13/be9313c3-3557-fed6-36be-b7d2fdbbcd72/mzaf_7262319135388532637.plus.aac.p.m4a'),
        (@album, 9, 'Can You Hear the Music', 332, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/82/93/2b/82932b11-8333-1c6a-2c91-5e7a2a254b3e/mzaf_16176301220954117290.plus.aac.p.m4a'),
        (@album, 10, 'Star Star', 264, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/81/47/91/81479161-37df-218d-7815-223cad6bedb4/mzaf_6379159647188224066.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Billie Eilish - When We All Fall Asleep Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, '!!!!!!!', 14, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d3/7a/d2/d37ad257-970a-93c1-6dd1-dcaaa65d1c49/mzaf_5383999914220849435.plus.aac.p.m4a'),
        (@album, 2, 'bad guy', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c3/87/1f/c3871f7e-3260-d615-1c66-5fdca2c3a48f/mzaf_10721331211699880949.plus.aac.p.m4a'),
        (@album, 3, 'xanny', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a8/af/aa/a8afaa3b-2765-25b2-174d-95178a1e2ec4/mzaf_2127929611375141472.plus.aac.p.m4a'),
        (@album, 4, 'you should see me in a crown', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/af/f3/9a/aff39a24-ba53-2151-4d3d-b147a8953fd1/mzaf_11712644162393139912.plus.aac.p.m4a'),
        (@album, 5, 'all the good girls go to hell', 169, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/60/4e/b2/604eb2cd-21b4-dcd3-1ead-310e4e09824d/mzaf_18281409503915563940.plus.aac.p.m4a'),
        (@album, 6, 'wish you were gay', 222, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6c/09/de/6c09de57-7bee-f9e1-a8ae-eb1842eb4dc5/mzaf_16109277015595287182.plus.aac.p.m4a'),
        (@album, 7, 'when the party''s over', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1d/8b/6e/1d8b6e95-d71a-e542-e43b-e820fdbd0504/mzaf_10441316218194274283.plus.aac.p.m4a'),
        (@album, 8, '8', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/48/ed/c4/48edc4cd-1938-ba25-3cb3-bf6ff430b4ae/mzaf_14571392030017082820.plus.aac.p.m4a'),
        (@album, 9, 'my strange addiction', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/67/3c/4b/673c4b91-9abf-946b-b2a7-50220a7e5b9b/mzaf_12514472987926984831.plus.aac.p.m4a'),
        (@album, 10, 'bury a friend', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/34/f8/14/34f81471-60c1-03fd-8612-4c69989b2b80/mzaf_6498312954680902777.plus.aac.p.m4a'),
        (@album, 11, 'ilomilo', 156, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/24/73/72/2473723e-bcb3-4517-1f87-3bcd6dee3fe9/mzaf_15497687368530840745.plus.aac.p.m4a'),
        (@album, 12, 'listen before i go', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/74/7b/93/747b9324-c93c-d3fe-9ca6-7cfdeae110a4/mzaf_7608722836693991000.plus.aac.p.m4a'),
        (@album, 13, 'i love you', 292, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ed/f0/bd/edf0bde1-3bde-395d-4470-2953cd63fca5/mzaf_17568714537798537441.plus.aac.p.m4a'),
        (@album, 14, 'goodbye', 119, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8a/c1/7d/8ac17d01-ca01-da03-5073-796b1680a52d/mzaf_8770135620495445739.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Mac Miller - Balloonerism Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Tambourine Dream', 33, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/61/cb/d6/61cbd6e7-fcbf-a961-8d3f-1a09439e5d97/mzaf_14772589169715062785.plus.aac.p.m4a'),
        (@album, 2, 'DJ''s Chord Organ (feat. SZA)', 316, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f9/9d/c9/f99dc9da-f57c-699c-7be3-b3b57afc33f6/mzaf_8809703814491370798.plus.aac.p.m4a'),
        (@album, 3, 'Do You Have A Destination?', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e9/f8/ac/e9f8acd3-c0c3-012d-6e26-d4c932dce95d/mzaf_7993947073163856041.plus.aac.p.m4a'),
        (@album, 4, '5 Dollar Pony Rides', 222, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2a/50/29/2a502975-9a81-8311-b95f-ca3988310cd9/mzaf_176157741174063120.plus.aac.p.m4a'),
        (@album, 5, 'Friendly Hallucinations', 286, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/95/8c/6c/958c6c74-29e0-26cd-a7fd-670b0599c892/mzaf_815873856069581889.plus.aac.p.m4a'),
        (@album, 6, 'Mrs. Deborah Downer', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e7/83/4d/e7834d94-e61d-9b95-83e3-2ef3a00be6af/mzaf_1938806360972367949.plus.aac.p.m4a'),
        (@album, 7, 'Stoned', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e6/72/74/e6727427-056f-5262-daa4-77e7cd042a9b/mzaf_7456637825472159490.plus.aac.p.m4a'),
        (@album, 8, 'Shangri-La', 169, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/5a/28/475a2812-4475-85e9-9bac-928b684cd053/mzaf_12109834308711344544.plus.aac.p.m4a'),
        (@album, 9, 'Funny Papers', 264, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8c/18/46/8c1846ab-bd52-8989-5935-1679c05eb84b/mzaf_4053507761910772025.plus.aac.p.m4a'),
        (@album, 10, 'Excelsior', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/69/6b/44/696b44e8-fed6-9b60-daf4-6fee77b767d4/mzaf_6145162446676747733.plus.aac.p.m4a'),
        (@album, 11, 'Transformations (feat. Delusional Thomas)', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ea/e6/19/eae61903-0b60-1541-4768-88f33a367c2f/mzaf_10229563080928404239.plus.aac.p.m4a'),
        (@album, 12, 'Manakins', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e1/d1/71/e1d1715a-25e0-95d7-a47a-419b4708e6fd/mzaf_13150393603089954002.plus.aac.p.m4a'),
        (@album, 13, 'Rick''s Piano', 308, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fc/cf/51/fccf510b-08cc-a23a-1f3a-9207d4fda094/mzaf_18225010258304707749.plus.aac.p.m4a'),
        (@album, 14, 'Tomorrow Will Never Know', 713, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6e/94/af/6e94afe4-27e0-b5fd-cd60-31352d2309d4/mzaf_7356103545391173251.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Mac Miller - Circles Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Circles', 170, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/93/46/b0/9346b058-843f-dc46-e25a-e8b877d51f84/mzaf_17557688443100512024.plus.aac.p.m4a'),
        (@album, 2, 'Complicated', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/54/8d/88/548d88e7-4d95-ed0c-143f-40bae5e15c84/mzaf_9332084808503720460.plus.aac.p.m4a'),
        (@album, 3, 'Blue World', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/80/ea/1d/80ea1d9c-212c-dcb9-eb19-d2339e0882a7/mzaf_686525257841941767.plus.aac.p.m4a'),
        (@album, 4, 'Good News', 342, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/55/80/7d/55807d1d-19d4-481c-0b36-24120ad3623b/mzaf_16364320153408868703.plus.aac.p.m4a'),
        (@album, 5, 'I Can See', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d2/23/81/d2238120-0cc6-2c8d-f947-343c274ba2bd/mzaf_16773458484209554647.plus.aac.p.m4a'),
        (@album, 6, 'Everybody', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/20/2e/6a/202e6a91-3d47-aca5-65e6-2f71afd29a1f/mzaf_15526264752098221582.plus.aac.p.m4a'),
        (@album, 7, 'Woods', 286, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e9/ff/46/e9ff46a6-d7a5-bb76-42fa-db6127fc49b0/mzaf_18259529372651522751.plus.aac.p.m4a'),
        (@album, 8, 'Hand Me Downs', 298, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4e/6e/5f/4e6e5f0e-1fd2-b4ab-45af-11bee012cf42/mzaf_14977361631448698085.plus.aac.p.m4a'),
        (@album, 9, 'That''s on Me', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4a/c8/62/4ac862ab-1bc0-aefe-f8da-b7bb2b89bf2d/mzaf_13348886595532645389.plus.aac.p.m4a'),
        (@album, 10, 'Hands', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5e/aa/5d/5eaa5dd3-5046-c587-9dc5-849464cea056/mzaf_17583130283795222713.plus.aac.p.m4a'),
        (@album, 11, 'Surf', 331, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d6/71/37/d671372e-b4b9-4966-f309-af57f75d5324/mzaf_6328856949457116430.plus.aac.p.m4a'),
        (@album, 12, 'Once a Day', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/5c/48/045c48fe-8247-3d96-29b4-b2e84b027d1b/mzaf_7254224329918725218.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Parquet Courts - Wide Awake! Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Total Football', 241, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b2/ce/99/b2ce99dd-4676-3612-03e4-dc7e5519c0a1/mzaf_3946969255018947649.plus.aac.p.m4a'),
        (@album, 2, 'Violence', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ff/e3/89/ffe38976-be51-40f4-753a-800e1907f7ad/mzaf_1916422073439532226.plus.aac.p.m4a'),
        (@album, 3, 'Before the Water Gets Too High', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b4/36/2f/b4362f59-8683-1538-46b8-103b843e2053/mzaf_3697652607211777064.plus.aac.p.m4a'),
        (@album, 4, 'Mardi Gras Beads', 163, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2e/56/42/2e5642ee-148a-5884-81b6-4fb1ddc7d24f/mzaf_14304604257618030970.plus.aac.p.m4a'),
        (@album, 5, 'Almost Had to Start a Fight / In and Out of Patience', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bc/6e/78/bc6e7888-20d1-417b-5294-729b0ff47652/mzaf_6370573116750706432.plus.aac.p.m4a'),
        (@album, 6, 'Freebird II', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4c/0d/51/4c0d510e-edb6-f367-fa8e-1c7639f82a2a/mzaf_3053926883671317334.plus.aac.p.m4a'),
        (@album, 7, 'Normalization', 131, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c8/3a/f3/c83af374-e247-b9b8-aeb6-149e32914e4b/mzaf_124458887963512162.plus.aac.p.m4a'),
        (@album, 8, 'Back to Earth', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fd/d5/26/fdd52631-4308-cae5-30ed-6cb82f455443/mzaf_9356285026169602852.plus.aac.p.m4a'),
        (@album, 9, 'Wide Awake', 159, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/50/0b/c9/500bc9e9-c30c-7aff-3109-fb7f4d982bfd/mzaf_10508582897872884135.plus.aac.p.m4a'),
        (@album, 10, 'NYC Observation', 82, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9a/b2/66/9ab2661e-de94-3bf6-ecfb-bab575a89be7/mzaf_8547759530676039280.plus.aac.p.m4a'),
        (@album, 11, 'Extinction', 102, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/eb/0f/c3/eb0fc327-9569-8eb3-d662-e4557c55e419/mzaf_6893193053556076403.plus.aac.p.m4a'),
        (@album, 12, 'Death Will Bring Change', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f0/35/b6/f035b61d-99dc-a453-9f96-187c8520a8fd/mzaf_16333226078332759171.plus.aac.p.m4a'),
        (@album, 13, 'Tenderness', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1d/7d/58/1d7d58a7-46d1-e907-7286-f40922ccbb3f/mzaf_17563427121531642347.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Tame Impala - Currents Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Let It Happen', 467, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/77/68/1f/77681ffc-56e6-813c-e1bc-d94a9b5893c1/mzaf_570579359857462588.plus.aac.p.m4a'),
        (@album, 2, 'Nangs', 108, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/10/4f/52104f29-6ed3-86c5-a637-9b8831b53929/mzaf_9597696046563623581.plus.aac.p.m4a'),
        (@album, 3, 'The Moment', 255, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/d7/5b/6bd75b1c-fd09-1498-ad3f-232feb47b2d1/mzaf_6343127270446960346.plus.aac.p.m4a'),
        (@album, 4, 'Yes I''m Changing', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6c/2d/85/6c2d8590-7cc3-b805-ef00-590c45c44cbd/mzaf_9551388339365687998.plus.aac.p.m4a'),
        (@album, 5, 'Eventually', 319, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b5/3d/94/b53d94cc-50ce-f392-3084-d2959d0fa5bd/mzaf_6442612610758366337.plus.aac.p.m4a'),
        (@album, 6, 'Gossip', 55, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/05/9c/3b059c0b-e65a-f8e5-a7c2-dff8a4f9a498/mzaf_1814041890887427526.plus.aac.p.m4a'),
        (@album, 7, 'The Less I Know the Better', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5d/2a/2a/5d2a2a7c-a42f-901e-bbf7-d99c33323526/mzaf_5177778173802721769.plus.aac.p.m4a'),
        (@album, 8, 'Past Life', 228, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bf/06/ae/bf06ae7e-0e8a-d2c9-fd39-901062ed162d/mzaf_12716791539761852517.plus.aac.p.m4a'),
        (@album, 9, 'Disciples', 108, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f4/92/dd/f492dde0-2d9e-f7d1-7aed-b08b102dd74a/mzaf_8347831547755511862.plus.aac.p.m4a'),
        (@album, 10, '''Cause I''m a Man', 242, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/43/b5/a8/43b5a8cb-4a87-23c3-a2ad-e7a0cfd52fbe/mzaf_6556857980573530209.plus.aac.p.m4a'),
        (@album, 11, 'Reality In Motion', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/77/64/9e/77649e2b-387b-3040-9828-08e8b8f9242b/mzaf_2461232544264878946.plus.aac.p.m4a'),
        (@album, 12, 'Love/Paranoia', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f3/7a/45/f37a45da-7706-4348-c050-5b88a20c5553/mzaf_12488790436967025253.plus.aac.p.m4a'),
        (@album, 13, 'New Person, Same Old Mistakes', 362, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/55/9b/44/559b443e-06b6-bc62-f3f7-5f21a37971b0/mzaf_16483469776306833254.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'King Gizzard - Flight b741 Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Mirage City', 288, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9d/3b/6c/9d3b6cde-7ebc-014e-a35b-41e9428fd44a/mzaf_6539984059861890357.plus.aac.p.m4a'),
        (@album, 2, 'Antarctica', 272, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b2/b5/41/b2b541f4-b4cd-0ecb-658f-316d523dbe9d/mzaf_15430801579732518812.plus.aac.p.m4a'),
        (@album, 3, 'Raw Feel', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/69/dc/76/69dc76c9-e0cb-26d1-2b07-15638833c35e/mzaf_1730854957220127719.plus.aac.p.m4a'),
        (@album, 4, 'Field of Vision', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7e/0b/0e/7e0b0ef9-102a-1f11-e604-d933ee3d8de5/mzaf_12820883859665521287.plus.aac.p.m4a'),
        (@album, 5, 'Hog Calling Contest', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b8/45/20/b8452045-1b3e-2332-be45-e69b4e357048/mzaf_7232057397231660757.plus.aac.p.m4a'),
        (@album, 6, 'Le Risque', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b0/a1/db/b0a1dba5-0f2d-91ff-4941-2a6433a07302/mzaf_3243273046403773709.plus.aac.p.m4a'),
        (@album, 7, 'Flight b741', 238, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/62/4a/ef/624aef34-fd09-e5fc-f1fa-61d5e0ab265d/mzaf_11691088492761589886.plus.aac.p.m4a'),
        (@album, 8, 'Sad Pilot', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/41/e6/3b41e6a3-c565-fa9d-6633-6b232decd8cb/mzaf_1493232675413387996.plus.aac.p.m4a'),
        (@album, 9, 'Rats In The Sky', 187, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a4/42/b0/a442b0da-3e43-bfea-e0e8-589f3886349d/mzaf_5463919296895797485.plus.aac.p.m4a'),
        (@album, 10, 'Daily Blues', 462, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dd/1c/d5/dd1cd5e8-83b7-56e0-4756-9293684a9dd1/mzaf_14352911778106334887.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Beatles - White Album CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Back In the U.S.S.R.', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/22/f0/f9/22f0f9be-e890-d547-9bd9-22b039d11ca1/mzaf_67748781079386670.plus.aac.p.m4a'),
        (@album, 2, 'Dear Prudence', 236, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/67/e6/b1/67e6b144-5bab-33ef-ca80-4e00a90b1045/mzaf_5657385464291037677.plus.aac.p.m4a'),
        (@album, 3, 'Glass Onion', 138, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/29/14/e0/2914e098-9bfe-2e54-886a-49c4bb8769e7/mzaf_14499958596048445037.plus.aac.p.m4a'),
        (@album, 4, 'Ob-La-Di, Ob-La-Da', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c2/ee/e7/c2eee730-8947-7cdd-45f3-e9c0e373d010/mzaf_14763310702600918980.plus.aac.p.m4a'),
        (@album, 5, 'Wild Honey Pie', 53, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e7/df/ee/e7dfee87-71f4-8151-d20e-7e44599708ab/mzaf_5545086085773063128.plus.aac.p.m4a'),
        (@album, 6, 'The Continuing Story of Bungalow Bill', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0f/81/97/0f819776-763e-b604-17a3-445f242a8349/mzaf_6262937726896743310.plus.aac.p.m4a'),
        (@album, 7, 'While My Guitar Gently Weeps', 285, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/03/93/8b/03938bd3-3ffe-919b-fd7a-88aa675a1f4d/mzaf_12972449021563558427.plus.aac.p.m4a'),
        (@album, 8, 'Happiness Is a Warm Gun', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/95/b4/3a/95b43a7d-e13c-cd61-9296-e5dd78284992/mzaf_6113965096857412735.plus.aac.p.m4a'),
        (@album, 9, 'Martha My Dear', 149, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a5/c8/43/a5c84376-4f6f-3da0-2214-b83cbd245e8d/mzaf_7472038306721341683.plus.aac.p.m4a'),
        (@album, 10, 'I''m So Tired', 123, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/64/6c/32/646c327f-6d27-fe99-bd6d-2bae95d5a7d7/mzaf_16704082078337472825.plus.aac.p.m4a'),
        (@album, 11, 'Blackbird', 138, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d7/a8/7c/d7a87c46-c7c1-ad50-f7df-d69f9e5c7b30/mzaf_2918272753652652091.plus.aac.p.m4a'),
        (@album, 12, 'Piggies', 124, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bc/35/d3/bc35d3a1-522e-dae0-977d-cf3cade699c1/mzaf_9012381682562619136.plus.aac.p.m4a'),
        (@album, 13, 'Rocky Raccoon', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/02/64/bb/0264bb09-a713-da19-0348-750a9a646c0c/mzaf_17075359265657335246.plus.aac.p.m4a'),
        (@album, 14, 'Don''t Pass Me By', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/97/41/8a/97418a66-1ab9-752e-b9bc-74d79cd892b1/mzaf_6835298344929508780.plus.aac.p.m4a'),
        (@album, 15, 'Why Don''t We Do It In the Road?', 101, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8c/c0/85/8cc085e7-48b9-4694-0ffd-692639e4cc3b/mzaf_8262776534008165458.plus.aac.p.m4a'),
        (@album, 16, 'I Will', 106, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4e/8e/f9/4e8ef96b-7788-fa58-dc28-0393f74993ac/mzaf_15969866773391334274.plus.aac.p.m4a'),
        (@album, 17, 'Julia', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/27/3d/03/273d0374-e837-a467-5b46-1800a24bc073/mzaf_1944140069882186760.plus.aac.p.m4a'),
        (@album, 18, 'Birthday', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cc/40/76/cc4076a1-9000-808c-7079-d17a9a615ea9/mzaf_3399960243570605978.plus.aac.p.m4a'),
        (@album, 19, 'Yer Blues', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2d/8f/d6/2d8fd698-1061-9e8c-fe5e-185d5d9f4a18/mzaf_4051329669474549271.plus.aac.p.m4a'),
        (@album, 20, 'Mother Nature''s Son', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a9/c6/80/a9c68056-6716-ddbd-590d-8826dca247ca/mzaf_4283108596879895312.plus.aac.p.m4a'),
        (@album, 21, 'Everybody''s Got Something to Hide Except Me and My Monkey', 145, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/71/d1/54/71d1543a-dbf9-2b89-93dc-2991569d12e5/mzaf_6144556047288352850.plus.aac.p.m4a'),
        (@album, 22, 'Sexy Sadie', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b5/60/f4/b560f45d-165f-127d-8ebf-6d5de5cca036/mzaf_9994696373807574194.plus.aac.p.m4a'),
        (@album, 23, 'Helter Skelter', 270, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c9/ed/ab/c9edabe4-71a6-0513-e4d1-c3fb9a6391a9/mzaf_3133377077883364914.plus.aac.p.m4a'),
        (@album, 24, 'Long, Long, Long', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6a/63/22/6a632222-dfeb-c67a-b4e3-17fd345ca371/mzaf_3535245362811189036.plus.aac.p.m4a'),
        (@album, 25, 'Revolution 1', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/23/5d/c4/235dc4c0-a141-8083-25ba-aa19b9cab128/mzaf_17501815019835281894.plus.aac.p.m4a'),
        (@album, 26, 'Honey Pie', 161, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/81/6d/6b816df6-4416-627d-872b-f9b8b92c9d9c/mzaf_3544895817228006977.plus.aac.p.m4a'),
        (@album, 27, 'Savoy Truffle', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e4/27/5a/e4275a32-249b-3fe7-9330-cb0148f7964c/mzaf_4794866333162775521.plus.aac.p.m4a'),
        (@album, 28, 'Cry Baby Cry', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6b/62/db/6b62db39-7758-91a8-9685-f4f8a2c3c6c7/mzaf_6158011373190417555.plus.aac.p.m4a'),
        (@album, 29, 'Revolution 9', 502, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f2/dc/86/f2dc8605-b92c-f3d4-3cca-d4c1be7c5429/mzaf_3638153306800980565.plus.aac.p.m4a'),
        (@album, 30, 'Good Night', 192, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/a2/02/3ba202be-7d8c-2884-f1e6-c87bbd76b451/mzaf_11243006028340059057.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Motörhead - Ace of Spades CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Ace of Spades', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c9/92/05/c992051c-dc1e-eed5-b153-3bd6d9c5d581/mzaf_12000067792525113010.plus.aac.p.m4a'),
        (@album, 2, 'Love Me Like a Reptile', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/41/a7/0e/41a70e76-ae9f-9f4f-194b-0de5dcfb9051/mzaf_9936091797726483984.plus.aac.p.m4a'),
        (@album, 3, 'Shoot You in the Back', 159, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dd/9e/e9/dd9ee991-1f0c-7af9-4be2-7c0b43744f20/mzaf_8147636181379783151.plus.aac.p.m4a'),
        (@album, 4, 'Live to Win', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/72/58/22/72582217-b971-2756-83bb-ee13b11f4876/mzaf_10925321880717788416.plus.aac.p.m4a'),
        (@album, 5, 'Fast and Loose', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/db/04/17/db041751-8617-3d53-bd29-1d1ada12b794/mzaf_15839671868947049472.plus.aac.p.m4a'),
        (@album, 6, '(We Are) The Roadcrew', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/58/d4/d1/58d4d12a-d595-64d7-01ce-62af962f3d6e/mzaf_14815231136141965314.plus.aac.p.m4a'),
        (@album, 7, 'Fire Fire', 163, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d0/8e/af/d08eaf29-d729-469c-7768-039a5ffb1e7c/mzaf_1307400229670718441.plus.aac.p.m4a'),
        (@album, 8, 'Jailbait', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1a/f0/2d/1af02d6c-d1a0-4154-76ee-3f60ec9d0c31/mzaf_10867935784179275170.plus.aac.p.m4a'),
        (@album, 9, 'Dance', 157, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/45/24/1d/45241d28-ccf0-a4dd-aa50-d30993f61461/mzaf_15971524834074489150.plus.aac.p.m4a'),
        (@album, 10, 'Bite the Bullet', 98, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/04/1d/52041d34-d284-a81e-87ab-27d0a2c45e11/mzaf_3617676437983742836.plus.aac.p.m4a'),
        (@album, 11, 'The Chase Is Better Than the Catch', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/cf/82/47cf82fc-fe9e-96a5-8492-99e62ab78dce/mzaf_271400793932679603.plus.aac.p.m4a'),
        (@album, 12, 'The Hammer', 167, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a0/67/d8/a067d8f1-d2bb-fc99-0f7f-ba9d5b1b3566/mzaf_9996962438682769351.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Red Hot Chili Peppers - By the Way CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'By the Way', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/de/bf/e7/debfe7e1-fc0b-d56b-f408-39251bd27bfa/mzaf_9290614631646921806.plus.aac.p.m4a'),
        (@album, 2, 'Universally Speaking', 258, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f2/39/e8/f239e812-e53f-e5ca-c1d9-c5f78c000258/mzaf_7342189828020278731.plus.aac.p.m4a'),
        (@album, 3, 'This Is the Place', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ff/85/a4/ff85a459-ddc8-6a9d-7a0c-2e0a7a11d760/mzaf_7455070798145665616.plus.aac.p.m4a'),
        (@album, 4, 'Dosed', 311, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/85/2f/70/852f7062-aa91-36ef-15d1-62012288c9c4/mzaf_12233230454927582263.plus.aac.p.m4a'),
        (@album, 5, 'Don''t Forget Me', 277, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9f/6a/6a/9f6a6aa7-79cd-75ca-a944-3fbe820c507a/mzaf_1236244120989821228.plus.aac.p.m4a'),
        (@album, 6, 'The Zephyr Song', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/aa/de/a7/aadea73c-b20b-9112-f595-d2a508d74700/mzaf_13355521719536313323.plus.aac.p.m4a'),
        (@album, 7, 'Can''t Stop', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/74/c4/62/74c462b7-3f9b-c744-7b27-75dc13e956a8/mzaf_17956135004516972137.plus.aac.p.m4a'),
        (@album, 8, 'I Could Die for You', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c6/5f/43/c65f4377-f3bc-f824-f220-25c1315d7e90/mzaf_4483740294234224903.plus.aac.p.m4a'),
        (@album, 9, 'Midnight', 294, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/92/44/02/924402b9-89bf-1d44-1f11-b7bbbd010cc1/mzaf_2089644415973639356.plus.aac.p.m4a'),
        (@album, 10, 'Throw Away Your Television', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bd/b0/ef/bdb0ef5e-846f-5dc9-e2aa-0e13fe317341/mzaf_10036550265767189041.plus.aac.p.m4a'),
        (@album, 11, 'Cabron', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/02/57/d6/0257d6e6-2c2e-d0ca-4468-299322483897/mzaf_6385675499287653200.plus.aac.p.m4a'),
        (@album, 12, 'Tear', 316, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6f/26/af/6f26afe1-a9d9-aa59-c318-0808cf94cea6/mzaf_1529794848527549960.plus.aac.p.m4a'),
        (@album, 13, 'On Mercury', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a7/95/1a/a7951abb-c697-7c38-85c3-d5f85804bbaf/mzaf_10016749323168704504.plus.aac.p.m4a'),
        (@album, 14, 'Minor Thing', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c6/82/c6/c682c647-2dcd-eaf1-7b54-b258a1e3453b/mzaf_13914660870490749832.plus.aac.p.m4a'),
        (@album, 15, 'Warm Tape', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/81/be/3c/81be3c71-8bce-f570-0896-affbc9e4592b/mzaf_11255415602260132845.plus.aac.p.m4a'),
        (@album, 16, 'Venice Queen', 367, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c5/5f/73/c55f73e4-de64-9564-e98b-cf218fcfab82/mzaf_9291920883360146402.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Radiohead - Pablo Honey CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'You', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4b/2f/27/4b2f272e-e6a9-6885-243b-2f340f643dcc/mzaf_15768635216852473012.plus.aac.p.m4a'),
        (@album, 2, 'Creep', 239, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/91/07/a1/9107a13f-9179-34a9-89d6-a9569777195c/mzaf_9360083878255871917.plus.aac.p.m4a'),
        (@album, 3, 'How Do You?', 132, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7b/1c/94/7b1c946e-33d9-fa48-98f3-0fac6eb81b9f/mzaf_8335737919795807107.plus.aac.p.m4a'),
        (@album, 4, 'Stop Whispering', 326, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a7/6d/96/a76d9606-8173-9b32-808c-df9350d6177d/mzaf_6873229919701080966.plus.aac.p.m4a'),
        (@album, 5, 'Thinking About You', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6a/f8/10/6af810f9-a22e-dfe9-8cf0-f8f5c7218bdc/mzaf_14566478663390009941.plus.aac.p.m4a'),
        (@album, 6, 'Anyone Can Play Guitar', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/26/f3/a4/26f3a414-5e1e-2fe7-ec9d-089aee378cf8/mzaf_9404312883013235022.plus.aac.p.m4a'),
        (@album, 7, 'Ripcord', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fe/b9/8d/feb98dd2-daf3-dd69-523b-ba44d78f55c7/mzaf_1948196648958829010.plus.aac.p.m4a'),
        (@album, 8, 'Vegetable', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/aa/a3/6b/aaa36b31-d091-2c7c-cd29-4c5b14fa905a/mzaf_2363438455497809642.plus.aac.p.m4a'),
        (@album, 9, 'Prove Yourself', 145, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b4/5f/e3/b45fe31c-13ee-afd3-0702-e913cb0d5a3a/mzaf_10206340838891271250.plus.aac.p.m4a'),
        (@album, 10, 'I Can''t', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a6/b4/ee/a6b4ee09-6647-e597-001b-b30a71176ed2/mzaf_3062674468487528054.plus.aac.p.m4a'),
        (@album, 11, 'Lurgee', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ba/86/e4/ba86e425-2d5f-322e-d9ca-0b6be6b966a9/mzaf_9147109114266583923.plus.aac.p.m4a'),
        (@album, 12, 'Blow Out', 282, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e0/ef/43/e0ef43f7-f236-3a3f-ce07-47b91381f931/mzaf_18323931413788775304.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Foo Fighters - The Colour and the Shape CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Doll', 84, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/92/4a/ec/924aec54-e956-70ce-24a5-82400d1f0475/mzaf_11768894213447941019.plus.aac.p.m4a'),
        (@album, 2, 'Monkey Wrench', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f2/e4/03/f2e40311-ed8c-69fa-5f02-c1dd6adf7b6c/mzaf_9235822901006162411.plus.aac.p.m4a'),
        (@album, 3, 'Hey, Johnny Park!', 248, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/eb/6f/b2/eb6fb249-b0a6-a9d5-dfdf-417a4d48bff4/mzaf_16152602904647711377.plus.aac.p.m4a'),
        (@album, 4, 'My Poor Brain', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/69/62/97/69629758-b279-be52-8810-9b640a4dab5b/mzaf_12263326909249537770.plus.aac.p.m4a'),
        (@album, 5, 'Wind Up', 151, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e1/b3/c9/e1b3c9af-195e-2e7b-6c6a-b91cf0d96237/mzaf_17453674629853769919.plus.aac.p.m4a'),
        (@album, 6, 'Up In Arms', 136, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/55/94/18/55941873-ea52-becb-efdf-902a75aa65be/mzaf_9482364613804742105.plus.aac.p.m4a'),
        (@album, 7, 'My Hero', 260, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cf/10/6c/cf106c8a-15fd-c52c-2c2e-74b006eeb0bd/mzaf_5800004634144456526.plus.aac.p.m4a'),
        (@album, 8, 'See You', 147, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ca/59/58/ca5958f6-5f9a-1bc1-a842-8f36862203c4/mzaf_2196527186351702276.plus.aac.p.m4a'),
        (@album, 9, 'Enough Space', 156, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e4/10/ef/e410eff6-8b8e-df43-d6f6-a9e4928c65ee/mzaf_4009489296351529419.plus.aac.p.m4a'),
        (@album, 10, 'February Stars', 289, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/86/02/60/86026078-b443-15e6-97c4-3fabedab29ff/mzaf_2798937763535271857.plus.aac.p.m4a'),
        (@album, 11, 'Everlong', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/35/25/c7/3525c700-8776-5b4d-fdd2-7754b26c7fbf/mzaf_10256655135081434791.plus.aac.p.m4a'),
        (@album, 12, 'Walking After You', 304, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/62/fa/6b/62fa6ba8-1b7d-ac45-09b0-0d74a501937b/mzaf_11432680693077122931.plus.aac.p.m4a'),
        (@album, 13, 'New Way Home', 340, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/31/11/2f/31112fd4-3486-e80b-787c-59b840d19704/mzaf_18405162099724412679.plus.aac.p.m4a'),
        (@album, 14, 'The Colour And The Shape', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/42/68/5e/42685e3f-3aa4-1658-dace-28d21c957751/mzaf_15383491823763649701.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Pearl Jam - Ten CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Once', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8e/fb/57/8efb573b-8862-fc4d-366e-bcd75e2cba7a/mzaf_8337848446590743324.plus.aac.p.m4a'),
        (@album, 2, 'Even Flow', 293, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/da/80/24/da8024c0-1a8b-4b49-cb83-6f8503f3ed29/mzaf_16656260325224733599.plus.aac.p.m4a'),
        (@album, 3, 'Alive', 341, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/37/7f/14/377f14d3-61d3-471f-d21b-2f11f49467cc/mzaf_6667861949058372764.plus.aac.p.m4a'),
        (@album, 4, 'Why Go', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a7/52/3d/a7523d22-0e36-314b-60c0-c3f45d29dac2/mzaf_10490450244714867859.plus.aac.p.m4a'),
        (@album, 5, 'Black', 343, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a7/98/a4/a798a4a2-dc88-1dcc-8afa-c14998734b1c/mzaf_8383293445281438560.plus.aac.p.m4a'),
        (@album, 6, 'Jeremy', 318, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/71/fc/d1/71fcd10a-4f96-b74d-6e0f-a698511bd275/mzaf_14342018487207443547.plus.aac.p.m4a'),
        (@album, 7, 'Oceans', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ff/37/25/ff372592-c0cb-b2f4-b194-09bb4903af68/mzaf_654106054064139591.plus.aac.p.m4a'),
        (@album, 8, 'Porch', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/02/e8/83/02e88338-4aaf-bd4a-7cc4-ae3386d6f58e/mzaf_7679975303503822367.plus.aac.p.m4a'),
        (@album, 9, 'Garden', 299, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/64/9c/a7/649ca77f-27fc-c34e-16f5-c5323c9045d0/mzaf_15938001031559843216.plus.aac.p.m4a'),
        (@album, 10, 'Deep', 258, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/90/c5/6d/90c56d10-f4f0-1880-430c-e82cc419cd3c/mzaf_4044349078945668781.plus.aac.p.m4a'),
        (@album, 11, 'Release', 546, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dc/f5/7c/dcf57c35-9f71-9f51-3557-1275c2ae30c0/mzaf_17384952027976519121.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Alice in Chains - Dirt CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Them Bones', 149, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/27/78/7e/27787e23-7ac5-9ae6-ae4a-83287fdf239a/mzaf_14056381434751094528.plus.aac.p.m4a'),
        (@album, 2, 'Dam That River', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c3/5c/52/c35c5248-3bf4-f500-37c0-c5c34e02b4fb/mzaf_4190995705343523948.plus.aac.p.m4a'),
        (@album, 3, 'Rain When I Die', 362, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b5/68/21/b568211d-e2c6-e969-2970-8bb444d6cef2/mzaf_5584186128806633192.plus.aac.p.m4a'),
        (@album, 4, 'Down In a Hole', 338, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/fa/b9/08fab9c8-720a-0360-01f8-e3062c47d816/mzaf_9303305019374822686.plus.aac.p.m4a'),
        (@album, 5, 'Sickman', 329, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1c/74/57/1c7457a1-e368-28b6-ee75-41511e8062c1/mzaf_10127234543015908639.plus.aac.p.m4a'),
        (@album, 6, 'Rooster', 374, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/14/d6/76/14d6768a-feda-4317-fdb2-d15754317160/mzaf_18229668378833917078.plus.aac.p.m4a'),
        (@album, 7, 'Junkhead', 310, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6f/4f/22/6f4f228b-ed15-df80-7234-daf2e562a2e7/mzaf_13276791989183273208.plus.aac.p.m4a'),
        (@album, 8, 'Dirt', 316, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7a/53/92/7a539234-0e71-03f1-4c7e-f4e8e62c86f3/mzaf_6629344474097100714.plus.aac.p.m4a'),
        (@album, 9, 'God Smack', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c6/45/45/c64545f7-97ad-8c27-e2f5-085b87f05372/mzaf_9269432773197671048.plus.aac.p.m4a'),
        (@album, 10, 'Untitled', 44, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3d/72/07/3d720796-0de5-3367-4432-8119475bcb19/mzaf_6183447803982493038.plus.aac.p.m4a'),
        (@album, 11, 'Hate to Feel', 316, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e3/7c/04/e37c0440-e59b-795a-3555-b68760518346/mzaf_382233449882067966.plus.aac.p.m4a'),
        (@album, 12, 'Angry Chair', 288, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6c/e6/d9/6ce6d98f-e68e-2148-cee1-b9cbfb8342fa/mzaf_3871468143947187912.plus.aac.p.m4a'),
        (@album, 13, 'Would?', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/92/7a/3e/927a3ed1-97c0-5daf-0d2b-d3dc121d1b4f/mzaf_11866576957388442195.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Sublime - 40oz. to Freedom CD');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Waiting for My Ruca', 140, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b0/f4/c9/b0f4c9b5-7b15-2163-83e8-574072831bb7/mzaf_4388761054439299915.plus.aac.p.m4a'),
        (@album, 2, '40oz. to Freedom', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/96/db/c3/96dbc394-d208-8ac4-eef2-d5e65af8b07f/mzaf_16638859204017921743.plus.aac.p.m4a'),
        (@album, 3, 'Smoke Two Joints', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f8/75/62/f8756270-19ca-22e2-742e-50164ebca485/mzaf_8999885868806008758.plus.aac.p.m4a'),
        (@album, 4, 'We''re Only Gonna Die for Our Arrogance', 187, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9e/0c/18/9e0c18d6-ffd8-a945-ceb0-1572f2fd6632/mzaf_14338219537025713382.plus.aac.p.m4a'),
        (@album, 5, 'Don''t Push', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/00/cb/17/00cb17fd-fa38-be4a-b7ce-1e46e6914ce2/mzaf_2926783913293514326.plus.aac.p.m4a'),
        (@album, 6, '5446 Thats My Number / Ball and Chain', 318, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b2/e1/4a/b2e14ad4-af93-40fc-0767-2e69eb482c4e/mzaf_8366145279084650120.plus.aac.p.m4a'),
        (@album, 7, 'Badfish', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/82/d1/d7/82d1d72a-4534-800a-0ef9-e86e72f08264/mzaf_1697721613418289556.plus.aac.p.m4a'),
        (@album, 8, 'Let''s Go Get Stoned', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e9/51/1f/e9511f59-2806-93c0-68c3-729996c6c634/mzaf_5887147758628663212.plus.aac.p.m4a'),
        (@album, 9, 'New Thrash', 90, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/09/89/86/098986d3-a6ac-9757-c235-31f68e5d6900/mzaf_18067930102090444642.plus.aac.p.m4a'),
        (@album, 10, 'Scarlet Begonias', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/89/57/9d/89579d34-14d6-084a-9b4f-da77808fb21f/mzaf_1990040092755323305.plus.aac.p.m4a'),
        (@album, 11, 'Live at E''s', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/eb/8c/a3/eb8ca371-3bf2-4b32-5605-4917f81e4eed/mzaf_16944230530735196393.plus.aac.p.m4a'),
        (@album, 12, 'D.J.''s', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/15/a4/a6/15a4a684-8c3c-d412-9652-26d5d3d52892/mzaf_1898138303186530617.plus.aac.p.m4a'),
        (@album, 13, 'Chica Me Tipo', 136, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ea/42/4b/ea424b46-5036-59b9-5f51-4cca84618acd/mzaf_3023660136433008425.plus.aac.p.m4a'),
        (@album, 14, 'Right Back', 169, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3f/5d/5e/3f5d5e20-620c-88af-60a2-734fef05c214/mzaf_11849783903133086597.plus.aac.p.m4a'),
        (@album, 15, 'What Happened', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0e/a1/8e/0ea18e8a-78c0-5c90-ae15-e9a60088827c/mzaf_10268137308227736338.plus.aac.p.m4a'),
        (@album, 16, 'New Song', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/de/e6/56/dee65650-9c60-7f61-8388-cf29257adc7a/mzaf_1219673454925481871.plus.aac.p.m4a'),
        (@album, 17, 'Ebin', 212, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e9/2c/14/e92c14be-a140-9000-a691-3c075764aa2a/mzaf_9630723384247523501.plus.aac.p.m4a'),
        (@album, 18, 'Date Rape', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/09/9f/e5/099fe548-7979-43ff-e0d6-aad1e0621bc0/mzaf_4648163223203886920.plus.aac.p.m4a'),
        (@album, 19, 'Hope', 103, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0a/21/1f/0a211f7f-7b5f-00f3-1181-1177d9db147a/mzaf_13198751091483226515.plus.aac.p.m4a'),
        (@album, 20, 'KRS-One', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/db/66/28/db66284a-5e9c-13cb-f8b2-6d30377f52d6/mzaf_4344334872114706989.plus.aac.p.m4a'),
        (@album, 21, 'Rivers of Babylon', 150, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/23/36/bb/2336bbba-736b-56b9-5878-3b3c698bc0a5/mzaf_6194761711336304666.plus.aac.p.m4a'),
        (@album, 22, 'Thanx', 263, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1c/e5/f0/1ce5f0c9-b9fb-5f04-f0a9-96778184bda0/mzaf_11387236170737017774.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Faye Webster - Atlanta Millionaires Club Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Room Temperature', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ad/58/a8/ad58a885-49b6-5f6f-7f3c-83a53367dfcd/mzaf_17786782150100585879.plus.aac.p.m4a'),
        (@album, 2, 'Right Side of My Neck', 153, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c0/7b/94/c07b94c4-9e32-f5cf-d5d7-4be5a81de3c3/mzaf_11887277500147069284.plus.aac.p.m4a'),
        (@album, 3, 'Hurts Me Too', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ce/ea/12/ceea12e9-ca2d-ba90-1e74-77ee0a7d9cef/mzaf_18412094737963945598.plus.aac.p.m4a'),
        (@album, 4, 'Pigeon', 158, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/94/d2/82/94d282b7-d0b2-36f9-8d5f-9feae80a062a/mzaf_14817279914125825031.plus.aac.p.m4a'),
        (@album, 5, 'Jonny', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/40/53/6d/40536dbd-9cf8-fc13-5c88-07677993e2a3/mzaf_8470777764399094015.plus.aac.p.m4a'),
        (@album, 6, 'Kingston', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4d/b0/1f/4db01f28-77f2-8613-32ae-0947c9838316/mzaf_1149506235924617031.plus.aac.p.m4a'),
        (@album, 7, 'Come to Atlanta', 153, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a1/72/96/a1729699-0687-7a13-1efe-cb8bde13d90b/mzaf_7991185649481472895.plus.aac.p.m4a'),
        (@album, 8, 'What Used to Be Mine', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ba/16/55/ba16555e-f556-7b60-1abc-85035aa7db4c/mzaf_3271851651139857475.plus.aac.p.m4a'),
        (@album, 9, 'Flowers (feat. Father)', 262, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ca/53/5e/ca535e15-84f6-5816-2970-837b4e673671/mzaf_17642873396695648940.plus.aac.p.m4a'),
        (@album, 10, 'Jonny (Reprise)', 120, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cc/b0/73/ccb073d0-9d52-1af5-1f19-fdce8ef54e5d/mzaf_4880543745820451688.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Faye Webster - I Know I''m Funny haha Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Better Distractions', 250, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cf/6a/58/cf6a5816-e131-0bed-b0f4-1e118891c2cd/mzaf_5881542479720695290.plus.aac.p.m4a'),
        (@album, 2, 'Sometimes', 273, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c0/18/08/c0180841-e822-1061-4f12-af16620605e9/mzaf_16413034458256437689.plus.aac.p.m4a'),
        (@album, 3, 'I Know I''m Funny haha', 164, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/11/55/6c/11556c45-6641-2927-cbf8-96f067ed2170/mzaf_9814375338620258059.plus.aac.p.m4a'),
        (@album, 4, 'In a Good Way', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0f/0a/3b/0f0a3bf4-4cbf-cbcd-396a-e3dbd5567a90/mzaf_8442294402067057194.plus.aac.p.m4a'),
        (@album, 5, 'Kind Of', 325, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/85/fe/90/85fe9007-adff-321e-862c-4b243be82b34/mzaf_1567853355105963275.plus.aac.p.m4a'),
        (@album, 6, 'Cheers', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ed/21/65/ed21654b-baa1-e395-f366-80f22b429e34/mzaf_1777442831189358943.plus.aac.p.m4a'),
        (@album, 7, 'Both All the Time', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f7/11/dc/f711dc5e-f1c8-b6ab-b008-c7e990f48421/mzaf_4169344495399539003.plus.aac.p.m4a'),
        (@album, 8, 'A Stranger', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5a/9e/64/5a9e6455-a5fb-8d82-f6aa-74fa6ecfbdc4/mzaf_11791227093329403033.plus.aac.p.m4a'),
        (@album, 9, 'A Dream With a Baseball Player', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b8/cf/49/b8cf494d-1902-7132-08a4-7b541c4889ab/mzaf_7505811117557977117.plus.aac.p.m4a'),
        (@album, 10, 'Overslept (feat. mei ehara)', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a7/c4/1f/a7c41f8e-eb94-25d3-c913-1dce26c45fb5/mzaf_6996153989620765180.plus.aac.p.m4a'),
        (@album, 11, 'Half of Me', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7a/6a/7e/7a6a7e13-fadf-95c2-0d3c-d0a509da1292/mzaf_10174242691351711465.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Smashing Pumpkins - Siamese Dream Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Cherub Rock', 297, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/70/c6/02/70c6025b-0aee-3506-0857-4f62387ca0ce/mzaf_12241401809215360870.plus.aac.p.m4a'),
        (@album, 2, 'Quiet', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3b/fd/71/3bfd71b5-558e-a6aa-90bc-f6991f1725fb/mzaf_15194035986007210524.plus.aac.p.m4a'),
        (@album, 3, 'Today', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c2/dd/f7/c2ddf7dd-f8d5-18ee-0ea1-658a7441145b/mzaf_5814503050448650956.plus.aac.p.m4a'),
        (@album, 4, 'Hummer', 416, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d6/92/d6/d692d625-542c-9416-4426-ca7d994ec343/mzaf_8816307488271454211.plus.aac.p.m4a'),
        (@album, 5, 'Rocket', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c2/70/54/c27054d2-776e-7735-9985-6b39e4d9fc34/mzaf_4842911900689905711.plus.aac.p.m4a'),
        (@album, 6, 'Disarm', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/aa/55/46/aa5546e0-5796-b0ed-7ddf-fa2714a96f06/mzaf_2012488970549680300.plus.aac.p.m4a'),
        (@album, 7, 'Soma', 398, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/39/27/ae/3927aee4-e687-99e1-171a-b97436554289/mzaf_10883080604925349477.plus.aac.p.m4a'),
        (@album, 8, 'Geek U.S.A.', 313, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/69/2d/34/692d34e9-93e3-3876-6686-523496231e8e/mzaf_12227617485428915726.plus.aac.p.m4a'),
        (@album, 9, 'Mayonaise', 349, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/85/cc/06/85cc06eb-adb6-7dc0-f3c6-b251d3a578e1/mzaf_12887461593520156664.plus.aac.p.m4a'),
        (@album, 10, 'Spaceboy', 267, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ce/8d/0f/ce8d0f11-87cf-fb2f-02d0-9d5ace5e47ba/mzaf_5787004337705602570.plus.aac.p.m4a'),
        (@album, 11, 'Silverfuck', 523, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b0/43/fc/b043fcca-e640-5136-82d5-1380724ae712/mzaf_17645745301785541726.plus.aac.p.m4a'),
        (@album, 12, 'Sweet Sweet', 99, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/05/17/08/051708ad-4c64-e2c0-2ddd-26a4ab1fae72/mzaf_13698922468343896313.plus.aac.p.m4a'),
        (@album, 13, 'Luna', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/30/2c/eb/302cebda-601a-d7cd-4fde-67f4545f4268/mzaf_18010820703147720385.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Smashing Pumpkins - The Aeroplane Flies High Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Bullet with Butterfly Wings', 261, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b1/5b/0f/b15b0fd9-97a7-2d92-561a-417c2106c486/mzaf_10508076005245469142.plus.aac.p.m4a'),
        (@album, 2, '...Said Sadly', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/53/a3/b9/53a3b92e-7c6c-9151-fd31-de9806a2648d/mzaf_5194121712518730903.plus.aac.p.m4a'),
        (@album, 3, 'You''re All I''ve Got Tonight', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b0/8d/63/b08d63a1-463b-09f8-8a6d-eb01f3816ab3/mzaf_1651314334018639168.plus.aac.p.m4a'),
        (@album, 4, 'Clones (We''re All)', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/50/0f/f6/500ff6b1-90ef-a327-5fa9-1019dbfd807f/mzaf_16570364923414143118.plus.aac.p.m4a'),
        (@album, 5, 'Dreaming', 314, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5d/70/d0/5d70d0c0-0be6-d120-2b46-4c5e2483294a/mzaf_11786967000141253765.plus.aac.p.m4a'),
        (@album, 6, 'A Night Like This', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/51/9a/ad/519aadea-33d5-b6fb-8797-e56ea052188f/mzaf_12354269031964753851.plus.aac.p.m4a'),
        (@album, 7, 'Destination Unknown', 257, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/04/4d/40/044d4028-d7ca-3347-9303-f29f363a078c/mzaf_10846737506750939483.plus.aac.p.m4a'),
        (@album, 8, '1979', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/17/79/4c/17794cbc-9566-114c-a5de-595e95d845cd/mzaf_11796719999554170631.plus.aac.p.m4a'),
        (@album, 9, 'Ugly', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/49/5c/1e/495c1ec4-4fd6-953b-4a51-5e0df0e7ab70/mzaf_4765551701102563787.plus.aac.p.m4a'),
        (@album, 10, 'The Boy', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d9/59/8a/d9598a37-0a5c-2f0d-8ddd-35228c8ef6d5/mzaf_15527029937233499582.plus.aac.p.m4a'),
        (@album, 11, 'Cherry', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/56/c8/a3/56c8a302-180c-4776-5b16-ff9100a2a08b/mzaf_14833103626428586579.plus.aac.p.m4a'),
        (@album, 12, 'Believe', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/22/cd/d0/22cdd0c9-a9b2-9477-b95b-d950169a8015/mzaf_4004159559723025765.plus.aac.p.m4a'),
        (@album, 13, 'Set the Ray to Jerry', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c6/9b/ba/c69bba27-1f8d-5154-a2a8-096d56487dd7/mzaf_16618443973451082017.plus.aac.p.m4a'),
        (@album, 14, 'Zero', 159, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/59/e3/0e/59e30e52-c5fc-b40f-9976-e853660f7e70/mzaf_12371542453465050812.plus.aac.p.m4a'),
        (@album, 15, 'God', 189, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ac/1d/5c/ac1d5c60-ee57-909c-d0b0-abad8716f560/mzaf_7490912757732319216.plus.aac.p.m4a'),
        (@album, 16, 'Mouths of Babes', 226, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c3/4a/90/c34a90f0-ea29-0203-db80-fed25b44df6c/mzaf_14495942720157703410.plus.aac.p.m4a'),
        (@album, 17, 'Tribute to Johnny', 153, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d9/75/be/d975be54-abb4-4f31-0f53-79f7df8badec/mzaf_8043991186704962218.plus.aac.p.m4a'),
        (@album, 18, 'Marquis In Spades', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e7/0b/ff/e70bffd0-2ed7-6413-cfca-22b30387709d/mzaf_15900020451106884766.plus.aac.p.m4a'),
        (@album, 19, 'Pennies', 149, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c0/d9/58/c0d95817-6c0a-da2e-de31-ca42969dec45/mzaf_9598994743575337031.plus.aac.p.m4a'),
        (@album, 20, 'Pastichio Medley', 1381, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ba/15/dc/ba15dc5b-8ef4-27b1-d85d-81aa36c7dfb5/mzaf_4967564686477129269.plus.aac.p.m4a'),
        (@album, 21, 'Tonight, Tonight', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/15/2f/7b/152f7bee-2a66-a8a5-cf5e-754558acc8ca/mzaf_12960822533534373389.plus.aac.p.m4a'),
        (@album, 22, 'Meladori Magpie', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/73/3f/54/733f5445-6024-14f6-3fd6-9aab8057ed8f/mzaf_7871572331701847382.plus.aac.p.m4a'),
        (@album, 23, 'Rotten Apples', 184, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f2/c4/52/f2c4520c-dc19-efad-2096-7f69d63bc867/mzaf_10168585598890053777.plus.aac.p.m4a'),
        (@album, 24, 'Jupiter''s Lament', 152, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bf/e1/3e/bfe13e77-07c0-b690-c07c-e073b9b2433a/mzaf_3125408594223716912.plus.aac.p.m4a'),
        (@album, 25, 'Medellia of the Gray Skies', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/94/f0/e8/94f0e80e-95f1-3788-58f9-b31f854f10bc/mzaf_9179373650233337005.plus.aac.p.m4a'),
        (@album, 26, 'Blank', 176, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f1/ca/09/f1ca0980-ea68-095a-ca8b-fc21859e201e/mzaf_894982837168164801.plus.aac.p.m4a'),
        (@album, 27, 'Tonite Reprise', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d4/6c/0a/d46c0aa3-681f-6bf4-c982-1aebcf1c88dc/mzaf_740138948052306528.plus.aac.p.m4a'),
        (@album, 28, 'Thirty-Three', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ff/41/e7/ff41e776-e7f2-3974-3145-b6be76de405a/mzaf_13708162788228485286.plus.aac.p.m4a'),
        (@album, 29, 'The Last Song', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b9/28/92/b928922b-603c-6b38-53f9-ebd49e23ed8c/mzaf_2170245323564620020.plus.aac.p.m4a'),
        (@album, 30, 'The Aeroplane Flies High (Turns Left, Looks Right)', 516, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fa/ff/0c/faff0cd4-08ed-fbb8-f00e-0c7a232aee2e/mzaf_6352722982487386100.plus.aac.p.m4a'),
        (@album, 31, 'Transformer', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b6/3a/6f/b63a6f0e-f4ad-3e76-5e92-d9b2f0a4701c/mzaf_16909874398872977930.plus.aac.p.m4a'),
        (@album, 32, 'The Bells', 139, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/13/e2/5b/13e25b2e-aa4c-3816-5634-5bb1e167a67e/mzaf_12696857309743980431.plus.aac.p.m4a'),
        (@album, 33, 'My Blue Heaven', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5c/c2/c4/5cc2c4cc-0b28-d24c-e875-98d0e510788d/mzaf_15166093741211445016.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Tyler, the Creator - Flower Boy Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Foreword (feat. Rex Orange County)', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ee/db/67/eedb6760-c697-83e1-acb5-2ea1fa958e78/mzaf_7993218034043048276.plus.aac.p.m4a'),
        (@album, 2, 'Where This Flower Blooms (feat. Frank Ocean)', 195, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/50/40/ba/5040bad5-3ca0-1509-d8aa-4c906def4950/mzaf_252493802621229880.plus.aac.p.m4a'),
        (@album, 3, 'Sometimes...', 36, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/87/dd/3f/87dd3f31-ff3f-0e9d-65eb-812b5197f92c/mzaf_7576439254720938730.plus.aac.p.m4a'),
        (@album, 4, 'See You Again (feat. Kali Uchis)', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/31/02/74/31027419-5368-a447-5fbd-d052d9d3cbc4/mzaf_11445750342311530033.plus.aac.p.m4a'),
        (@album, 5, 'Who Dat Boy (feat. A$AP Rocky)', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2a/4a/38/2a4a38d1-a691-7751-8812-802e4c61aae1/mzaf_17969204585228728276.plus.aac.p.m4a'),
        (@album, 6, 'Pothole (feat. Jaden Smith)', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c8/6a/fb/c86afb21-ce4c-a3d6-3ee8-34a6fe641fd6/mzaf_9069041157955460266.plus.aac.p.m4a'),
        (@album, 7, 'Garden Shed (feat. Estelle)', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a0/e6/49/a0e64964-2386-af5c-d17e-85fe74b856c9/mzaf_6553301396696241951.plus.aac.p.m4a'),
        (@album, 8, 'Boredom (feat. Rex Orange County & Anna of the North)', 321, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a7/01/c6/a701c678-d42a-9fb2-0dab-b4df795b33be/mzaf_16988942496007806398.plus.aac.p.m4a'),
        (@album, 9, 'I Ain''t Got Time!', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5a/e2/b6/5ae2b67a-fa0d-992e-39df-41030d0f1ff3/mzaf_10003990930177447504.plus.aac.p.m4a'),
        (@album, 10, '911 / Mr. Lonely (feat. Frank Ocean & Steve Lacy)', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9f/0a/b5/9f0ab58b-d22a-5624-0a6c-7a5230bf13eb/mzaf_17135694824510082887.plus.aac.p.m4a'),
        (@album, 11, 'Droppin'' Seeds (feat. Lil'' Wayne)', 60, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/72/a3/3a/72a33a06-4e1c-4fae-3aff-ac3ed7b59e60/mzaf_2761017640909869152.plus.aac.p.m4a'),
        (@album, 12, 'November', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1c/c5/f4/1cc5f470-5584-3f5f-c574-e626e6755e49/mzaf_5925393100839547922.plus.aac.p.m4a'),
        (@album, 13, 'Glitter', 225, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3c/49/60/3c4960c6-fd34-cd47-bae9-d0d504ac419f/mzaf_16136870946999611438.plus.aac.p.m4a'),
        (@album, 14, 'Enjoy Right Now, Today', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f9/74/3a/f9743aac-6037-85ab-2cb5-e5e214e500dc/mzaf_12340842187902083744.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Tyler, the Creator - Call Me If You Get Lost Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'SIR BAUDELAIRE (feat. DJ Drama)', 89, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/67/ef/d8/67efd8de-4dbc-594b-6a7c-0b2b525e8a07/mzaf_13269157170153879553.plus.aac.p.m4a'),
        (@album, 2, 'CORSO', 146, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/82/18/d9/8218d954-307a-6cb0-6af8-5a5ee2d99800/mzaf_807340948194204838.plus.aac.p.m4a'),
        (@album, 3, 'LEMONHEAD (feat. 42 Dugg)', 131, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/18/11/c0/1811c057-7cb1-1052-3d4c-1683806832fd/mzaf_5479113732163308329.plus.aac.p.m4a'),
        (@album, 4, 'WUSYANAME (feat. YoungBoy Never Broke Again & Ty Dolla $ign)', 122, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/90/16/6e/90166eb7-d7c0-2d97-ed5f-2bfc4777785f/mzaf_11700581615222654508.plus.aac.p.m4a'),
        (@album, 5, 'LUMBERJACK', 138, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a9/f1/4f/a9f14ff9-a0de-9233-2d17-e5299bd7d93c/mzaf_10776343782448897624.plus.aac.p.m4a'),
        (@album, 6, 'HOT WIND BLOWS (feat. Lil Wayne)', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0f/3e/3c/0f3e3c79-2745-81f9-d65e-fb9696182b90/mzaf_6976150508892692963.plus.aac.p.m4a'),
        (@album, 7, 'MASSA', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5a/51/79/5a51794c-090b-a45d-41ec-ede0182881cd/mzaf_3013036022417139494.plus.aac.p.m4a'),
        (@album, 8, 'RUNITUP (feat. Teezo Touchdown)', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f2/ec/04/f2ec0408-00b3-2165-fa5a-96fd5f2945d4/mzaf_17151918373486980736.plus.aac.p.m4a'),
        (@album, 9, 'MANIFESTO (feat. Domo Genesis)', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e1/82/a4/e182a408-a2f9-556c-03d0-4c8caff5feed/mzaf_5704780396882835439.plus.aac.p.m4a'),
        (@album, 10, 'SWEET / I THOUGHT YOU WANTED TO DANCE (feat. Brent Faiyaz & Fana Hues)', 588, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a5/72/a0/a572a084-fa29-8775-b3ff-6f18f877b937/mzaf_10025268643955750888.plus.aac.p.m4a'),
        (@album, 11, 'MOMMA TALK', 71, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dc/98/de/dc98de6e-658d-3a85-5b99-b14becb0cc43/mzaf_18099103673542296369.plus.aac.p.m4a'),
        (@album, 12, 'RISE! (feat. DAISY WORLD)', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/4f/70/184f7028-2d70-2925-bb6a-3997538ea493/mzaf_3221678581664225500.plus.aac.p.m4a'),
        (@album, 13, 'BLESSED', 58, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/02/dd/89/02dd8979-b7b5-f821-0662-818f8c3e378f/mzaf_5929919246142069825.plus.aac.p.m4a'),
        (@album, 14, 'JUGGERNAUT (feat. Lil Uzi Vert & Pharrell Williams)', 146, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a1/2e/8f/a12e8f55-3365-5296-4cf6-9bed445967da/mzaf_2043662344834655000.plus.aac.p.m4a'),
        (@album, 15, 'WILSHIRE', 516, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c1/a5/67/c1a5676b-9e72-4584-87b2-c0502286f368/mzaf_9914050990468501027.plus.aac.p.m4a'),
        (@album, 16, 'SAFARI', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a0/1b/de/a01bdeb4-8cc6-5e6e-6573-97422c3a642d/mzaf_6969565908038206765.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Tyler, The Creator - Goblin Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Goblin', 409, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bb/80/46/bb8046a8-1139-3b57-5ea1-d9ecd0f18a56/mzaf_18303634893742690695.plus.aac.p.m4a'),
        (@album, 2, 'Yonkers', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/29/4f/65/294f652f-14a5-ddaa-edd8-462f6e208654/mzaf_5778258656569646008.plus.aac.p.m4a'),
        (@album, 3, 'Radicals', 438, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7a/48/81/7a4881fa-3b97-f692-310c-dd1fa2909136/mzaf_8086399029722787699.plus.aac.p.m4a'),
        (@album, 4, 'She (feat. Frank Ocean)', 253, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e0/7e/bc/e07ebcb3-beb9-504b-33ea-966019a245d9/mzaf_2094028867647379860.plus.aac.p.m4a'),
        (@album, 5, 'Transylvania', 192, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/47/42/2d/47422d77-7a05-8bb4-7802-a6c0f82ea55f/mzaf_15728672741196814731.plus.aac.p.m4a'),
        (@album, 6, 'Nightmare', 322, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/83/0e/7a/830e7acb-fdff-8923-3638-bb44d1eb887b/mzaf_6646661331748572974.plus.aac.p.m4a'),
        (@album, 7, 'Tron Cat', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8b/4a/0f/8b4a0fe5-1efe-874c-024e-f38d8f60dd3f/mzaf_12654352923065162136.plus.aac.p.m4a'),
        (@album, 8, 'Her', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0f/74/a8/0f74a889-1873-1617-c54e-afc909700275/mzaf_13398201117221805002.plus.aac.p.m4a'),
        (@album, 9, 'Sandwitches (feat. Hodgy Beats)', 291, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/96/eb/16/96eb1668-976d-0f4b-2dac-96770eaf68bf/mzaf_1980972882684168020.plus.aac.p.m4a'),
        (@album, 10, 'Fish', 380, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a6/95/94/a6959494-c688-24f0-483a-960d1e71ae82/mzaf_7457478896238477458.plus.aac.p.m4a'),
        (@album, 11, 'Analog (feat. Hodgy Beats)', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7f/75/80/7f7580bb-a27d-5433-b07b-f8d035603c80/mzaf_10412547258851766023.plus.aac.p.m4a'),
        (@album, 12, 'B.S.D. (feat. Jasper Dolphin & Taco)', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/20/24/78/20247899-0342-2d54-607b-cda5cb1771ea/mzaf_4183650141844747131.plus.aac.p.m4a'),
        (@album, 13, 'Window (feat. Domo Genesis, Frank Ocean, Hodgy Beats & Mike G)', 480, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b2/64/2e/b2642e77-1f15-6ccd-8f32-5f471009f6c6/mzaf_5278233911320415980.plus.aac.p.m4a'),
        (@album, 14, 'AU79', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/79/1e/e6/791ee657-dbf8-5643-f368-627061a39660/mzaf_15725932478550757030.plus.aac.p.m4a'),
        (@album, 15, 'Golden', 343, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dc/2b/8c/dc2b8c11-0421-c2be-a513-d2da6860d5de/mzaf_9360509687431836339.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Neighbourhood - I Love You. Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'How', 315, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/15/63/55/1563555e-c0bd-e1f3-26ee-41e702540fb7/mzaf_13071586121599209790.plus.aac.p.m4a'),
        (@album, 2, 'Afraid', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b2/e6/5c/b2e65c86-b1aa-841b-4778-e1efb9a8bc30/mzaf_9313872770654963935.plus.aac.p.m4a'),
        (@album, 3, 'Everybody''s Watching Me (Uh Oh)', 238, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/34/27/35/342735fa-ab80-a508-be3c-5bc74aeec0b6/mzaf_9516213109197454128.plus.aac.p.m4a'),
        (@album, 4, 'Sweater Weather', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8c/37/20/8c372047-2727-8054-9411-0e4867643dd8/mzaf_10169659262182214119.plus.aac.p.m4a'),
        (@album, 5, 'Let It Go', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ed/0f/fb/ed0ffbf7-fda7-739a-e207-f133595e02a1/mzaf_10920005693368557832.plus.aac.p.m4a'),
        (@album, 6, 'Alleyways', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fd/5e/fd/fd5efd35-d28f-f2c3-99ac-0c2f91faff33/mzaf_11205615947296099861.plus.aac.p.m4a'),
        (@album, 7, 'W.D.Y.W.F.M?', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3d/8c/0e/3d8c0e96-3eae-d90f-5deb-0df604d5074c/mzaf_3354514836925369284.plus.aac.p.m4a'),
        (@album, 8, 'Flawless', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5f/dc/c0/5fdcc075-9df1-5ba4-bb1c-f6e683583f9c/mzaf_2148214263977602645.plus.aac.p.m4a'),
        (@album, 9, 'Female Robbery', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/42/03/c0/4203c0af-5cad-3056-f846-d602e4796980/mzaf_751872228890457.plus.aac.p.m4a'),
        (@album, 10, 'Staying Up', 268, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d7/fe/94/d7fe94b0-182c-246b-4fba-24bd5dd2445a/mzaf_6477981200515076022.plus.aac.p.m4a'),
        (@album, 11, 'Float', 261, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b1/8c/e8/b18ce810-799a-5adc-6b69-ff2dbad0425e/mzaf_3282816837199070748.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Clairo - Immunity Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Alewife', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/16/21/3d/16213dab-7632-4bc1-ea00-27e4e6f50c39/mzaf_1231509492299821569.plus.aac.p.m4a'),
        (@album, 2, 'Impossible', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a7/f0/26/a7f0261a-1a25-a696-bf56-3f8cc5a72519/mzaf_10756946358009563124.plus.aac.p.m4a'),
        (@album, 3, 'Closer To You', 184, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a3/99/20/a3992098-8c09-3113-d364-3b464e053c91/mzaf_5057537464216496747.plus.aac.p.m4a'),
        (@album, 4, 'North', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/05/6f/10/056f10d6-69d8-dfd9-cb20-f56488e6145f/mzaf_2899020345006665601.plus.aac.p.m4a'),
        (@album, 5, 'Bags', 261, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/67/b9/3d/67b93d4e-07cb-cd11-7d64-88762c42a230/mzaf_15744728589488284514.plus.aac.p.m4a'),
        (@album, 6, 'Softly', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bf/24/ea/bf24ea08-17a7-49cc-260e-f3df961df89c/mzaf_18258349558984991426.plus.aac.p.m4a'),
        (@album, 7, 'Sofia', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ab/07/c3/ab07c302-c230-3ea4-1b42-5106ac1fa63e/mzaf_10931443449617694693.plus.aac.p.m4a'),
        (@album, 8, 'White Flag', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/79/e9/85/79e985ff-20c4-16e4-6e87-9bbaeef5e939/mzaf_7660588888423487584.plus.aac.p.m4a'),
        (@album, 9, 'Feel Something', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/13/16/af/1316afd7-9cc4-92f3-8ffe-9385465faa37/mzaf_16019089457965065896.plus.aac.p.m4a'),
        (@album, 10, 'Sinking', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f3/53/86/f3538664-5ff7-f111-4420-7ba70c9b495f/mzaf_18169718525012592000.plus.aac.p.m4a'),
        (@album, 11, 'I Wouldn''t Ask You', 416, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f2/56/b0/f256b0c2-e8f8-f38d-f429-1b0fce4e059a/mzaf_2749075754522028617.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'PinkPantheress - Heaven Knows Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Another life (feat. Rema)', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/17/63/47176370-edd1-29b3-cc3d-e6d7e2b24648/mzaf_16541736358868790230.plus.aac.p.m4a'),
        (@album, 2, 'True romance', 137, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/23/d8/b9/23d8b9e7-de74-1a88-712d-b87ff801e05f/mzaf_4331182190933740480.plus.aac.p.m4a'),
        (@album, 3, 'Mosquito', 147, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/11/f6/ce/11f6ce3d-07a7-ec6e-cee0-dcfae30b9044/mzaf_3004441274667734713.plus.aac.p.m4a'),
        (@album, 4, 'The aisle', 166, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/70/84/81/7084813b-c8f2-03ad-25f6-37ff6f01d249/mzaf_2214409408457171155.plus.aac.p.m4a'),
        (@album, 5, 'Nice to meet you (feat. Central Cee)', 162, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/26/88/d2/2688d270-8af8-99b3-1764-a1555298f637/mzaf_2926216983955014738.plus.aac.p.m4a'),
        (@album, 6, 'Bury me (feat. Kelela)', 125, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/24/c5/54/24c55479-696f-9fbf-83ae-afb82bd74154/mzaf_14074616164184582652.plus.aac.p.m4a'),
        (@album, 7, 'Internet baby (interlude)', 132, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1a/44/ab/1a44ab1d-ed6d-cece-3a61-f3fb03d90935/mzaf_12073780992935545616.plus.aac.p.m4a'),
        (@album, 8, 'Ophelia', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5d/4b/a3/5d4ba388-81b3-c381-59d2-ea355d778cbd/mzaf_14370411359990697405.plus.aac.p.m4a'),
        (@album, 9, 'Feel complete', 163, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1f/b4/be/1fb4be60-8a3e-1b03-a842-e104d7421149/mzaf_17250115819072754382.plus.aac.p.m4a'),
        (@album, 10, 'Blue', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/73/bc/d4/73bcd49e-72d2-13fc-78a1-4c7950d7116f/mzaf_12814592094352509332.plus.aac.p.m4a'),
        (@album, 11, 'Feelings', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/58/d0/42/58d0423e-6574-17d0-4cac-e49c29315b93/mzaf_10370512637840942470.plus.aac.p.m4a'),
        (@album, 12, 'Capable of love', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/24/a8/a7/24a8a73d-b292-ceeb-16b1-c3702e67c7e6/mzaf_11335815758594644106.plus.aac.p.m4a'),
        (@album, 13, 'Boy''s a liar, Pt. 2', 131, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/72/98/15/72981574-7759-dcf3-3b53-1570c379dd43/mzaf_13770193654217725346.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'TV Girl - Who Really Cares Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Taking What''s Not Yours', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bc/84/ed/bc84edc3-0e1a-94e4-9e88-33e832ecbaa0/mzaf_14100922480166249330.plus.aac.p.m4a'),
        (@album, 2, 'Song About Me', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3b/04/3c/3b043cf1-8837-09a5-1394-75e2e7cc8b77/mzaf_8704237558930322801.plus.aac.p.m4a'),
        (@album, 3, 'Cigarettes out the Window', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1a/19/55/1a195597-7109-9370-877b-9389c6fc53a6/mzaf_15014305413558557994.plus.aac.p.m4a'),
        (@album, 4, 'Till You Tell Me to Leave', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dd/8b/8f/dd8b8f71-6921-df50-938d-048ac8815b56/mzaf_6677998729891872841.plus.aac.p.m4a'),
        (@album, 5, 'Not Allowed', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/59/0a/34/590a34c4-54c7-8dfd-4a17-25c02ef588ae/mzaf_605024209093513323.plus.aac.p.m4a'),
        (@album, 6, '(Do the) Act Like You Never Met Me', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6a/d6/73/6ad673ed-724a-0cb3-6210-0b6f633f6c06/mzaf_4165085301204129302.plus.aac.p.m4a'),
        (@album, 7, 'Safeword', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dc/a7/9c/dca79cac-f072-b146-1225-b313d6524ac7/mzaf_961035122100364994.plus.aac.p.m4a'),
        (@album, 8, 'For You', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/74/c1/a6/74c1a657-087b-b809-42a8-c95e03247351/mzaf_2751790876097944432.plus.aac.p.m4a'),
        (@album, 9, 'Loving Machine', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0e/39/8c/0e398c58-6df5-d299-638a-e9074b46dc0c/mzaf_10939661514850793923.plus.aac.p.m4a'),
        (@album, 10, 'Heaven Is a Bedroom', 279, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/19/12/b9/1912b9b3-857c-03f2-ec34-8bb2a8dc2142/mzaf_11968616098312637841.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Lorde - Pure Heroine Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Tennis Court', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/28/89/a3/2889a355-da79-aa04-e2d5-94a160c138d0/mzaf_588919740836770661.plus.aac.p.m4a'),
        (@album, 2, '400 Lux', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/17/cb/16/17cb168e-e09d-aa9b-ef87-751c97b03edd/mzaf_10780393206985118200.plus.aac.p.m4a'),
        (@album, 3, 'Royals', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e7/b6/98/e7b698e4-ce3f-613f-f84a-86625aeee1e4/mzaf_13424106343364364831.plus.aac.p.m4a'),
        (@album, 4, 'Ribs', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/13/8c/1a/138c1a93-5fdf-f1a3-c288-c0fd8d7c8d2f/mzaf_12940840614985303434.plus.aac.p.m4a'),
        (@album, 5, 'Buzzcut Season', 247, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/b7/f6/6bb7f630-b2f8-89c3-1a10-6d0692f8fe99/mzaf_10895452081851500963.plus.aac.p.m4a'),
        (@album, 6, 'Team', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/74/c2/46/74c24675-7cdd-d09e-b39c-223a2881686d/mzaf_13266583961202843842.plus.aac.p.m4a'),
        (@album, 7, 'Glory and Gore', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/48/ae/8a/48ae8a83-950b-d1d8-84ec-d4a97ed9735d/mzaf_2605904928126646039.plus.aac.p.m4a'),
        (@album, 8, 'Still Sane', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c5/cb/d3/c5cbd34a-cd72-eefc-60d1-d6cd05522562/mzaf_13615524196606146305.plus.aac.p.m4a'),
        (@album, 9, 'White Teeth Teens', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a1/19/9b/a1199bab-f82d-2872-02cf-27d82a50f7de/mzaf_16661155048552489108.plus.aac.p.m4a'),
        (@album, 10, 'A World Alone', 294, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f0/9a/d8/f09ad815-aac9-fdfd-2136-1f84bad94ff5/mzaf_17980213763807556421.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'beabadoobee - Loveworm Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Disappear', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/99/1b/69/991b6998-7d9c-8923-2de8-dd56bc06ddcf/mzaf_9939892965288881721.plus.aac.p.m4a'),
        (@album, 2, '1999', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1c/2a/9f/1c2a9fa5-0d1f-a8da-4bde-617ec398ec7f/mzaf_14249720799794304768.plus.aac.p.m4a'),
        (@album, 3, 'Apple Cider', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/03/c0/cb/03c0cb68-1d53-ecf1-0270-9773e474c632/mzaf_10111946672920658836.plus.aac.p.m4a'),
        (@album, 4, 'Ceilings', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0b/d0/c7/0bd0c728-b659-3bf7-43ca-8605d928c7fa/mzaf_1357230735861535374.plus.aac.p.m4a'),
        (@album, 5, 'Angel', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/62/5f/d7/625fd764-b5cb-8fb6-676f-34c76c08642d/mzaf_6667982943161081604.plus.aac.p.m4a'),
        (@album, 6, 'You Lie All the Time', 251, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/eb/da/96/ebda9682-8529-83b3-a607-3c5b9fbe16c6/mzaf_17386483975033648336.plus.aac.p.m4a'),
        (@album, 7, 'Soren', 242, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/52/d5/a0/52d5a0a3-04f7-c7e5-45e8-a4e68793e575/mzaf_8287357923552361680.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Cigarettes After Sex - Cigarettes After Sex Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'K.', 320, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/91/06/ec/9106ec5f-6dad-d8f8-0745-8e3ad98438bb/mzaf_10776239593810001655.plus.aac.p.m4a'),
        (@album, 2, 'Each Time You Fall in Love', 290, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0a/62/96/0a6296fb-c6d9-972a-3ea8-4551ca660bda/mzaf_14875951605378095402.plus.aac.p.m4a'),
        (@album, 3, 'Sunsetz', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/44/a4/4a/44a44a75-0576-12fa-6002-2f464c091102/mzaf_17923299166743083363.plus.aac.p.m4a'),
        (@album, 4, 'Apocalypse', 290, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b1/43/b0/b143b0ee-863a-8f7c-3c56-a67110ef1591/mzaf_10438092015459317290.plus.aac.p.m4a'),
        (@album, 5, 'Flash', 274, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e0/5b/10/e05b1091-4a1d-335e-67c2-9c78e771eae3/mzaf_13355282379050475405.plus.aac.p.m4a'),
        (@album, 6, 'Sweet', 292, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1f/56/4a/1f564a2c-ecbb-47ac-1aed-b171f48acfb8/mzaf_2289328977316131156.plus.aac.p.m4a'),
        (@album, 7, 'Opera House', 365, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6e/2e/00/6e2e00ef-95e1-622d-114e-fec568692753/mzaf_5439623287797616326.plus.aac.p.m4a'),
        (@album, 8, 'Truly', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cd/c4/ae/cdc4aeb2-873b-8a28-8d6e-83e358da5dcb/mzaf_9760323933008504334.plus.aac.p.m4a'),
        (@album, 9, 'John Wayne', 258, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a1/f6/dc/a1f6dccd-b3fe-1463-ed9f-e9de7db056a0/mzaf_6951302062012584312.plus.aac.p.m4a'),
        (@album, 10, 'Young & Dumb', 273, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ec/7b/de/ec7bde3f-3e02-1037-c8ed-deaa5f31a269/mzaf_1096645539985623610.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Kali Uchis - Isolation Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Body Language (Intro)', 136, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ba/e7/4f/bae74ffd-ae72-74f3-b317-20a2128fb723/mzaf_14224436152962410202.plus.aac.p.m4a'),
        (@album, 2, 'Miami (feat. BIA)', 244, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/50/4e/78/504e78da-e477-f4bd-e1ff-4a0f64c4f00a/mzaf_12226569090735089272.plus.aac.p.m4a'),
        (@album, 3, 'Just a Stranger (feat. Steve Lacy)', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/17/bb/d4/17bbd41f-7600-d330-ca14-fd53b9dfb3b0/mzaf_2299110405722616406.plus.aac.p.m4a'),
        (@album, 4, 'Flight 22', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ab/55/fd/ab55fda5-3ca4-6eed-0859-e1a196ebb097/mzaf_11359330566151893993.plus.aac.p.m4a'),
        (@album, 5, 'Your Teeth In My Neck', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/21/7c/1f/217c1f24-a422-b970-02eb-40754a2ed7b1/mzaf_12590598999164192868.plus.aac.p.m4a'),
        (@album, 6, 'Tyrant (feat. Jorja Smith)', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0c/bb/70/0cbb70f5-274c-63af-5926-4ee5b67440ba/mzaf_11158319529105221840.plus.aac.p.m4a'),
        (@album, 7, 'Dead To Me', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3e/de/9a/3ede9a97-d049-d909-35f8-991547654053/mzaf_9075597226592098128.plus.aac.p.m4a'),
        (@album, 8, 'Nuestro Planeta (feat. Reykon)', 203, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e3/f0/f3/e3f0f3c7-106c-71be-d11a-9db9a7e3e6d0/mzaf_14306123287956071559.plus.aac.p.m4a'),
        (@album, 9, 'In My Dreams', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/86/23/da/8623da62-8fe2-fa93-045d-b8d1f0782a23/mzaf_15215321686276554783.plus.aac.p.m4a'),
        (@album, 10, 'Gotta Get Up (Interlude)', 113, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7d/6c/f2/7d6cf229-0ba7-4a84-ff85-e82fa79e7dbf/mzaf_6061948348009288339.plus.aac.p.m4a'),
        (@album, 11, 'Tomorrow', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1c/4a/09/1c4a09b2-7992-fb83-a009-d515038072d0/mzaf_3756573750812091763.plus.aac.p.m4a'),
        (@album, 12, 'Coming Home (Interlude)', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f9/ed/08/f9ed088e-b014-7e9a-e1a7-c2af01eb8ef7/mzaf_18386100464483885350.plus.aac.p.m4a'),
        (@album, 13, 'After the Storm (feat. Tyler, The Creator & Bootsy Collins)', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/42/3a/7e/423a7ebc-f952-7032-71f7-faa6356a856b/mzaf_1113637335617379367.plus.aac.p.m4a'),
        (@album, 14, 'Feel Like a Fool', 185, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4e/76/2a/4e762a5b-b386-782e-4f94-250bd2412d7a/mzaf_6945021470154130106.plus.aac.p.m4a'),
        (@album, 15, 'Killer', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8e/37/71/8e37711f-274b-d584-ff03-f8e08b1bf5c1/mzaf_3859142448110087278.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Kali Uchis - Red Moon In Venus Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'in My Garden...', 25, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/aa/e4/81/aae48104-3bf1-6a86-6ecd-bb7673375b40/mzaf_6288292420775046326.plus.aac.p.m4a'),
        (@album, 2, 'I Wish you Roses', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/17/de/f6/17def639-ca7c-4762-5afc-84dd25153f5e/mzaf_10652099534010236651.plus.aac.p.m4a'),
        (@album, 3, 'Worth the Wait (feat. Omar Apollo)', 151, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d2/08/d9/d208d9ce-cdd6-8d10-dc5d-ec4448e1a379/mzaf_4021168020098046556.plus.aac.p.m4a'),
        (@album, 4, 'Love Between...', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e6/c8/f1/e6c8f19f-72b1-916b-fc7d-f2f13fc0cac4/mzaf_10603125335601620638.plus.aac.p.m4a'),
        (@album, 5, 'All Mine', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0c/8f/a0/0c8fa05c-535e-6bf1-356a-7303d49ea14f/mzaf_7001743957867581483.plus.aac.p.m4a'),
        (@album, 6, 'Fantasy (feat. Don Toliver)', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ab/1e/86/ab1e867c-7ce6-bd06-4092-4ff9b04b8c5e/mzaf_10107721623283507089.plus.aac.p.m4a'),
        (@album, 7, 'Como Te Quiero Yo', 135, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/22/72/05/227205a5-bf22-979c-1bc0-c7ed6dcd53eb/mzaf_13268538422271812967.plus.aac.p.m4a'),
        (@album, 8, 'Hasta Cuando', 129, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/17/2b/0b/172b0b3d-a847-7104-d9e0-19ff40b5012a/mzaf_17501223990214314704.plus.aac.p.m4a'),
        (@album, 9, 'Endlessly', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0e/41/06/0e410684-7ab0-5ca0-52dd-756f8597a977/mzaf_9178889191153243203.plus.aac.p.m4a'),
        (@album, 10, 'Moral Conscience', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/90/58/e0/9058e0b1-e442-30b0-7a25-3c54488d2a5d/mzaf_13978923192778993196.plus.aac.p.m4a'),
        (@album, 11, 'Not Too Late (interlude)', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ce/de/64/cede6495-a04a-f052-ab79-5ae04c32798b/mzaf_13401151173218018233.plus.aac.p.m4a'),
        (@album, 12, 'Blue', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/37/00/2a/37002a4a-73a3-97b6-a07f-367ad71193fc/mzaf_1565254915784605688.plus.aac.p.m4a'),
        (@album, 13, 'Deserve Me', 266, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/92/12/2f/92122fec-b26a-3c46-8920-6aa893bd8c29/mzaf_10197390703810338526.plus.aac.p.m4a'),
        (@album, 14, 'Moonlight', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ca/38/d1/ca38d17f-751f-5365-1ceb-bd9f48b2676c/mzaf_71441183533561207.plus.aac.p.m4a'),
        (@album, 15, 'Happy Now', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6a/b1/0a/6ab10aa1-aadc-9b73-9839-2d037e3a9660/mzaf_13603087975644020773.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Blood Orange - Negro Swan Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Orlando', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/f4/4f/18f44fe5-1ad0-9f12-b036-34468a7e7279/mzaf_12288958751864484151.plus.aac.p.m4a'),
        (@album, 2, 'Saint', 192, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d6/41/ac/d641acc1-dd7f-12cc-c030-a66c21612fa5/mzaf_9354579888873490647.plus.aac.p.m4a'),
        (@album, 3, 'Take Your Time', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cf/43/c4/cf43c4d0-889c-a6b7-5e7c-ac7b25064934/mzaf_7246008221670009909.plus.aac.p.m4a'),
        (@album, 4, 'Hope (feat. Puff Daddy & Tei Shi)', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9e/ea/c6/9eeac6af-1d7c-93c0-6def-c7ef70f8287c/mzaf_1111201220687747734.plus.aac.p.m4a'),
        (@album, 5, 'Jewelry', 272, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9f/8a/3e/9f8a3e16-1065-3c04-ac76-b00edfcbe6ad/mzaf_389232132623025416.plus.aac.p.m4a'),
        (@album, 6, 'Family (feat. Janet Mock)', 42, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9c/84/7e/9c847e90-f498-655b-362b-1e3815d3a543/mzaf_249545339718976715.plus.aac.p.m4a'),
        (@album, 7, 'Charcoal Baby', 242, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4e/e1/7f/4ee17fe6-b996-f46f-0b00-d5361b802cef/mzaf_6942069272625135481.plus.aac.p.m4a'),
        (@album, 8, 'Vulture Baby', 74, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e1/ca/3c/e1ca3cb2-a498-42f0-3932-9acc4c1c5532/mzaf_11697262862679508000.plus.aac.p.m4a'),
        (@album, 9, 'Chewing Gum (feat. A$AP Rocky & Project Pat)', 264, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4a/5f/5c/4a5f5c6a-9ccb-547b-2e6b-010a70afbf0b/mzaf_10887320111716881048.plus.aac.p.m4a'),
        (@album, 10, 'Holy Will (feat. Ian Isiah)', 262, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/82/db/9b/82db9bd6-ee28-dd01-6c52-0d4c1941ef16/mzaf_11234531329099676557.plus.aac.p.m4a'),
        (@album, 11, 'Dagenham Dream', 165, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/58/6c/54/586c548e-ef0c-9cb7-2615-988796ae0f3a/mzaf_844080433375136852.plus.aac.p.m4a'),
        (@album, 12, 'Nappy Wonder', 158, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/df/b2/95/dfb295fe-c3eb-0404-a747-8e00a95d2653/mzaf_2005075948605183841.plus.aac.p.m4a'),
        (@album, 13, 'Runnin’ (feat. Georgia Anne Muldrow)', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/65/90/64/6590642e-b76f-9ae5-dbf0-050a541ebbe9/mzaf_6806756400410978613.plus.aac.p.m4a'),
        (@album, 14, 'Out Of Your League (feat. Steve Lacy)', 141, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/10/2a/aa/102aaa58-f6c3-4231-0684-0a64604350ac/mzaf_12396225243455790563.plus.aac.p.m4a'),
        (@album, 15, 'Minetta Creek', 118, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b5/7d/60/b57d607f-d1f5-8aa7-221d-e09f15528f2d/mzaf_1407424232548133331.plus.aac.p.m4a'),
        (@album, 16, 'Smoke', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b0/88/8a/b0888a0f-1529-556e-1ce3-9459d71bd8ef/mzaf_13902052329212746179.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Solange - True Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Losing You', 260, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1b/0d/36/1b0d363a-9b63-f97b-666f-8df3f2315130/mzaf_3733668300483629036.plus.aac.p.m4a'),
        (@album, 2, 'Some Things Never Seem To F*****g Work', 298, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/49/c4/6d/49c46d8e-fb05-a690-a7c0-eaa3f2ded327/mzaf_3897456291598881258.plus.aac.p.m4a'),
        (@album, 3, 'Locked In Closets', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9a/2e/44/9a2e440c-d798-4809-db33-f8848595bd33/mzaf_16080903582884916636.plus.aac.p.m4a'),
        (@album, 4, 'Lovers In the Parking Lot', 262, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/61/9f/91/619f9187-5c1b-882b-94c5-cfbe40d8d33d/mzaf_17912320122738073588.plus.aac.p.m4a'),
        (@album, 5, 'Don''t Let Me Down', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/24/46/f7/2446f7d5-2bbd-8c99-bae1-bd4b51b252e3/mzaf_2583112070208821223.plus.aac.p.m4a'),
        (@album, 6, 'Looks Good With Trouble', 91, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e8/5c/29/e85c292f-5d91-f3e7-1280-1fe5a27580a7/mzaf_11184015083157753208.plus.aac.p.m4a'),
        (@album, 7, 'Bad Girls (Verdine Version)', 311, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/02/dd/a8/02dda8bb-0ee8-29dc-d3a7-b462e655b1f6/mzaf_8325543723115922833.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Ryan Beatty - Boy in Jeans Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Haircut', 216, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8e/48/a6/8e48a68d-049a-cadb-9081-ccababc6a651/mzaf_16937257699606848432.plus.aac.p.m4a'),
        (@album, 2, 'Euro', 241, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/66/00/57/660057bc-d5ae-432a-8638-085b45d746f2/mzaf_5252428011754281897.plus.aac.p.m4a'),
        (@album, 3, 'Cupid', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ca/de/6a/cade6a29-9b42-956e-25c1-1d0463ce08f7/mzaf_2980215561959432105.plus.aac.p.m4a'),
        (@album, 4, 'Bruise', 237, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/04/a6/a2/04a6a28e-391d-e024-6edd-d8e17438e2be/mzaf_17684955709791232003.plus.aac.p.m4a'),
        (@album, 5, 'Camo', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e9/9b/60/e99b6099-d659-17c7-ce64-ba6d35d2a71d/mzaf_13778060764300516603.plus.aac.p.m4a'),
        (@album, 6, 'Party''s Over', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3d/9c/f2/3d9cf2f5-19d8-53d6-0dfb-32d0519f07ac/mzaf_15938617028517011347.plus.aac.p.m4a'),
        (@album, 7, 'Money', 246, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0d/3e/cc/0d3ecc31-3f58-8230-b475-f223626d6792/mzaf_1265385685379380517.plus.aac.p.m4a'),
        (@album, 8, 'God in Jeans', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ca/9a/f3/ca9af349-519e-83ae-addd-d880e88d841c/mzaf_10281914853132913183.plus.aac.p.m4a'),
        (@album, 9, 'Crash', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1c/95/29/1c952964-43c9-4a7b-1c78-d3891d2c80f2/mzaf_2816560349076555401.plus.aac.p.m4a'),
        (@album, 10, 'Powerslide', 187, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/35/b3/9c/35b39c20-5a1a-e599-c3c9-d49944ff8314/mzaf_12650785105477999372.plus.aac.p.m4a'),
        (@album, 11, 'Speed', 239, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cb/c8/96/cbc896bd-ca84-03bb-296d-def36655cb34/mzaf_2983682630603122900.plus.aac.p.m4a'),
        (@album, 12, 'Pink Floyd', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/47/fa/4e/47fa4ee6-98b6-f6d4-65ae-f787d8a7dfb0/mzaf_6769338363250041757.plus.aac.p.m4a'),
        (@album, 13, 'Flash', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a0/7a/e2/a07ae2cc-0fbe-08c2-3ae4-2be865beafd1/mzaf_9277718406848254283.plus.aac.p.m4a'),
        (@album, 14, 'Rhinestone', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/80/9c/3c/809c3c25-8253-9698-e6fa-23f655ce1185/mzaf_10297373264284135422.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Steve Lacy - Apollo XXI Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Only If', 101, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/62/a0/b7/62a0b7d0-40b3-a7ff-6ef9-abff6c35056c/mzaf_15416947520368895029.plus.aac.p.m4a'),
        (@album, 2, 'Like me (feat. DAISY WORLD)', 544, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4d/5b/6e/4d5b6e96-d868-d9dc-b377-f00b190e4876/mzaf_10976757300515269299.plus.aac.p.m4a'),
        (@album, 3, 'Playground', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1d/eb/03/1deb03bd-f829-4c7a-a3c8-63adf646563e/mzaf_16664139210667865574.plus.aac.p.m4a'),
        (@album, 4, 'Basement Jack', 110, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/7d/66/8e/7d668ecd-5567-9e5b-263f-fecc61eff906/mzaf_7652770163706122513.plus.aac.p.m4a'),
        (@album, 5, 'Guide', 142, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ad/7a/8a/ad7a8ab5-8a7f-988c-6967-7bec6b45bf71/mzaf_1583502757474066530.plus.aac.p.m4a'),
        (@album, 6, 'Lay Me down', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ee/0c/ca/ee0cca8f-03c6-6a93-7607-8a87d6c53fdf/mzaf_11247384473710219602.plus.aac.p.m4a'),
        (@album, 7, 'Hate CD', 160, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/87/a7/bf/87a7bfa5-0de9-52e0-a11a-86af901d8562/mzaf_17391327906031091260.plus.aac.p.m4a'),
        (@album, 8, 'In Lust We Trust', 121, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/98/3b/a3/983ba3de-a6a6-1034-7872-a541684da359/mzaf_5542528562424102361.plus.aac.p.m4a'),
        (@album, 9, 'Love 2 Fast', 223, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4a/6b/2a/4a6b2aa7-bc82-0c54-63b7-cd6ea95242de/mzaf_13084867291218948931.plus.aac.p.m4a'),
        (@album, 10, 'Amandla''s Interlude', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a8/e0/44/a8e0440b-04bf-9975-1b2a-a392da736b53/mzaf_10796994641285817296.plus.aac.p.m4a'),
        (@album, 11, 'N Side', 224, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f0/59/27/f05927b1-6e9d-3bef-4659-0d1b7c119712/mzaf_9978856913460968259.plus.aac.p.m4a'),
        (@album, 12, 'Outro Freestyle/4ever', 374, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/18/b9/33/18b93377-ca44-fbb6-8383-37ad90f9b41c/mzaf_18352736628948937286.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Cardigans - First Band On The Moon Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Your New Cuckoo', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/35/c7/42/35c74280-08b8-b78f-4da8-3b96634e9169/mzaf_8018369718284574977.plus.aac.p.m4a'),
        (@album, 2, 'Been It', 245, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/85/8c/aa/858caa63-9efa-e1c3-354e-91872440850f/mzaf_16571448897754560823.plus.aac.p.m4a'),
        (@album, 3, 'Heartbreaker', 222, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8b/75/d9/8b75d9b4-4b85-7441-ab7a-576cd03891dc/mzaf_4508197290695085888.plus.aac.p.m4a'),
        (@album, 4, 'Happy Meal II', 156, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/48/11/2e/48112e89-6edc-b532-7820-af8c30cddca4/mzaf_2856869499154176634.plus.aac.p.m4a'),
        (@album, 5, 'Never Recover', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c7/20/55/c7205531-24c9-712b-d553-02af911fee33/mzaf_1746882181101554547.plus.aac.p.m4a'),
        (@album, 6, 'Step on Me', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6c/33/80/6c3380b8-c26e-d767-c227-25b1d2e43e34/mzaf_14315476881256838749.plus.aac.p.m4a'),
        (@album, 7, 'Lovefool', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9a/d1/36/9ad136e0-e328-2593-fc6c-8dbeb818f743/mzaf_2413478528681060781.plus.aac.p.m4a'),
        (@album, 8, 'Losers', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f0/43/d6/f043d6ac-1a1c-f5f2-5dff-a31b2a49d83d/mzaf_13383936115552449194.plus.aac.p.m4a'),
        (@album, 9, 'Iron Man', 260, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f9/fc/cf/f9fccfbe-a112-1838-ebfa-da392817be7b/mzaf_9641988123220418976.plus.aac.p.m4a'),
        (@album, 10, 'Great Divide', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/29/24/16/29241631-512a-5ad4-3669-11faa072d24c/mzaf_8475282104783482176.plus.aac.p.m4a'),
        (@album, 11, 'Choke', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/73/d3/74/73d37480-c0ae-4d2d-af33-559bea7cceaa/mzaf_11815678916969585243.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Lana Del Rey - Did you know that there''s a tunnel under Ocean Blvd Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'The Grants', 295, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/11/32/8d/11328d1f-c7bd-6452-6945-f5df310d9486/mzaf_7920321170026524832.plus.aac.p.m4a'),
        (@album, 2, 'Did you know that there''s a tunnel under Ocean Blvd', 285, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0e/17/33/0e173360-0278-72da-d1d5-698facbafe74/mzaf_8885845078650038491.plus.aac.p.m4a'),
        (@album, 3, 'Sweet', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fc/d4/8b/fcd48bd7-2ec4-e2e5-d62f-9581f45202e7/mzaf_14570839847452212387.plus.aac.p.m4a'),
        (@album, 4, 'A&W', 434, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/80/8b/ff/808bff24-2cac-a6bf-9436-3949a35ca518/mzaf_6092081624973776995.plus.aac.p.m4a'),
        (@album, 5, 'Judah Smith Interlude', 277, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ed/b1/7e/edb17e8c-a97f-eb61-e43f-322bce45d0e2/mzaf_8303268278914542609.plus.aac.p.m4a'),
        (@album, 6, 'Candy Necklace (feat. Jon Batiste)', 315, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/e3/d7/cc/e3d7ccca-a4f1-9489-bf60-d24209337931/mzaf_14813441244286008932.plus.aac.p.m4a'),
        (@album, 7, 'Jon Batiste Interlude', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/58/92/1f/58921f89-7068-609c-e546-809c8c0aa0d7/mzaf_12429289732558444433.plus.aac.p.m4a'),
        (@album, 8, 'Kintsugi', 379, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b1/92/ff/b192ff64-696d-938e-f63a-71e6b23141f8/mzaf_9028039753141896318.plus.aac.p.m4a'),
        (@album, 9, 'Fingertips', 348, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e7/06/68/e70668aa-f714-2761-271c-ac14b06bf475/mzaf_12563974330027148265.plus.aac.p.m4a'),
        (@album, 10, 'Paris, Texas (feat. SYML)', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/28/fd/e7/28fde754-81df-2830-329c-43c283011e5c/mzaf_40762116374044430.plus.aac.p.m4a'),
        (@album, 11, 'Grandfather please stand on the shoulders of my father while he''s deep-sea fishing (feat. RIOPY)', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/42/0e/49/420e4929-7693-4e5c-39ae-f6aeb438d68a/mzaf_16040804547324700796.plus.aac.p.m4a'),
        (@album, 12, 'Let The Light In (feat. Father John Misty)', 278, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8f/a7/18/8fa718a4-be4d-f88b-c423-fb2ffe4f450c/mzaf_11832529804772586002.plus.aac.p.m4a'),
        (@album, 13, 'Margaret (feat. Bleachers)', 340, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/75/41/47/754147c1-5950-996c-0708-f1f3b6acf5fa/mzaf_8273778161329814649.plus.aac.p.m4a'),
        (@album, 14, 'Fishtail', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c3/62/d3/c362d38f-738e-3572-363c-f8c2574546a6/mzaf_3883547849021643117.plus.aac.p.m4a'),
        (@album, 15, 'Peppers (feat. Tommy Genesis)', 249, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ae/3c/41/ae3c4185-59ec-a810-f621-d5a50e322f88/mzaf_14487900560073231419.plus.aac.p.m4a'),
        (@album, 16, 'Taco Truck x VB', 353, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d2/95/3f/d2953fcb-0999-3260-1b1d-6234c799b964/mzaf_5547308907607025354.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Cuco - Para Mi Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Intro (feat. Foos Gone Wild)', 30, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/52/f9/08/52f908b4-7623-a018-1fe1-afa9444cb47e/mzaf_8870945359990397600.plus.aac.p.m4a'),
        (@album, 2, 'Keeping Tabs (feat. Suscat0)', 248, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/16/1b/fa/161bfa14-d819-5699-a0a2-a38e65c38693/mzaf_1229682441028375849.plus.aac.p.m4a'),
        (@album, 3, 'Bossa No Sé', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/bb/7d/52/bb7d521c-bf9c-a983-808c-7f48709e6c2a/mzaf_225646847568548510.plus.aac.p.m4a'),
        (@album, 4, 'Perihelion (Interlude)', 152, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b5/15/ff/b515ff39-771f-0666-5b68-d6beb196321c/mzaf_17406872005604065235.plus.aac.p.m4a'),
        (@album, 5, 'Feelings', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8d/2b/1c/8d2b1cba-cd90-a6a4-0234-e3efece59582/mzaf_17516931316692705607.plus.aac.p.m4a'),
        (@album, 6, 'Lovetripper', 310, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c4/9c/34/c49c3458-6ebc-19b5-5257-2a6cc2e4e287/mzaf_2852218203025674989.plus.aac.p.m4a'),
        (@album, 7, 'Ego Death In Thailand', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/35/ee/d4/35eed49c-a0bd-6f1f-1867-08185009fea2/mzaf_8269956448036667672.plus.aac.p.m4a'),
        (@album, 8, 'Hydrocodone', 152, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0b/90/fa/0b90fa5a-c659-b0b4-700e-bea32d91cc68/mzaf_1588260505532414395.plus.aac.p.m4a'),
        (@album, 9, 'Far Away From Home', 265, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/93/a2/0a/93a20a82-6545-7571-7546-420db6843ae6/mzaf_313630621905004015.plus.aac.p.m4a'),
        (@album, 10, 'Brokey The Pear (Interlude)', 84, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8d/0a/0d/8d0a0da0-bb38-a46f-2dc8-7f92d2eff710/mzaf_17520408218078710309.plus.aac.p.m4a'),
        (@album, 11, 'Best Friend', 150, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/88/aa/13/88aa13ca-cdae-dcce-44b2-3b1045ccb525/mzaf_17749193949420309687.plus.aac.p.m4a'),
        (@album, 12, 'Room Tone (Interlude)', 71, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fe/d3/ad/fed3ad98-9f77-a53b-2ce2-bffdf1dd476b/mzaf_5630711111932338732.plus.aac.p.m4a'),
        (@album, 13, 'Do Better', 211, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/71/c4/1e/71c41e39-fb64-5e5d-aa75-e0d79d6919b4/mzaf_333202802855374500.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Mac Ayres - Drive Slow Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Intro', 45, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/90/d9/0f/90d90fea-23f6-e952-9791-22b08e22dacc/mzaf_14779065617418013297.plus.aac.p.m4a'),
        (@album, 2, 'Calvin''s Joint (feat. Declan Miers)', 226, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/25/70/be/2570becb-2db5-e864-b0ae-4cb2a76f99d5/mzaf_10022533181915166737.plus.aac.p.m4a'),
        (@album, 3, 'The Devil''s in the Details', 178, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c2/60/38/c260385f-e41f-3c99-eca2-0bb5216c3d1b/mzaf_11775050079894275657.plus.aac.p.m4a'),
        (@album, 4, 'Slow Down', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/20/10/10/201010a9-96eb-a77a-f6e1-2d6d4bb84955/mzaf_8628379438803524547.plus.aac.p.m4a'),
        (@album, 5, 'Should We Take the Van?', 134, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/15/38/7a/15387a85-24e3-da24-17c3-f1c6439e2b2d/mzaf_3255368835318142699.plus.aac.p.m4a'),
        (@album, 6, 'Show Me', 200, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/13/fd/73/13fd7370-c9f8-f871-2502-c4a4b0ec4cc1/mzaf_6778334142655133444.plus.aac.p.m4a'),
        (@album, 7, 'Lonely', 260, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/74/37/7a/74377a4a-14aa-b516-e11c-9122916e9719/mzaf_7880995906823743826.plus.aac.p.m4a'),
        (@album, 8, 'Easy', 314, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/20/f7/22/20f72265-fc1d-ae87-9220-b97e4073b359/mzaf_8084208582439496803.plus.aac.p.m4a'),
        (@album, 9, 'Change Ya Mind', 274, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d6/97/14/d6971487-350e-7453-152f-1ab997c874bd/mzaf_6802704980606077161.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'BROCKHAMPTON - SATURATION III Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'BOOGIE', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/6f/7b/046f7b0f-cf91-dc52-67ef-b3a7f2fad78b/mzaf_16901030351784567497.plus.aac.p.m4a'),
        (@album, 2, 'ZIPPER', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/74/a0/f2/74a0f24c-7a44-f5c9-9d42-8bed11c37755/mzaf_18192686308631019697.plus.aac.p.m4a'),
        (@album, 3, 'JOHNNY', 252, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/67/cb/6c/67cb6c78-7d50-d742-bc46-3d1219a7adc3/mzaf_7523049747148650857.plus.aac.p.m4a'),
        (@album, 4, 'LIQUID', 82, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/14/22/7b/14227b81-a56e-44e4-29b4-89c0c9372326/mzaf_4563932739088779420.plus.aac.p.m4a'),
        (@album, 5, 'CINEMA 1', 46, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/71/3e/61/713e6191-3bc3-bb05-ee6b-70206d211578/mzaf_11268144428360866038.plus.aac.p.m4a'),
        (@album, 6, 'STUPID', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/01/db/f4/01dbf45c-60ca-fb15-6e6e-c17fbc7e7c9d/mzaf_1903724102697260662.plus.aac.p.m4a'),
        (@album, 7, 'BLEACH', 273, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c4/0c/95/c40c95d0-7a81-0b54-e475-ddd03b19ca47/mzaf_14986135266910428637.plus.aac.p.m4a'),
        (@album, 8, 'ALASKA', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5f/1f/bb/5f1fbb76-7db6-e4de-a480-55eba52f224d/mzaf_9538686612444794386.plus.aac.p.m4a'),
        (@album, 9, 'HOTTIE', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fb/5e/f4/fb5ef4dd-c781-5090-e5d2-dfc035024ea0/mzaf_914879215583455961.plus.aac.p.m4a'),
        (@album, 10, 'CINEMA 2', 39, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7a/e3/1b/7ae31b04-f666-3fd9-4eba-a8e55bad1b75/mzaf_5945463488198774020.plus.aac.p.m4a'),
        (@album, 11, 'SISTER / NATION', 365, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0e/94/28/0e9428b1-09dc-608b-0a35-d5daf252b1eb/mzaf_1955683855317546981.plus.aac.p.m4a'),
        (@album, 12, 'RENTAL', 214, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/62/e1/81/62e18119-95be-ab91-35bd-66f966ed52b6/mzaf_11347117816010661277.plus.aac.p.m4a'),
        (@album, 13, 'STAINS', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dd/61/de/dd61dee7-0c02-85fa-c07a-8402865ee9dc/mzaf_15791157540765299801.plus.aac.p.m4a'),
        (@album, 14, 'CINEMA 3', 51, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/18/bd/fc/18bdfc49-617d-9a4d-1740-ea84f4d867ef/mzaf_12911397054648283747.plus.aac.p.m4a'),
        (@album, 15, 'TEAM', 274, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2a/a1/f8/2aa1f8a5-0f60-a103-be77-805535e57c43/mzaf_9986766770826200122.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Internet - Hive Mind Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Come Together', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/83/33/e5/8333e55d-b8c9-56d3-348a-bb59d1d2a7e4/mzaf_12527064261740140678.plus.aac.p.m4a'),
        (@album, 2, 'Roll (Burbank Funk)', 191, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/93/61/5e/93615e1b-ebd0-22f7-0910-11d93789930e/mzaf_1128910843404203734.plus.aac.p.m4a'),
        (@album, 3, 'Come Over', 322, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ae/64/18/ae641896-367a-c418-e3cd-0066f894d8cc/mzaf_13105852194886359198.plus.aac.p.m4a'),
        (@album, 4, 'La Di Da', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fe/9d/94/fe9d9430-fd3d-00de-dfd8-0a5d88b50028/mzaf_2434248681226986455.plus.aac.p.m4a'),
        (@album, 5, 'Stay the Night', 262, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8f/7a/2d/8f7a2db8-1dfe-f6f4-0c0c-a7a1b7ff0670/mzaf_15618447202009288666.plus.aac.p.m4a'),
        (@album, 6, 'Bravo', 206, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/3d/3b/083d3b3c-b0c7-587d-8833-aaec118dd9cf/mzaf_13808276371127552259.plus.aac.p.m4a'),
        (@album, 7, 'Mood', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a4/81/98/a481981e-5a24-ebed-56c2-ef7793792f8e/mzaf_7571835228857149142.plus.aac.p.m4a'),
        (@album, 8, 'Next Time / Humble Pie', 341, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/46/80/ba/4680ba6b-eb9a-9f59-9b0e-18843390609c/mzaf_8858745086144253679.plus.aac.p.m4a'),
        (@album, 9, 'It Gets Better (With Time)', 327, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/88/e0/55/88e05502-0953-294d-9574-29dd3fa54bdf/mzaf_10453647335134058116.plus.aac.p.m4a'),
        (@album, 10, 'Look What U Started', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5b/70/14/5b701433-d696-47a5-1a9b-230704213d0a/mzaf_16553781559879009349.plus.aac.p.m4a'),
        (@album, 11, 'Wanna Be', 267, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4d/a2/50/4da25062-b2c3-4fd2-0f18-f67d2c86da31/mzaf_9138255664434652220.plus.aac.p.m4a'),
        (@album, 12, 'Beat Goes On', 256, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c4/06/7b/c4067b94-2702-61a5-6caa-b9d5023e2b53/mzaf_1578872968305372440.plus.aac.p.m4a'),
        (@album, 13, 'Hold On', 406, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/28/93/e4/2893e4b0-5127-a6af-eaca-ee085882b418/mzaf_12728776685620119822.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Malcolm Todd - Sweet Boy Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Earrings', 152, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d4/97/06/d4970622-b87b-9af3-b375-21af92396852/mzaf_1443470814230920096.plus.aac.p.m4a'),
        (@album, 2, 'Roommates', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/83/28/93/832893ec-2977-b98e-3f39-5ba163df3508/mzaf_2525217399935561635.plus.aac.p.m4a'),
        (@album, 3, 'On My Shoulder', 170, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f5/29/eb/f529eb56-fc10-db7e-e728-b3e871187970/mzaf_14414369083682483562.plus.aac.p.m4a'),
        (@album, 4, 'Thailand', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d4/cc/33/d4cc3345-7e0c-2d88-6496-f2b69314135a/mzaf_17754620753589184048.plus.aac.p.m4a'),
        (@album, 5, 'Ladygirl', 124, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/40/f7/aa/40f7aa69-97bc-7583-7949-d0f6fd8e758c/mzaf_8085963573961326368.plus.aac.p.m4a'),
        (@album, 6, 'Sweet Boy', 180, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d0/82/2e/d0822e13-ca65-5354-fdc3-752f9e436d24/mzaf_13310718639918742988.plus.aac.p.m4a'),
        (@album, 7, 'Rodrick Rules', 184, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b8/e9/24/b8e9240a-24a4-9d54-3dbd-163ed7a8ecd6/mzaf_15890794507670821072.plus.aac.p.m4a'),
        (@album, 8, '4Me 4Me', 210, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/71/8e/06/718e0624-12d0-da02-8c49-0a79b2105731/mzaf_9346290874676462860.plus.aac.p.m4a'),
        (@album, 9, 'Art House', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/08/e0/1a/08e01a3c-78cc-38fa-9678-3227d0c3d06b/mzaf_7697827166757506350.plus.aac.p.m4a'),
        (@album, 10, 'Sore Throat', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d5/cb/ef/d5cbeff4-cc3e-1f53-546f-35ae19a576b6/mzaf_11863149233060453201.plus.aac.p.m4a'),
        (@album, 11, 'Rockstar Boyfriend', 108, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/f4/a9/cc/f4a9cc73-6a6e-cc26-9282-dfeb5ff62caa/mzaf_8032587764368209214.plus.aac.p.m4a'),
        (@album, 12, 'New Friends', 130, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/46/03/f0/4603f03c-be8f-a9e5-fa10-b67f1a7d5c6f/mzaf_8354049498743202879.plus.aac.p.m4a'),
        (@album, 13, 'Accutane', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9d/67/6e/9d676ef8-b75a-0bf6-5479-86db615d717c/mzaf_10738826687196025381.plus.aac.p.m4a'),
        (@album, 14, 'Hot in NY', 119, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/73/4c/eb/734ceb01-00b7-4d45-c3be-b6f9c61d46ec/mzaf_16389887035477910957.plus.aac.p.m4a'),
        (@album, 15, 'Pillow', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/ba/35/a1/ba35a123-6124-2d9d-6a7f-3476854b08c1/mzaf_6808282185724063646.plus.aac.p.m4a'),
        (@album, 16, 'Mr. Incorrect', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/8f/5d/f7/8f5df74c-0146-4545-7562-385c57e2105d/mzaf_16083327782730378174.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Arctic Monkeys - Favourite Worst Nightmare Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Brianstorm', 172, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b3/34/10/b3341094-fc94-a870-3714-6d28a2954efa/mzaf_3427319198779915187.plus.aac.p.m4a'),
        (@album, 2, 'Teddy Picker', 161, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4d/c9/70/4dc970c4-5402-1a1f-7e35-c38cef4dccd9/mzaf_591255343540582664.plus.aac.p.m4a'),
        (@album, 3, 'D Is for Dangerous', 135, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/47/f1/04/47f104a6-0cbb-df2e-45b7-6c2066bce41c/mzaf_11939032538424728534.plus.aac.p.m4a'),
        (@album, 4, 'Balaclava', 167, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1f/68/25/1f6825be-59fa-68ea-d8e1-f98404616593/mzaf_4091428048107138419.plus.aac.p.m4a'),
        (@album, 5, 'Fluorescent Adolescent', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ef/e2/02/efe20241-8d1a-26ce-0029-bb0af6968996/mzaf_9413339164511211751.plus.aac.p.m4a'),
        (@album, 6, 'Only Ones Who Know', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/46/28/10/462810ed-ed14-f92b-bd44-1b6b47a0899b/mzaf_12259701527310075995.plus.aac.p.m4a'),
        (@album, 7, 'Do Me a Favour', 205, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4d/8e/d1/4d8ed1af-6fb7-9c9b-3ecb-15312cb98798/mzaf_2605663596577989669.plus.aac.p.m4a'),
        (@album, 8, 'This House Is a Circus', 190, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2b/46/90/2b4690df-ff7e-7e00-9bcb-65ae9c066da4/mzaf_12596537160000821593.plus.aac.p.m4a'),
        (@album, 9, 'If You Were There, Beware', 274, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/98/f3/d8/98f3d8d2-9d15-cccc-18d9-6990f35d8991/mzaf_13218920685783367513.plus.aac.p.m4a'),
        (@album, 10, 'The Bad Thing', 143, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/94/ed/d4/94edd465-cd98-ea1a-1810-da4203a7a155/mzaf_16653866867558278915.plus.aac.p.m4a'),
        (@album, 11, 'Old Yellow Bricks', 187, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/53/93/79/53937992-0c6d-333d-ee2d-4f3b87e4e358/mzaf_10013752894302076515.plus.aac.p.m4a'),
        (@album, 12, '505', 254, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d1/0d/ab/d10dabc8-cceb-e718-401f-01516b009460/mzaf_13845311225859403599.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'A$AP Rocky - LONG.LIVE.A$AP Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Long Live a$AP', 290, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/ef/b0/eb/efb0eb4f-16bf-3f57-da43-8f9b17f53eea/mzaf_13938428156050725380.plus.aac.p.m4a'),
        (@album, 2, 'Goldie', 192, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/2d/c4/cc/2dc4cc48-f97f-9121-a723-d01dfeaf0de2/mzaf_13132953962430725315.plus.aac.p.m4a'),
        (@album, 3, 'PMW (All I Really Need) [feat. Schoolboy Q]', 235, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/7b/1d/5b/7b1d5bfa-9b12-7a1f-6cea-1bb6bfbc7104/mzaf_2298327185005002662.plus.aac.p.m4a'),
        (@album, 4, 'Lvl', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/e1/ef/2e/e1ef2e02-5fd4-1fcc-f38b-2c318d48c63c/mzaf_14041393516190738279.plus.aac.p.m4a'),
        (@album, 5, 'Hell (feat. Santigold)', 232, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/da/d4/6e/dad46ec5-3bfc-69a5-1c87-69f48fbfb7dc/mzaf_4326346099117430948.plus.aac.p.m4a'),
        (@album, 6, 'Pain (feat. Overdoz)', 233, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/50/99/3d/50993d6e-d9e7-b5e4-4b3a-52c59bb022f5/mzaf_17021868320685356507.plus.aac.p.m4a'),
        (@album, 7, 'F**kin'' Problems (feat. Drake, 2 Chainz & Kendrick Lamar)', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/a4/f3/ae/a4f3ae59-7a9a-2dc4-663b-a5218f169c59/mzaf_7727692306135666936.plus.aac.p.m4a'),
        (@album, 8, 'Wild For the Night (feat. Skrillex & Birdy Nam Nam)', 213, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/90/8f/19/908f19af-6a26-4c6a-40b2-4c7f0601fd4f/mzaf_9282426617213472648.plus.aac.p.m4a'),
        (@album, 9, '1Train (feat. Kendrick Lamar, Joey Bada$$, Yelawolf, Danny Brown, Action Bronson & Big K.R.I.T.)', 372, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview115/v4/bc/90/e4/bc90e400-2481-d378-1686-303aa986e0c9/mzaf_8291354703194216577.plus.aac.p.m4a'),
        (@album, 10, 'Fashion Killa', 236, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/6f/ec/a5/6feca504-f658-0d6d-2348-45db375c452c/mzaf_4082364495616841136.plus.aac.p.m4a'),
        (@album, 11, 'Phoenix', 234, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/ea/56/42/ea5642b3-e8c2-c615-96ee-e63542baaf9a/mzaf_9808211599871012263.plus.aac.p.m4a'),
        (@album, 12, 'Suddenly', 271, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview125/v4/b6/34/31/b6343188-b3fb-c14b-f1f3-05e91c82a4c1/mzaf_10373986769193157218.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Alex G - Trick Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Memory', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/00/1d/c4/001dc4c7-0396-fb64-6f84-4987589e9af7/mzaf_17835624929568563168.plus.aac.p.m4a'),
        (@album, 2, 'Forever', 150, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/95/cc/0895ccf0-0314-7327-7ad4-cfa75f972501/mzaf_9256753711886671047.plus.aac.p.m4a'),
        (@album, 3, 'Animals', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/34/d5/e8/34d5e804-101b-46e7-2a3b-62fb8cd95409/mzaf_12806884850939195197.plus.aac.p.m4a'),
        (@album, 4, 'String', 295, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3b/ff/e2/3bffe242-0de0-ce1f-fe49-4099b4ad9e61/mzaf_7959515069314097408.plus.aac.p.m4a'),
        (@album, 5, 'Advice', 158, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/26/9c/ff/269cff65-e816-a31d-fe67-3b132d4992a5/mzaf_17771917121970926773.plus.aac.p.m4a'),
        (@album, 6, 'People', 94, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ea/05/3f/ea053f35-612c-ea01-e83d-5846c2cc77d4/mzaf_13544511999441897794.plus.aac.p.m4a'),
        (@album, 7, 'Whale', 81, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7e/92/a8/7e92a83d-033f-91dd-9413-0f39397393ad/mzaf_12019455944438245663.plus.aac.p.m4a'),
        (@album, 8, 'Trick', 72, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c6/da/62/c6da62aa-508e-27f1-3638-ef013c02eead/mzaf_11518416193183247277.plus.aac.p.m4a'),
        (@album, 9, 'Kute', 74, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b9/83/43/b9834356-1ff8-ad5e-a7f4-206e25466900/mzaf_7055425236577709529.plus.aac.p.m4a'),
        (@album, 10, 'So', 155, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/78/0a/57/780a57b0-77df-9846-a5c8-1ec6edc9c24f/mzaf_10877118567437496341.plus.aac.p.m4a'),
        (@album, 11, 'Mary', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5a/b4/30/5ab4301b-63b7-7671-f7e2-a83f9b002526/mzaf_18056599545544157850.plus.aac.p.m4a'),
        (@album, 12, 'Change', 124, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f2/1d/dc/f21ddc95-2cc7-055f-72b5-6d00df1f00db/mzaf_10145188030121850036.plus.aac.p.m4a'),
        (@album, 13, 'Clouds', 146, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/08/10/90/081090ce-1030-773a-c6ee-243a6a666458/mzaf_18197635906703486478.plus.aac.p.m4a'),
        (@album, 14, 'Adam', 108, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6e/67/c9/6e67c97d-1745-c59b-53f4-c3c84dee5d70/mzaf_2099908498330078392.plus.aac.p.m4a'),
        (@album, 15, 'Sarah', 176, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/91/75/ef/9175efb0-3318-e33b-34dc-8e1e583a36c4/mzaf_16458746550407156643.plus.aac.p.m4a'),
        (@album, 16, '16 Mirrors', 87, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/30/17/fd/3017fdfc-093b-5eb2-5c79-cd8749695e72/mzaf_5149710750528684134.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Mariah the Scientist - RY RY WORLD Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Impalas & Air Force 1s', 99, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/6d/ae/75/6dae7554-d1ba-28d8-1f7b-51404a6794ad/mzaf_4228758069914822034.plus.aac.p.m4a'),
        (@album, 2, 'Aura', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5c/91/fe/5c91fea7-dc3b-4566-f180-ccf31e00ca9c/mzaf_1220959358879342074.plus.aac.p.m4a'),
        (@album, 3, 'Walked In (feat. Young Thug)', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/cb/95/a4/cb95a40b-e321-8643-7b4b-d9351377eabb/mzaf_5186644437692782900.plus.aac.p.m4a'),
        (@album, 4, 'RIP', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/4f/cd/11/4fcd11f5-12a8-8ce0-3131-1f102f7f0dac/mzaf_2961436183821473612.plus.aac.p.m4a'),
        (@album, 5, '2 You', 184, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/de/aa/e2/deaae20f-3a79-5780-0ebe-922c15634408/mzaf_8507846120056271265.plus.aac.p.m4a'),
        (@album, 6, 'Brain', 133, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b7/ae/b7/b7aeb768-773f-82ff-7835-a287113f41a2/mzaf_14590835033084739916.plus.aac.p.m4a'),
        (@album, 7, 'Maybe', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a7/5b/64/a75b64c1-e66d-083e-e82d-c7fad3687c4f/mzaf_5179163690398312125.plus.aac.p.m4a'),
        (@album, 8, 'Always n Forever (feat. Lil Baby)', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/25/3e/34/253e3430-b247-81f6-76ce-12d94c58b107/mzaf_9231526546331682123.plus.aac.p.m4a'),
        (@album, 9, 'All For Me', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/29/d6/99/29d699db-2e89-aac8-cf2a-aa7214960662/mzaf_4469151029917611777.plus.aac.p.m4a'),
        (@album, 10, 'Revenge', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/43/be/90/43be90f2-870c-f3a0-945b-df6169b13da3/mzaf_13998896888853915269.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'KAYTRANADA - TIMELESS Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Pressure', 118, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/48/d1/01/48d101f4-cb46-9e81-fab2-4e9d4f723956/mzaf_3863373923937583967.plus.aac.p.m4a'),
        (@album, 2, 'Spit It Out (feat. Rochelle Jordan)', 219, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/dc/33/84/dc338424-551f-6435-c803-3eed53f7fda6/mzaf_11572649251173186919.plus.aac.p.m4a'),
        (@album, 3, 'Call U Up (feat. Lou Phelps)', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/bc/c1/d6/bcc1d63a-6342-55bd-0bf5-eadf5afcd880/mzaf_12333390440257890523.plus.aac.p.m4a'),
        (@album, 4, 'Weird (feat. Durand Bernarr)', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c7/c0/b3/c7c0b3f3-c257-f462-97e7-db01f41409f9/mzaf_11993187794347064364.plus.aac.p.m4a'),
        (@album, 5, 'Dance Dance Dance Dance', 103, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/fa/26/c8/fa26c89b-419a-31e1-3756-d9c540404dcf/mzaf_13287631480841937707.plus.aac.p.m4a'),
        (@album, 6, 'Feel A Way (feat. Don Toliver)', 197, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/46/d7/97/46d797b6-09b3-6309-44af-b3939ee8a250/mzaf_15761314509975618778.plus.aac.p.m4a'),
        (@album, 7, 'Still (feat. Charlotte Day Wilson)', 135, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/18/d8/b8/18d8b83d-1f7f-2c00-9ffa-1d867090b919/mzaf_15181871081174375411.plus.aac.p.m4a'),
        (@album, 8, 'Video (feat. Ravyn Lenae)', 192, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/11/65/bd/1165bdb1-4917-df8c-c489-672456f531e2/mzaf_6024247421656284838.plus.aac.p.m4a'),
        (@album, 9, 'Seemingly', 198, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/c0/e2/a3/c0e2a35d-f02a-9629-5f4a-cf3b286332e4/mzaf_8556956249868053688.plus.aac.p.m4a'),
        (@album, 10, 'Drip Sweat (feat. Channel Tres)', 148, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/32/90/8f/32908ff3-add1-bf38-dbc6-6c40e7ab8530/mzaf_12513045559073525883.plus.aac.p.m4a'),
        (@album, 11, 'Hold On (feat. Dawn Richard)', 196, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c9/af/7c/c9af7c10-6367-799f-7d34-cdc3e5b6be21/mzaf_7792452362372143913.plus.aac.p.m4a'),
        (@album, 12, 'Please Babe', 167, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ba/84/48/ba8448f9-3678-1224-11dd-12653a10cc5a/mzaf_17766268572198924797.plus.aac.p.m4a'),
        (@album, 13, 'Stepped On', 181, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/dc/67/36/dc673672-6d7d-3c05-115b-79e86a6a8449/mzaf_7426681411784703978.plus.aac.p.m4a'),
        (@album, 14, 'More Than A Little Bit (feat. Tinashe)', 175, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/d1/1a/1d/d11a1d36-5eff-1d9c-3dad-85f30a18ee75/mzaf_7822394366438158906.plus.aac.p.m4a'),
        (@album, 15, 'Do 2 Me (feat. Anderson .Paak & SiR)', 231, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/39/c1/81/39c18116-fe66-6946-e638-1ac33225b5d5/mzaf_12245902881978998677.plus.aac.p.m4a'),
        (@album, 16, 'Witchy (feat. Childish Gambino)', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/a3/47/16/a347161c-5607-3a56-1079-eb88457f36cf/mzaf_2693964874306826118.plus.aac.p.m4a'),
        (@album, 17, 'Lover/Friend', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a6/85/b4/a685b497-18b4-ad86-fd7c-150814b9306f/mzaf_116359388095541719.plus.aac.p.m4a'),
        (@album, 18, 'Wasted Words (feat. Thundercat)', 87, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c5/99/39/c59939c7-583e-e62a-1ad7-57fa5359cded/mzaf_3561991151447758862.plus.aac.p.m4a'),
        (@album, 19, 'Snap My Finger (feat. PinkPantheress)', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/06/44/33/064433ec-5f3c-9971-efae-5839b25de8d6/mzaf_13792465913437655125.plus.aac.p.m4a'),
        (@album, 20, 'Stuntin', 182, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e0/66/26/e0662659-db7d-dc81-121c-744bcb325d1a/mzaf_5842240443905514913.plus.aac.p.m4a'),
        (@album, 21, 'Out Of Luck (feat. Mariah the Scientist)', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1c/73/52/1c735265-dae0-9380-6c91-8b6ef51908f5/mzaf_9330208494328288526.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Odd Future - 12 Odd Future Songs Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Bastard', 369, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/04/13/56/0413560d-48dd-0663-43a0-dcffa56b72d1/mzaf_14177177539735354111.plus.aac.p.m4a'),
        (@album, 2, '67', 218, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/75/b4/3b/75b43b5a-cab8-4ab5-a145-6b1b625f88d6/mzaf_945906051209692461.plus.aac.p.m4a'),
        (@album, 3, 'Forest Green', 184, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/db/ba/1c/dbba1ccc-a891-4d7f-8fcd-6d9705203ee6/mzaf_11688095188737683489.plus.aac.p.m4a'),
        (@album, 4, 'Welcome Home Son (feat. Tyler, The Creator & Casey Veggies)', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/2c/27/c7/2c27c726-8021-8ef5-58c3-6b0e05029092/mzaf_1483102058237721327.plus.aac.p.m4a'),
        (@album, 5, 'French (feat. Hodgy Beats)', 243, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/34/f8/fe/34f8fe9a-ea9b-f117-4917-70b9a1242b31/mzaf_16206531035523427282.plus.aac.p.m4a'),
        (@album, 6, 'Rolling Papers (feat. Tyler, The Creator)', 173, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/51/54/b3/5154b3db-ba8c-75b0-dc78-367d8ea4f2b6/mzaf_14851745468890861729.plus.aac.p.m4a'),
        (@album, 7, 'King', 186, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6b/7e/03/6b7e039c-3236-795e-7622-edcc17bd81ee/mzaf_14755947985821778643.plus.aac.p.m4a'),
        (@album, 8, 'Bankrolls', 230, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1d/68/01/1d680189-4058-85cb-c72a-cf3404c8d4c7/mzaf_4389901789555705703.plus.aac.p.m4a'),
        (@album, 9, 'But She''s Not My Lover', 201, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/da/30/50/da3050e7-8cbd-9a22-81c4-4c14eb670102/mzaf_7214906435644699945.plus.aac.p.m4a'),
        (@album, 10, 'Vcr', 208, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/49/3e/a9/493ea9cb-0950-d61b-4391-20e4d8e923ed/mzaf_10576110397835124148.plus.aac.p.m4a'),
        (@album, 11, 'Steamroller (feat. Hodgy Beats & Frank Ocean)', 283, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/fd/f8/a5/fdf8a5b3-812d-5fe9-06cb-bba662f22d0c/mzaf_9445254561660922302.plus.aac.p.m4a'),
        (@album, 12, 'Rok Rok', 220, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/22/68/93/226893d1-6d4e-a8ce-6498-b13f40d94d67/mzaf_6003027234134221604.plus.aac.p.m4a'),
        (@album, 13, 'They Say (feat. Tay Walker)', 194, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/03/79/37/0379373b-3faf-f57d-624d-c81991273c63/mzaf_11371585992388050528.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Thundercat - Drunk Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Rabbot Ho', 39, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/76/f3/d0/76f3d094-af85-0668-7c02-e2516f537546/mzaf_12032413890533970747.plus.aac.p.m4a'),
        (@album, 2, 'Captain Stupido', 102, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/69/1c/c7/691cc7b7-9cb9-333f-78b8-ae8f0f166d72/mzaf_2090160513740031768.plus.aac.p.m4a'),
        (@album, 3, 'Uh Uh', 136, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/3e/fb/37/3efb3774-1ed5-088e-efb2-15f9a1ac5dde/mzaf_14745749071800724682.plus.aac.p.m4a'),
        (@album, 4, 'Bus In These Streets', 144, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/73/3a/38/733a38cb-582f-d198-ea50-7ad6fa0da7dc/mzaf_6149517531963783554.plus.aac.p.m4a'),
        (@album, 5, 'A Fan''s Mail (Tron Song Suite II)', 159, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/5b/d9/e9/5bd9e9f7-ab64-5fdb-9cd5-f2cd40d86fa9/mzaf_4530337313714162886.plus.aac.p.m4a'),
        (@album, 6, 'Lava Lamp', 179, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1e/c4/64/1ec464aa-903c-c569-14a2-396b83044c92/mzaf_16631107084671062240.plus.aac.p.m4a'),
        (@album, 7, 'Jethro', 95, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/82/1e/d0/821ed0c0-99bc-f409-a40e-583be5923e53/mzaf_940551842319984429.plus.aac.p.m4a'),
        (@album, 8, 'Day & Night', 37, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3a/25/a0/3a25a046-1d35-8800-32f7-216b48fffb59/mzaf_7245546693307709363.plus.aac.p.m4a'),
        (@album, 9, 'Show You the Way (feat. Michael McDonald & Kenny Loggins)', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0f/85/26/0f852606-2ff7-2b0f-4ac7-5725a4a2c7a1/mzaf_13672091019715314313.plus.aac.p.m4a'),
        (@album, 10, 'Walk On By (feat. Kendrick Lamar)', 199, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3e/ff/c3/3effc308-39fe-a4cb-b4a0-bb4532a66310/mzaf_8036299859227304257.plus.aac.p.m4a'),
        (@album, 11, 'Blackkk', 120, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/06/90/b5/0690b504-8cc9-5105-7216-b60d91da361f/mzaf_6403374539766522955.plus.aac.p.m4a'),
        (@album, 12, 'Tokyo', 145, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c6/56/df/c656df1a-3c64-057c-66d1-4254d1c871ff/mzaf_4365319279397871910.plus.aac.p.m4a'),
        (@album, 13, 'Jameel''s Space Ride', 69, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/61/d7/95/61d79599-266f-f8a7-468b-206fa03bbbb0/mzaf_8041098718451344801.plus.aac.p.m4a'),
        (@album, 14, 'Friend Zone', 193, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0e/7b/49/0e7b4917-19ef-d54d-9007-8a62949377df/mzaf_2761652378067001407.plus.aac.p.m4a'),
        (@album, 15, 'Them Changes', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/1d/31/62/1d3162b7-750a-117c-aff8-f81a6b644f7c/mzaf_17255235749372432606.plus.aac.p.m4a'),
        (@album, 16, 'Where I''m Going', 130, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/0b/d9/17/0bd9175e-48be-8b84-e76c-4d5f77b230cf/mzaf_7172403897737884619.plus.aac.p.m4a'),
        (@album, 17, 'Drink Dat (feat. Wiz Khalifa)', 215, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/44/a8/90/44a890eb-07c8-7811-2dae-03e34e7b2b42/mzaf_16381949784440231924.plus.aac.p.m4a'),
        (@album, 18, 'Inferno', 241, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ce/33/fa/ce33fa39-6664-4be4-50f8-b5afdaa3a62d/mzaf_17928751343589761185.plus.aac.p.m4a'),
        (@album, 19, 'I Am Crazy', 26, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7c/33/8f/7c338f1c-43fd-50fb-3945-a2e60cdcfd1b/mzaf_9272317241234587726.plus.aac.p.m4a'),
        (@album, 20, '3AM', 75, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/44/45/2e/44452e05-b0c8-6cf0-9ea9-f77f9149b0e4/mzaf_17569447990065719759.plus.aac.p.m4a'),
        (@album, 21, 'Drunk', 102, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e0/6d/12/e06d1290-3907-0f8c-3d93-94b7cb682d5f/mzaf_17939541599954483786.plus.aac.p.m4a'),
        (@album, 22, 'The Turn Down (feat. Pharrell)', 149, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/b9/59/6f/b9596f25-6416-32d4-9532-6acdd199d608/mzaf_17381227299027045429.plus.aac.p.m4a'),
        (@album, 23, 'DUI', 138, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/7d/2b/b0/7d2bb062-2bfc-5769-357a-abec13aac19b/mzaf_1923389073470860558.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The 1975 - The 1975 Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'The 1975', 80, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/4f/4c/2e/4f4c2ef9-a444-899e-62db-ba2bcb66ad93/mzaf_9774404782945105413.plus.aac.p.m4a'),
        (@album, 2, 'The City', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/e3/53/b6/e353b6dc-f402-4e75-17da-78478de742cf/mzaf_14931383334215388828.plus.aac.p.m4a'),
        (@album, 3, 'M.O.N.E.Y.', 217, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/90/44/87/904487fc-4d40-ce9d-82d9-b24c4a474df7/mzaf_15668363321514043082.plus.aac.p.m4a'),
        (@album, 4, 'Chocolate', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/34/e3/c8/34e3c82d-0ee1-f99b-46a0-4f301e9bf402/mzaf_2280803233537693313.plus.aac.p.m4a'),
        (@album, 5, 'Sex', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/27/07/f8/2707f87d-e0dc-8beb-bdc6-56f0a1fb38d2/mzaf_13279616092480759022.plus.aac.p.m4a'),
        (@album, 6, 'Talk!', 168, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0e/87/5d/0e875d38-9c58-6322-7caf-64186fb65a4e/mzaf_17509647362157329164.plus.aac.p.m4a'),
        (@album, 7, 'An Encounter', 75, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/90/c7/05/90c705ae-1818-f207-892c-d6675c4214e4/mzaf_6136129118511305556.plus.aac.p.m4a'),
        (@album, 8, 'Heart Out', 202, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/72/89/8c/72898c1e-0950-9d7d-aead-8cd3b9a09fba/mzaf_6383630357272441604.plus.aac.p.m4a'),
        (@album, 9, 'Settle Down', 240, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/2b/e7/6a/2be76a8e-8c93-8833-13a2-8d96f667122c/mzaf_16610699263634530253.plus.aac.p.m4a'),
        (@album, 10, 'Robbers', 255, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/65/39/73/653973c2-449b-a3c8-dbd0-af97100545a7/mzaf_15794401609046687284.plus.aac.p.m4a'),
        (@album, 11, 'Girls', 255, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/84/12/97/841297e5-f698-60d9-2755-338191545216/mzaf_5194839415116295431.plus.aac.p.m4a'),
        (@album, 12, '12', 80, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ca/9d/a9/ca9da97b-6fae-2cd6-a298-da4f3bfb6d10/mzaf_8462999945733439288.plus.aac.p.m4a'),
        (@album, 13, 'She Way Out', 239, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f0/e0/85/f0e085fd-2093-543b-0d64-a1f0b030427e/mzaf_6616868107621480482.plus.aac.p.m4a'),
        (@album, 14, 'Menswear', 207, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ef/2d/5f/ef2d5f5a-8002-c429-3cbd-29c86a9d5250/mzaf_10966251351988642445.plus.aac.p.m4a'),
        (@album, 15, 'Pressure', 221, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/10/86/76/10867667-3a2e-bd95-0a34-c3c66953b5e4/mzaf_8393779350145916384.plus.aac.p.m4a'),
        (@album, 16, 'Is There Somebody Who Can Watch You', 174, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/70/8b/d7/708bd7ad-4583-21ce-a5ab-dab7c854a1c3/mzaf_9597923684481345863.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'Eyedress - Let''s Skip to the Wedding Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'Let''s Skip to the Wedding', 98, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/98/da/b1/98dab1ff-da40-83aa-f2b6-1b4afd9e20e5/mzaf_12727366864942620386.plus.aac.p.m4a'),
        (@album, 2, 'Skateboarding Day', 145, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/63/7d/60/637d6004-7d5b-379a-3ccc-2ac51c29e9d7/mzaf_886853981608775456.plus.aac.p.m4a'),
        (@album, 3, 'Never Want to Be Apart', 118, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/27/b2/43/27b2432a-e490-831a-5a70-036b0a4ad67a/mzaf_7728950896862340946.plus.aac.p.m4a'),
        (@album, 4, 'Can I See You Tonight?', 158, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ad/22/7a/ad227a6a-d6af-4faf-0309-3b2f4adf231b/mzaf_17453461735767292066.plus.aac.p.m4a'),
        (@album, 5, 'Romantic Lover', 87, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f7/24/b1/f724b176-5aca-e5ab-dfe4-bed2e9ac58e6/mzaf_11964006352684122986.plus.aac.p.m4a'),
        (@album, 6, 'X-Girl', 134, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/9c/a9/95/9ca99549-8a5f-70e5-b5ae-e2b45aa222d7/mzaf_14463390573560490431.plus.aac.p.m4a'),
        (@album, 7, 'I Don''t Wanna Be Your Friend', 101, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6c/aa/7e/6caa7e5f-7737-ef39-4af7-0549913aed65/mzaf_11234365919971252248.plus.aac.p.m4a'),
        (@album, 8, 'Jealous', 122, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/f7/b4/7f/f7b47f7c-71dd-989f-33e6-8799058cc384/mzaf_10740643035560293446.plus.aac.p.m4a'),
        (@album, 9, 'Last Time I''m Falling in Love', 146, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b9/1a/bd/b91abd97-3d35-3a57-43b1-dd0d5c2bd1a2/mzaf_16898042927459168785.plus.aac.p.m4a'),
        (@album, 10, 'Pop the Question', 120, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/5f/69/3e/5f693e8a-99f3-ba01-ff46-3eb4ef1c5ca5/mzaf_3640474506691349022.plus.aac.p.m4a'),
        (@album, 11, 'Happy Hour', 188, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/cd/33/a3/cd33a3b1-4af9-516d-4674-ad806de9de72/mzaf_15021310698838184937.plus.aac.p.m4a'),
        (@album, 12, 'Trauma', 140, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/03/ec/c4/03ecc423-fa50-522b-252e-e82875c33f86/mzaf_15528463894903178130.plus.aac.p.m4a'),
        (@album, 13, 'My Girl the Finest', 192, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/d6/fe/ce/d6fece72-c483-c319-cabb-f35597ea9c1d/mzaf_7106594372902291361.plus.aac.p.m4a'),
        (@album, 14, 'Never Been to Prom', 136, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/36/ef/84/36ef849a-7700-58ae-3875-a1f169044008/mzaf_585437250930057054.plus.aac.p.m4a'),
        (@album, 15, 'Mystical Creature''s Best Friend', 110, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/1b/44/7e/1b447e44-b1f4-f98e-fe01-773afc528895/mzaf_15433861150263813423.plus.aac.p.m4a'),
        (@album, 16, 'Pick up Your Phone', 99, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/60/22/71/60227109-d12e-41e5-241b-695a5e84ad8a/mzaf_6303127351839779270.plus.aac.p.m4a'),
        (@album, 17, 'Self Improvement', 92, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6f/b3/28/6fb328cc-8f62-68ba-ecda-8e8c24d88790/mzaf_1900398251096420519.plus.aac.p.m4a'),
        (@album, 18, 'Kiss Me Like It''s the First Time', 176, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/20/e8/af/20e8afaa-2a80-7091-6360-fcf795f33e3c/mzaf_4450144214248564570.plus.aac.p.m4a'),
        (@album, 19, 'Anything for You', 89, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/0e/33/5c/0e335c38-4312-0a4f-e807-d2d5e0da8864/mzaf_14945559352613767429.plus.aac.p.m4a');

SET @album = (SELECT product_id FROM products WHERE name = 'The Marías - Superclean Vol. I & II Vinyl');
INSERT INTO album_tracks (product_id, track_number, title, duration_seconds, preview_url)
VALUES  (@album, 1, 'I Don''t Know You', 209, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/ef/36/97/ef369746-600f-2763-0954-cf19ffa32dc2/mzaf_6224357426724104973.plus.aac.p.m4a'),
        (@album, 2, 'Basta Ya', 177, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/3f/16/06/3f1606b8-fcf1-f6ed-da76-8c9bc54cef7c/mzaf_16808250877055741431.plus.aac.p.m4a'),
        (@album, 3, 'I Like It', 204, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/c4/6b/d3/c46bd32d-c92b-98ea-68e6-51cc9ac325fb/mzaf_15247710026788972784.plus.aac.p.m4a'),
        (@album, 4, 'Only in My Dreams', 171, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/9d/38/b8/9d38b829-6387-286e-eb2d-48ee02220003/mzaf_5917871822248183402.plus.aac.p.m4a'),
        (@album, 5, 'Superclean', 156, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/36/3d/e8/363de846-72c7-7ccd-d66c-e182f8fb3aa2/mzaf_186805044828407050.plus.aac.p.m4a'),
        (@album, 6, 'Déjate Llevar', 164, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/a4/38/67/a4386788-4b0a-d0ff-8607-cc1350d733eb/mzaf_4560151182423015533.plus.aac.p.m4a'),
        (@album, 7, 'Ruthless', 247, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/75/85/e0/7585e0f8-43ed-e2c8-aa6c-8731c8bba41f/mzaf_8797158922964338575.plus.aac.p.m4a'),
        (@album, 8, 'Cariño', 259, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/b9/53/d5/b953d5ab-f3ae-dc71-8d71-6427ba2da296/mzaf_11962207921471707962.plus.aac.p.m4a'),
        (@album, 9, 'Abq', 311, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/6f/3a/f0/6f3af0e3-f924-1270-905d-59eb60b9ba5e/mzaf_11657226054838740272.plus.aac.p.m4a'),
        (@album, 10, 'Loverboy', 73, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview211/v4/8a/7e/39/8a7e3904-d8a3-0922-56cd-51b6d0d5b478/mzaf_3460131913414657526.plus.aac.p.m4a'),
        (@album, 11, 'Over the Moon', 183, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/20/ea/b3/20eab35b-0fd7-8ad2-6661-d08f47a1d38a/mzaf_14986846331228012584.plus.aac.p.m4a'),
        (@album, 12, 'Clueless', 227, 'https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/58/83/4b/58834b67-b170-6dd2-ea05-6c458f975590/mzaf_2444714123614958144.plus.aac.p.m4a');
