require 'sinatra'
require 'json'

INGREDIENTS = {
  "egg" => 2000, "flour" => 8000, "milk" => 7000, "sugar" => 5000, "butter" => 15000,
  "chicken" => 35000, "rice" => 12000, "oil" => 10000, "salt" => 3000, "pepper" => 4000
}

get '/' do
  <<-HTML
  <h1>Recipe Cost Calculator</h1>
  <form method="post">
    <table>
      <tr><th>Ingredient</th><th>Amount (g/ml)</th></tr>
      #{INGREDIENTS.map { |k, v| "<tr><td>#{k}</td><td><input name='#{k}' type='number' value='0'></td></tr>" }.join}
    </table>
    <input type="submit" value="Calculate">
  </form>
  HTML
end

post '/' do
  total = 0
  details = ""
  INGREDIENTS.each do |k, price|
    amt = params[k].to_i
    if amt > 0
      cost = (amt / 100.0) * price
      total += cost
      details += "#{amt}g/ml #{k}: Rp#{cost.to_i}<br>"
    end
  end
  <<-HTML
  <h1>Recipe Cost Calculator</h1>
  <div>#{details}</div>
  <div><b>Total: Rp#{total.to_i}</b></div>
  <a href="/">Back</a>
  HTML
end