-- Total Market Capitalization as per Exchange
SELECT exchange_name,
       CONCAT(ROUND(SUM(close * quantity) / 1000000, 2),  "M") AS total_market_capitalization
FROM stockanalysis
GROUP BY exchange_name;

-- Sector wise Trade Values
select sector_name,concat(round(sum(price*quantity)/1000000,2)," ","M") as Traded_Value
From stockanalysis group by Sector_name order by traded_value desc; 

-- Portfolio summary by Company name, ranked by total trade count.
select company_name,count(order_id) as total_trade,concat(round(sum(quantity * price)/1000,2)," ","K") as Total_portfolio_return,
round(avg(quantity * price),2) as Avg_portfolio_return, concat(round(sum(price-close)/1000,2)," ","k") as absolute_return_value
From stockanalysis group by company_name order by total_trade desc; 

-- Manager wise total buy and Sell Value and Total_portfolio_returns
select manager,count(DISTINCT order_id) as Executed_trade,
concat(round(sum(case when side="BUY" then price* Quantity else 0 end)/1000000,2)," ","M")as Total_Buy_Value,
concat(round(sum(case when side="SELL" then price* Quantity else 0 end)/1000000,2)," ","M")as Total_Sell_Value,
concat(round(sum(price* Quantity)/1000,2)," ","k") as Total_portfolio_return,
concat(round(sum(close)/10000,2)," ","M") as Total_current_value
From stockanalysis group by manager order by Total_portfolio_return desc; 

-- Exchange wise trade frequency, total volume traded (in millions), and profit or loss
select exchange_name,count(order_id) as Trade_Frequency , concat(round(sum(volume)/100000,2)," ","M") as Total_Volume_Traded,
sum(price-open) as Profit_or_Loss from stockanalysis group by exchange_name;





select * from stockanalysis;