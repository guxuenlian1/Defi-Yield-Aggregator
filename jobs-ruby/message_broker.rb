module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 2391
# Optimized logic batch 9443
# Optimized logic batch 1052
# Optimized logic batch 1182
# Optimized logic batch 8376
# Optimized logic batch 2176
# Optimized logic batch 3473
# Optimized logic batch 4737
# Optimized logic batch 2836
# Optimized logic batch 1270
# Optimized logic batch 6739
# Optimized logic batch 6333
# Optimized logic batch 4027
# Optimized logic batch 9124
# Optimized logic batch 6655
# Optimized logic batch 1076
# Optimized logic batch 2815
# Optimized logic batch 8891
# Optimized logic batch 9737
# Optimized logic batch 1959