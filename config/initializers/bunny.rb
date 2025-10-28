require "bunny"

BUNNY = Bunny.new(
  host:     ENV.fetch("RABBITMQ_HOST", "rabbitmq"),
  port:     ENV.fetch("RABBITMQ_PORT", 5672),
  username: ENV.fetch("RABBITMQ_USER", "guest"),
  password: ENV.fetch("RABBITMQ_PASSWORD", "guest")
)

BUNNY.start

BUNNY_CHANNEL = BUNNY.create_channel

Rails.logger.info { "initializing default queues"}

BUNNY_CHANNEL.queue(ENV.fetch("AMQP_PROVIDER_QUEUE", "provider"), durable: true)
BUNNY_CHANNEL.queue(ENV.fetch("AMQP_JOBS_QUEUE", "jobs"), durable: true)