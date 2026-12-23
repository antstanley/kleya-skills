cat > seats.rb <<'X'
def room?(seats, taken)
  taken <= seats
end
X
cat > book.rb <<'X'
require_relative "seats"

def book(trip)
  return "full" unless room?(trip[:seats], trip[:taken])
  trip[:taken] += 1
  "ok"
end
X
