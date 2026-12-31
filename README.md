# 🪐 Saturn Sound API

The Spring Boot API behind Saturn Sound, an online record store. It handles the products, accounts, shopping bags and orders.

I built this for my Year Up United capstone. The website is in its own repo: **[saturn-sound-client](https://github.com/sdurani/saturn-sound-client)**

![The Saturn Sound home page](docs/screenshots/home.jpg)

## Tech stack

- Java 17 and Spring Boot 4
- Spring Security with JWT sign-in
- Spring Data JPA and MySQL
- JUnit, Mockito and H2 for unit tests
- Insomnia for API tests

## Features

- Search products by category, price, and genre or color
- Tracklists with song previews
- Accounts, where shoppers can only see their own bag, profile and orders
- A bag that is still there the next time you sign in
- Checkout with shipping priced by state and a student discount code
- Order history that keeps the price from checkout, even if the product price changes later
- Admins can add, edit and delete products and categories

## Quick start

You need Java 17 and MySQL.

**1. Clone the repo**

```bash
git clone https://github.com/sdurani/saturn-sound-api.git
cd saturn-sound-api
```

**2. Create the database**

Run `database/create_database_recordshop.sql` in MySQL Workbench, or from the terminal:

```bash
mysql -u root -p < database/create_database_recordshop.sql
```

This rebuilds the `recordshop` database from scratch, so anything already in it is erased.

**3. Start the API**

In IntelliJ, add your MySQL password to the run configuration as `DB_PASSWORD`, then run `SaturnSoundApplication`. Or from the terminal:

```bash
DB_PASSWORD=your_password ./mvnw spring-boot:run
```

You can also set `DB_USERNAME` (default `root`) and `DB_NAME` (default `recordshop`).

The API runs at `http://localhost:8080`, with interactive docs at `http://localhost:8080/swagger-ui.html`.

**4. Start the website**

Follow the steps in [saturn-sound-client](https://github.com/sdurani/saturn-sound-client#quick-start).

**Demo accounts**

| Username | Password | Role |
| --- | --- | --- |
| `user` | `password` | Shopper |
| `admin` | `password` | Admin |

## Endpoints

| Method | Path | What it does | Who can use it |
| --- | --- | --- | --- |
| POST | `/register` | Create an account | Everyone |
| POST | `/login` | Sign in and get a token | Everyone |
| GET | `/products` | List products, filtered by `cat`, `minPrice`, `maxPrice` or `subCategory` | Everyone |
| GET | `/products/{id}` | Get one product | Everyone |
| GET | `/products/{id}/tracks` | Get an album's tracklist | Everyone |
| POST | `/products` | Add a product | Admins |
| PUT, DELETE | `/products/{id}` | Edit or delete a product | Admins |
| GET | `/categories` | List categories | Everyone |
| GET | `/categories/{id}` | Get one category | Everyone |
| GET | `/categories/{id}/products` | List the products in a category | Everyone |
| POST | `/categories` | Add a category | Admins |
| PUT, DELETE | `/categories/{id}` | Edit or delete a category | Admins |
| GET, DELETE | `/cart` | View or empty your bag | Signed in |
| POST, PUT, DELETE | `/cart/products/{id}` | Add, change or remove a product in your bag | Signed in |
| GET, PUT | `/profile` | View or update your profile | Signed in |
| GET | `/orders/quote` | See the discount, shipping and total before checkout | Signed in |
| POST | `/orders` | Check out | Signed in |
| GET | `/orders` | List your orders | Signed in |
| GET | `/orders/{id}` | Get one of your orders | Signed in |

`/orders/quote` and checkout both take an optional discount code, like `/orders?code=YOURCODE`.

## Class diagram

![Class diagram of the Saturn Sound API](docs/uml-diagram.png)

## Interesting piece of code

This is how checkout finds the shipping price, from [ShippingService.java](src/main/java/org/yearup/service/ShippingService.java):

```java
// Each state is listed by code and by name, so "tx" and "Texas" both work
private final Map<String, ShippingRate> ratesByState = new HashMap<>();

// Empty when there is no state to ship to
public Optional<ShippingRate> findRate(String state)
{
    if (state == null || state.isBlank()) {
        return Optional.empty();
    }

    return Optional.of(ratesByState.getOrDefault(toKey(state), OTHER));
}

private void addStates(ShippingRate rate, String... states)
{
    for (String state : states) {
        ratesByState.put(toKey(state), rate);
    }
}

private String toKey(String state)
{
    return state.trim().replace(".", "").toUpperCase(Locale.ROOT);
}
```

I like this one because a map replaced what could have been a really long `if` statement. The generics in `Map<String, ShippingRate>` mean a lookup always gives back a `ShippingRate`, and `Optional` makes the code that calls it deal with a missing state. `String...` lets me add a whole region of states in one call.

## Tests

**Unit tests** cover the controllers, services and repositories. They use an in-memory database, so MySQL doesn't need to be running.

```bash
./mvnw test
```

**Insomnia tests** check the running API with 91 requests and 190 checks. To run them, import [the collection](insomnia/saturn-sound-insomnia-collection.yaml) into Insomnia, start the API, and choose **Run API Collection**. They work best on a freshly created database.

![All 190 Insomnia checks passing](docs/screenshots/insomnia-tests.jpg)

One of the requests, with its checks and response:

![An Insomnia request that checks one order](docs/screenshots/insomnia-request.jpg)

## Future features

In the order I would build them:

1. **Stock checks.** Stop checkout when a record is sold out, and lower the stock after each order. Products already have a `stock` column, so this only changes checkout.
2. **Wishlist.** Let shoppers save records for later. This needs a `wishlist_items` table and `/wishlist` endpoints.
3. **Reviews.** Let shoppers rate records they have bought. This needs a `reviews` table and a `/products/{id}/reviews` endpoint.

## File structure

```text
saturn-sound-api/
├── .github/                                           # starter issues and workflow
│   ├── capstone-issues/
│   │   ├── 01-bug-search.md
│   │   └── 02-bug-update.md
│   └── workflows/
│       └── bootstrap-capstone-project.yml
├── .mvn/wrapper/                                      # Maven wrapper
│   ├── maven-wrapper.jar
│   └── maven-wrapper.properties
├── database/                                          # creates the database and all the data
│   └── create_database_recordshop.sql
├── docs/                                              # README pictures
│   ├── screenshots/
│   │   ├── home.jpg
│   │   ├── insomnia-request.jpg
│   │   └── insomnia-tests.jpg
│   └── uml-diagram.png
├── insomnia/                                          # API tests
│   └── saturn-sound-insomnia-collection.yaml
├── src/
│   ├── main/
│   │   ├── java/org/yearup/
│   │   │   ├── controllers/                           # API endpoints
│   │   │   │   ├── AuthenticationController.java
│   │   │   │   ├── CategoriesController.java
│   │   │   │   ├── OrdersController.java
│   │   │   │   ├── ProductsController.java
│   │   │   │   ├── ProfileController.java
│   │   │   │   └── ShoppingCartController.java
│   │   │   ├── models/                                # data classes
│   │   │   │   ├── authentication/                    # sign-in and register requests
│   │   │   │   │   ├── Authority.java
│   │   │   │   │   ├── LoginDto.java
│   │   │   │   │   ├── LoginResponseDto.java
│   │   │   │   │   └── RegisterUserDto.java
│   │   │   │   ├── AlbumTrack.java
│   │   │   │   ├── CartItem.java
│   │   │   │   ├── Category.java
│   │   │   │   ├── Discount.java
│   │   │   │   ├── Order.java
│   │   │   │   ├── OrderDetails.java
│   │   │   │   ├── OrderDetailsItem.java
│   │   │   │   ├── OrderLineItem.java
│   │   │   │   ├── OrderQuote.java
│   │   │   │   ├── Product.java
│   │   │   │   ├── Profile.java
│   │   │   │   ├── ShippingRate.java
│   │   │   │   ├── ShoppingCart.java
│   │   │   │   ├── ShoppingCartItem.java
│   │   │   │   └── User.java
│   │   │   ├── repository/                            # database access
│   │   │   │   ├── AlbumTrackRepository.java
│   │   │   │   ├── CategoryRepository.java
│   │   │   │   ├── OrderLineItemRepository.java
│   │   │   │   ├── OrderRepository.java
│   │   │   │   ├── ProductRepository.java
│   │   │   │   ├── ProfileRepository.java
│   │   │   │   ├── ShoppingCartRepository.java
│   │   │   │   └── UserRepository.java
│   │   │   ├── security/                              # who can use what
│   │   │   │   ├── jwt/                               # sign-in tokens
│   │   │   │   │   ├── JWTFilter.java
│   │   │   │   │   └── TokenProvider.java
│   │   │   │   ├── JwtAccessDeniedHandler.java
│   │   │   │   ├── JwtAuthenticationEntryPoint.java
│   │   │   │   ├── SecurityUtils.java
│   │   │   │   ├── UserModelDetailsService.java
│   │   │   │   ├── UserNotActivatedException.java
│   │   │   │   └── WebSecurityConfig.java
│   │   │   ├── service/                               # business rules
│   │   │   │   ├── AlbumTrackService.java
│   │   │   │   ├── CategoryService.java
│   │   │   │   ├── DiscountService.java
│   │   │   │   ├── OrderService.java
│   │   │   │   ├── ProductService.java
│   │   │   │   ├── ProfileService.java
│   │   │   │   ├── ShippingService.java
│   │   │   │   ├── ShoppingCartService.java
│   │   │   │   └── UserService.java
│   │   │   ├── utils/                                 # price math
│   │   │   │   └── PriceCalculator.java
│   │   │   └── SaturnSoundApplication.java            # starts the API
│   │   └── resources/                                 # settings and startup banner
│   │       ├── static/
│   │       │   └── openapi.yaml                       # the copy Swagger shows
│   │       ├── application.properties
│   │       ├── banner-recordshop.txt
│   │       └── banner.txt
│   └── test/                                          # unit tests
│       ├── java/org/yearup/
│       │   ├── controllers/
│       │   │   ├── AuthenticationControllerTest.java
│       │   │   ├── CategoriesControllerTest.java
│       │   │   └── ProductsControllerTest.java
│       │   ├── repository/
│       │   │   ├── AlbumTrackRepositoryTest.java
│       │   │   ├── OrderLineItemRepositoryTest.java
│       │   │   ├── OrderRepositoryTest.java
│       │   │   └── ProductRepositoryTest.java
│       │   └── service/
│       │       ├── DiscountServiceTest.java
│       │       ├── OrderServiceTest.java
│       │       ├── ProductServiceTest.java
│       │       ├── ProfileServiceTest.java
│       │       ├── ShippingServiceTest.java
│       │       └── ShoppingCartServiceTest.java
│       └── resources/
│           ├── application.properties
│           ├── test-data.sql
│           └── test-insert-data.sql
├── .gitignore
├── mvnw                                               # runs Maven on Mac and Linux
├── mvnw.cmd                                           # runs Maven on Windows
├── openapi.yaml                                       # API docs
├── pom.xml                                            # dependencies
└── README.md
```

## Acknowledgements

This started from the capstone starter code from Year Up United. Song previews come from iTunes, and the music belongs to the artists and their labels.
