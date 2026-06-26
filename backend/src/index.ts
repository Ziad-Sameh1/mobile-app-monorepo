import Fastify from "fastify";

const fastify = Fastify({ logger: true });

// Health check — used by clients and deploy tooling to verify the API is up.
fastify.get("/health", async () => {
  return { status: "ok" };
});

// Example endpoint. Keep these in sync with shared/openapi.yaml.
fastify.get("/api/hello", async () => {
  return { message: "Hello from the backend" };
});

const port = Number(process.env.PORT ?? 3000);

try {
  await fastify.listen({ port, host: "0.0.0.0" });
} catch (err) {
  fastify.log.error(err);
  process.exit(1);
}
