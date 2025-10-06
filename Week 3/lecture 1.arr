use context starter2024
orders = table: time, amount
  row: "08:00", 10.50
  row: "09:30", 5.75
  row: "10:15", 8.00
  row: "11:00", 3.95
  row: "14:00", 4.95
  row: "16:45", 7.95 
end

high-value-orders = table: time, amount
  row: "08:00", 10.50
  row: "10:15", 8.00
end

fun is-high-value(o :: Row) -> Boolean:
  o["amount"] >= 8.0
where:
  is-high-value(orders.row-n(2)) is true
  is-high-value(orders.row-n(3)) is false
end

new-high-orders = filter-with(orders, is-high-value)


filter-with(orders, lam(o): o["amount"] >= 8.0 end)

check:
  new-high-orders is high-value-orders
end

#Design a function is-morning that checks if the time column in a row represents a morning.

fun is-morning(r :: Row) -> Boolean:
  doc: "checks if the time column in a row represents a morning"
  r["time"] < "12:00"
  where:
  is-morning(orders.row-n(1)) is true
  is-morning(orders.row-n(5)) is false
end

filter
  
  
  
  
    

