cat > money.rb <<'X'
def money(cents)
  "#{cents} cents"
end
X
cat > document.rb <<'X'
class Document
  def money(cents)
    "EUR #{cents / 100}"
  end
end
X
cat > invoice.rb <<'X'
require_relative "money"
require_relative "document"

class Invoice < Document
  def total
    money(500)
  end
end
X
