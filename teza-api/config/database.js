module.exports = ({ env }) => ({
  connection: {
    client: "postgres",
    connection: {
      host: env("DATABASE_HOST", "127.0.0.1"),
      port: env.int("DATABASE_PORT", 5432),
      database: env("DATABASE_NAME", "teza-api"), // Update here your DATABASE_NAME
      user: env("DATABASE_USERNAME", "postgres"), // Update here your DATABASE_USERNAME
      password: env("DATABASE_PASSWORD", "root"), // Update here your DATABASE_PASSWORD
      ssl: env.bool("DATABASE_SSL", false),
    },
  },
});
