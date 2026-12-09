import NIOSSL
import Fluent
import FluentMySQLDriver
import Vapor
import JWT

/// configures your application
func configure(_ app: Application) async throws {
    // uncomment to serve files from /Public folder
    // app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

    //mySQL db
    app.databases.use(DatabaseConfigurationFactory.mysql(
        hostname: Environment.get("DATABASE_HOST") ?? "localhost",
        port: Environment.get("DATABASE_PORT").flatMap(Int.init(_:)) ?? MySQLConfiguration.ianaPortNumber,
        username: Environment.get("DATABASE_USERNAME") ?? "vapor_username",
        password: Environment.get("DATABASE_PASSWORD") ?? "vapor_password",
        database: Environment.get("DATABASE_NAME") ?? "bnt_db"
    ), as: .mysql)

    //CORS
    let corsConfiguration = CORSMiddleware.Configuration(
            allowedOrigin: .all,
            allowedMethods: [.GET, .POST, .PUT, .PATCH, .DELETE, .OPTIONS],
            allowedHeaders: [.accept, .authorization, .contentType, .origin],
            cacheExpiration: 800
        )
        let corsMiddleware = CORSMiddleware(configuration: corsConfiguration)
        app.middleware.use(corsMiddleware, at: .beginning)
    
    //Migrations
    app.migrations.add(CreateUser())
    app.migrations.add(CreateGoal())
    app.migrations.add(CreateFood())
    app.migrations.add(CreateMeal())
    app.migrations.add(CreateMealItem())
    app.migrations.add(SeedData())
    app.migrations.add(CreateActivity())
    app.migrations.add(CreateNotification())

    //register routes
    try routes(app)
}
