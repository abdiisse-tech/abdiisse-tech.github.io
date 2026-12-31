# Restricted grants | 13-week treasury simulation
[Launch the cash forecast](https://abdiisse-tech.github.io/grant-cash.html)

**Fictional grants • USD • 4 January to 4 April 2027**

Identify the first week each grant needs cash, the minimum funding required to avoid a negative weekly close, and the effect of a delayed receipt. Funds cannot be pooled. This is a cash timing model. A positive end balance does not guarantee that earlier payments can be made.

## Run the forecast in Excel
Open a blank query in Excel Power Query. In Advanced Editor replace the default text with Forecast.pq and choose Close & Load. The query contains all 39 rows and defaults to a three-week delay with no cost increase. Edit DelayWeeks (0 to 8) and SupplyIncrease (0 to 0.25) at the top of the query to run a different scenario.

## Excel formula reference
Data → Get Data → From File → From JSON → cash.json. Convert the list to a table if necessary and expand all fields without prefixes. Load to an Excel table named Cash. Grant is text, WeekStart is a date and all other fields are whole numbers. Each row is one grant-week. Opening is the initial balance in week 1 only. Receipt is the expected instalment in its original week. Payroll, Supplies, Transport and Operations are positive weekly payments.

On a new worksheet set B1 to Education, Health or Water, B2 to an integer 0–8 for delay in weeks, and B3 to a supply price increase such as 0% or 15%. Use data validation. Put these headers in A6:G6 and copy the formulas down to row 19. Use local formula separators if needed.

    A Week       =ROWS($A$7:A7)
    B Opening    =IF(A7=1,SUMIFS(Cash[Opening],Cash[Grant],$B$1),E6)
    C Receipt    =SUMIFS(Cash[Receipt],Cash[Grant],$B$1,Cash[Week],A7-$B$2)
    D Payments   =SUMIFS(Cash[Payroll],Cash[Grant],$B$1,Cash[Week],A7)+ROUND(SUMIFS(Cash[Supplies],Cash[Grant],$B$1,Cash[Week],A7)*(1+$B$3),0)+SUMIFS(Cash[Transport],Cash[Grant],$B$1,Cash[Week],A7)+SUMIFS(Cash[Operations],Cash[Grant],$B$1,Cash[Week],A7)
    E Closing    =B7+C7-D7
    F Gap        =MAX(0,-E7)
    G Row check  =COUNTIFS(Cash[Grant],$B$1,Cash[Week],A7)

All row checks must equal 1. Peak gap =MAX(F7:F19). First negative week =IFERROR(MATCH(TRUE,INDEX(E7:E19<0,0),0),"None"). Closing control =E19-B7-SUM(C7:C19)+SUM(D7:D19) must be zero. Deferred receipts =SUMIFS(Cash[Receipt],Cash[Grant],B1)-SUM(C7:C19). Chart closing cash by week, highlight negatives and compare with grant-cash.html.

## Control totals
Grant | Base lowest close | Base final | Peak gap with 3 weeks delay | Week of low point after delay
---|---:|---:|---:|---:
Education | 6,845 | 14,140 | 7,807 | 7
Health | 20,815 | 40,161 | 7,810 | 8
Water | 3,811 | 3,811 | 5,409 | 6

With three weeks of delay and unchanged costs, all three grants recover by week 13. Health has the largest temporary gap despite its strong ending balance. Request an earlier disbursement or agree revised payment dates before the first negative week. A weekly model does not test intraday liquidity. No borrowing costs or financing inflows are included. Do not add weekly deficits together.
