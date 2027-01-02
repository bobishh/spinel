# Each traversal reads the factors again. Never materialize a factor:
# it can be endless or change before the product is consumed.
class Enumerator
  class Product < Enumerator
    undef_method :next, :peek, :next_values, :peek_values, :feed

    def initialize(*factors, **keywords)
      unless keywords.empty?
        Kernel.raise ArgumentError, "unknown keyword#{keywords.size == 1 ? '' : 's'}: #{keywords.keys.map(&:inspect).join(', ')}"
      end
      @__fx_factors = factors
    end

    def each(&block)
      return to_enum(:each) { self.size } unless block
      visit([], &block)
      self
    end

    def size
      total = 1
      @__fx_factors.each do |factor|
        n = factor.respond_to?(:size) ? factor.size : nil
        return 0 if n.is_a?(Integer) && n.zero?
        next unless total.is_a?(Integer)
        total = n.is_a?(Integer) ? total * n : (n == Float::INFINITY ? n : nil)
      end
      total
    end

    def rewind
      @__fx_factors.reverse_each { |factor| factor.rewind if factor.respond_to?(:rewind) }
      self
    end

    def inspect
      "#<Enumerator::Product: #{@__fx_factors.inspect}>"
    end

    private

    def visit(prefix, &block)
      if prefix.size == @__fx_factors.size
        yield prefix
      else
        @__fx_factors[prefix.size].each_entry { |entry| visit(prefix + [entry], &block) }
      end
    end
  end
end
