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