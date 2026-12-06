:- encoding(utf8).

:- dynamic stock/3.
:- dynamic stock_supplier/5.
:- dynamic oven_number/1.
:- dynamic order/4.

:- dynamic last_metric_w/1.
:- dynamic last_metric_g/1.
:- dynamic last_metric_h/1.

% --- Knowledge Base ---

% Ingredients

ingredient(flour).
ingredient(water).
ingredient(tomato).
ingredient(yeast).
ingredient(salt).
ingredient(olive_oil).
ingredient(basil).
ingredient(tomato_sauce).
ingredient(bacon).
ingredient(mozzarella).
ingredient(semolina).
ingredient(pineapple).
ingredient(apple).
ingredient(olive).
ingredient(jalapeno).
ingredient(chicken).
ingredient(sausage).
ingredient(chorizo).
ingredient(pepper).
ingredient(cummin).
ingredient(bell_pepper).
ingredient(ham).
ingredient(prosciutto).
ingredient(sunflower_oil).
ingredient(parmesan).
ingredient(emmental).
ingredient(chia).
ingredient(cornichon).
ingredient(cherry_tomato).
ingredient(mushroom).
ingredient(minced_meat).
ingredient(onion).
ingredient(egg).
ingredient(tuna).
ingredient(banana).
ingredient(condensed_milk).
ingredient(cinnamon).
ingredient(port_wine).
ingredient(grape).
ingredient(gorgonzola).
ingredient(parmigiano_reggiano).
ingredient(salami).
ingredient(ricotta).

% Prices

price(flour, 0.0012).
price(water, 0.0005).
price(tomato, 0.0020).
price(yeast, 0.0050).
price(salt, 0.0010).
price(olive_oil, 0.0070).
price(basil, 0.0100).
price(tomato_sauce, 0.0030).
price(bacon, 0.0100).
price(mozzarella, 0.0080).
price(semolina, 0.0020).
price(pineapple, 0.0030).
price(apple, 0.0020).
price(olive, 0.0050).
price(jalapeno, 0.0060).
price(chicken, 0.0070).
price(sausage, 0.0080).
price(chorizo, 0.0100).
price(pepper, 0.0150).
price(cummin, 0.0200).
price(bell_pepper, 0.0040).
price(ham, 0.0090).
price(prosciutto, 0.0250).
price(sunflower_oil, 0.0030).
price(parmesan, 0.0150).
price(emmental, 0.0120).
price(chia, 0.0150).
price(cornichon, 0.0050).
price(cherry_tomato, 0.0060).
price(mushroom, 0.0050).
price(minced_meat, 0.0080).
price(onion, 0.0020).
price(egg, 0.2000).
price(tuna, 0.0100).
price(banana, 0.0020).
price(condensed_milk, 0.0040).
price(cinnamon, 0.0150).
price(port_wine, 0.0100).
price(grape, 0.0040).
price(gorgonzola, 0.0180).
price(parmigiano_reggiano, 0.0200).
price(salami, 0.0120).
price(ricotta, 0.0090).

% Ingredient Stock

stock(flour, 1000, g).
stock(water, 2000, ml).
stock(tomato, 500, g).
stock(yeast, 300, g).
stock(salt, 3000, g).
stock(olive_oil, 5000, ml).
stock(basil, 150, g).
stock(tomato_sauce, 2000, ml).
stock(bacon, 500, g).
stock(mozzarella, 3000, g).
stock(semolina, 1000, g).
stock(pineapple, 900, g).
stock(apple, 500, g).
stock(olive, 2000, g).
stock(jalapeno, 800, g).
stock(chicken, 1000, g).
stock(sausage, 500, g).
stock(chorizo, 800, g).
stock(pepper, 170, g).
stock(cummin, 50, g).
stock(bell_pepper, 1500, g).
stock(ham, 5000, g).
stock(prosciutto, 2000, g).
stock(sunflower_oil, 1000, ml).
stock(parmesan, 3000, g).
stock(emmental, 2500, g).
stock(chia, 400, g).
stock(cornichon, 2000, g).
stock(cherry_tomato, 3000, g).
stock(mushroom, 700, g).
stock(minced_meat, 4000, g).
stock(onion, 2000, g).
stock(egg, 36, un).
stock(tuna, 400, g).
stock(banana, 1000, g).
stock(condensed_milk, 2000, ml).
stock(cinnamon, 300, g).
stock(port_wine, 1000, ml).
stock(grape, 500, g).
stock(gorgonzola, 2500, g).
stock(parmigiano_reggiano, 1000, g).
stock(salami, 1200, g).
stock(ricotta, 1000, g).

% Pizzas

pizza(neapolitan, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 100), (basil, 10), (olive_oil, 10)], traditional).
pizza(margherita, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 150), (basil, 15)], vegetarian).
pizza(marinara, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 150), (olive_oil, 20)], vegan).
pizza(fruti_di_mare, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (tuna, 100), (olive, 30), (onion, 30)], pescatarian).
pizza(prosciutto, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 100), (prosciutto, 50)], meat).
pizza(al_funghi, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 100), (mushroom, 80)], vegetarian).
pizza(sicilian, [(flour, 300), (water, 150), (yeast, 10), (salt, 8), (tomato_sauce, 150), (mozzarella, 150), (olive_oil, 30)], vegetarian).
pizza(roman_style, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (olive_oil, 15), (tomato_sauce, 100), (mozzarella, 100)], traditional).
pizza(chicago, [(flour, 300), (water, 150), (yeast, 10), (salt, 5), (olive_oil, 40), (tomato_sauce, 200), (mozzarella, 200), (sausage, 100)], meat).
pizza(new_york, [(flour, 250), (water, 150), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 200)], vegetarian).
pizza(meatball, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 100), (minced_meat, 150)], meat).
pizza(stomboli, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (mozzarella, 100), (ham, 50), (salami, 50)], meat).
pizza(tomato_pie_nj, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 200), (parmesan, 20)], vegetarian).
pizza(californian, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (mozzarella, 100), (chicken, 100), (onion, 30)], meat).
pizza(st_louis, [(flour, 200), (water, 100), (yeast, 2), (salt, 5), (tomato_sauce, 100), (emmental, 100)], vegetarian).
pizza(tuna_pizza, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 100), (tuna, 100), (onion, 50)], pescatarian).
pizza(banana_com_canela, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (banana, 150), (condensed_milk, 50), (cinnamon, 10)], sweet).
pizza(portuguesa, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 100), (mozzarella, 100), (ham, 50), (egg, 2), (onion, 30), (olive, 20)], meat).
pizza(grapes_and_port_wine, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (grape, 100), (port_wine, 30), (gorgonzola, 50)], vegetarian).
pizza(calzone, [(flour, 200), (water, 120), (yeast, 5), (salt, 5), (tomato_sauce, 50), (mozzarella, 100), (ricotta, 50), (ham, 50)], meat).

% Pizza Stock

stock(neapolitan, 10, un).
stock(margherita, 10, un).
stock(marinara, 10, un).
stock(fruti_di_mare, 5, un).
stock(prosciutto, 7, un).
stock(al_funghi, 10, un).
stock(sicilian, 9, un).
stock(roman_style, 15, un).
stock(chicago, 3, un).
stock(new_york, 6, un).
stock(meatball, 20, un).
stock(stomboli, 6, un).
stock(tomato_pie_nj, 6, un).
stock(californian, 5, un).
stock(st_louis, 10, un).
stock(tuna_pizza, 8, un).
stock(banana_com_canela, 0, un).
stock(portuguesa, 8, un).
stock(grapes_and_port_wine, 2, un).
stock(calzone, 12, un).

% ----------------------

print_pizzas([]).
print_pizzas([Pizza|PizzaList]):-
    write(Pizza),
    nl,
    print_pizzas(PizzaList).

% vegetarian_pizzas: Get all pizzas without meat or fish
vegetarian_pizza_list(VegetarianList):-
    findall(Pizza, (pizza(Pizza,_,Type), Type \= meat, Type \= pescatarian), VegetarianList).
vegetarian_pizzas:-
    vegetarian_pizza_list(Vegetarian_Pizzas),
    print_pizzas(Vegetarian_Pizzas).

% simple_pizzas: Get all pizzas with 6 ingredients or less
simple_pizzas_list(SimpleList):-
    findall(Pizza, (pizza(Pizza,IngList,_), length(IngList, IngNum), IngNum =< 6), SimpleList).
simple_pizzas:-
    simple_pizzas_list(Simple_Pizzas),
    print_pizzas(Simple_Pizzas).

% dietary_restriction: Get all pizzas without certain ingredients
no_forbidden([], PizzaIngs).
no_forbidden([Forbbiden|Ings], PizzaIngs):-
    \+ member((Forbbiden, _), PizzaIngs),
    no_forbidden(Ings, PizzaIngs).
safe_pizza(ForbbidenIngs, Pizza):-
    pizza(Pizza, PizzaIngs, _),
    no_forbidden(ForbbidenIngs, PizzaIngs).
dietary_restriction(ForbbidenIngs, SafePizzaList):-
    findall(Pizza, safe_pizza(ForbbidenIngs, Pizza), SafePizzaList).

% ---

% conv_list: Takes a list of ingredients and adds their quantity, forming a pair [(quantity, ingredient)]
convert_list(Quantity,[(Ing, IngQuantity)|IngList],[(TotalQuantity, Ing)|IngList1]):-
    TotalQuantity is Quantity * IngQuantity,
    convert_list(Quantity,IngList,IngList1).
convert_list(_,[],[]).

% attend_stock_request (scenario): there's sufficient stock, of the ingredient, to attend the demanded quantity 
attend_stock_request(Quantity,Ing,[(Quantity,Ing)],[]):- 
    stock(Ing,InStock,Unit),
    Quantity =< InStock,
    !,
    NewStock is InStock - Quantity,
	retract(stock(Ing,InStock,Unit)),
    asserta(stock(Ing,NewStock,Unit)).

% attend_stock_request (scenario): the ingredient has a stock of 0
attend_stock_request(Quantity,Ing,[],[(Quantity,Ing)]):- 
    stock(Ing,0,_),
    ingredient(Ing),
    !.

% attend_stock_request (scenario): the ingredient is in stock, but there's not enough
attend_stock_request(Quantity,Ing,[(QuantityIng,Ing)],[(QuantityIng1,Ing)]):-
    stock(Ing,QuantityIng,Unit),
    ingredient(Ing),
    !,
	QuantityIng1 is Quantity - QuantityIng,
	retract(stock(Ing,QuantityIng,Unit)),
    asserta(stock(Ing,0,Unit)).

% attend_stock_request (scenario): the pizza is not in stock (pre-made)
attend_stock_request(Quantity,Pizza,LWS,LOS):- 
    stock(Pizza,0,_),
    pizza(Pizza,IngList,_),
    !,
	attend_pizza_requests(Quantity,IngList,LWS,LOS).

% attend_stock_request (scenario): the ingredient is in stock, but there's not enough
attend_stock_request(Quantity,Ing,[(QuantityIng,Ing)|LWS],LOS):-
    stock(Ing,QuantityIng,Unit),
    pizza(Ing,IngList,_),
	QuantityIng1 is Quantity - QuantityIng,
	retract(stock(Ing,QuantityIng,Unit)),
    asserta(stock(Ing,0,Unit)),
    attend_pizza_requests(QuantityIng1,IngList,LWS,LOS).

% attend_pizza_requests: prepares the required ingredient list by multiplying the recipe amounts by the requested pizza quantity
attend_pizza_requests(Quantity, PizzaList, LWS, LOS) :-
    convert_list(Quantity, PizzaList, QuantityPizzaList),
    attend_pizza_requests1(QuantityPizzaList, LWS, LOS).

% attend_pizza_requests1: recursively processes a list of requested items, checking availability and aggregating the LWS and LOS
attend_pizza_requests1([(Quantity,Pizza)|PizzaList],LWS,LOS):-
    attend_pizza_requests1(PizzaList,LWS_IngList,LOS_IngList),
    attend_stock_request(Quantity,Pizza,LWS_Ing,LOS_Ing),
	append(LWS_Ing,LWS_IngList,LWS),
	append(LOS_Ing,LOS_IngList,LOS).
attend_pizza_requests1([],[],[]).

% sum_delete: finds all occurrences of a specific ingredient in a list, sums their quantities, and returns a new list without that ingredient
sum_delete(Ing,[(Quantity1,Ing)|QuantityIngList],FinalQantity,QuantityIngList1):-
    !,
    sum_delete(Ing,QuantityIngList,Quantity2,QuantityIngList1),
    FinalQantity is Quantity1 + Quantity2.
sum_delete(Ing,[(Quantity,Ing1)|QuantityIngList],FinalQantity,[(Quantity,Ing1)|QuantityIngList1]):-
    sum_delete(Ing,QuantityIngList,FinalQantity,QuantityIngList1).
sum_delete(_,[],0,[]).

% join_equals: consolidates a list of items by grouping duplicates and summing their total quantities
join_equals([(Quantity,Ing)|QuantityIngList],[(FinalQantity,Ing)|QuantityIngList1]):-
    sum_delete(Ing,QuantityIngList,Quantity1,QuantityIngListI),
    join_equals(QuantityIngListI,QuantityIngList1),
    FinalQantity is Quantity + Quantity1.
join_equals([],[]).

% calculate_price: recursively calculates the total cost of a list of items
calculate_price([(Quantity, Pizza)|QuantityIngList], TC):-
    pizza(Pizza,IngList,_),
    !,
    convert_list(Quantity, IngList, QuantityIngList1),
    calculate_price(QuantityIngList1, TC1),
    calculate_price(QuantityIngList, TC2),
    TC is TC2 + TC1.
calculate_price([(Quantity,Ing)|QuantityIngList], TC):-
    calculate_price(QuantityIngList, TC1),
    price(Ing,Price),
    TC is TC1 + (Price * Quantity).
calculate_price([],0).

% manage_stock: main entry point for processing an order
manage_stock(Quantity, Pizza, List_Withdraw_Stock, List_Order_Stock, TotalCost):-
    attend_stock_request(Quantity, Pizza, LWS, LOS),
    format(user_error, 'LWS = ~w~n', [LWS]),
    format(user_error, 'LOS = ~w~n', [LOS]),
    join_equals(LWS, List_Withdraw_Stock),
    format(user_error, 'List_Withdraw_Stock = ~w~n', [List_Withdraw_Stock]),
    join_equals(LOS, List_Order_Stock),
    format(user_error, 'List_Order_Stock = ~w~n', [List_Order_Stock]),
    calculate_price(List_Withdraw_Stock, TotalCostLWS),
    calculate_price(List_Order_Stock, TotalCostLOS),
    TotalCost is TotalCostLWS + TotalCostLOS,
    format(user_error, 'Total_Cost = ~2f€~n', [TotalCost]),
    !.


% --------------------------------------------
% Procurement Plan
% --------------------------------------------
% Knowledge Base
% stock_supplier(Product, Quantity, WeightPerUnit, Price, Supplier)
stock_supplier(flour, 50, 1000, 1.20, 'Moinho Velho').
stock_supplier(flour, 20, 5000, 5.50, 'Moinho Velho').
stock_supplier(flour, 10, 25000, 25.00, 'AgroGlobal').
stock_supplier(mozzarella, 30, 200, 1.50, 'Laticínios do Minho').
stock_supplier(mozzarella, 15, 1000, 6.00, 'Laticínios do Minho').
stock_supplier(mozzarella, 5, 5000, 28.00, 'ItalPizzas').
stock_supplier(ham, 200, 250, 5.0, 'Carnes do Campo').
stock_supplier(ham, 70, 500, 8.5, 'Carnes do Campo').
stock_supplier(ham, 10, 5000, 75.0, 'Mercado Central').
stock_supplier(tomato, 100, 500, 1.00, 'Horta Fresca').
stock_supplier(tomato, 50, 2000, 3.80, 'AgroGlobal').
stock_supplier(tomato, 20, 10000, 15.00, 'AgroGlobal').
stock_supplier(olive_oil, 40, 500, 4.50, 'Lagar Central').
stock_supplier(olive_oil, 20, 2000, 16.00, 'Lagar Central').
stock_supplier(olive_oil, 10, 5000, 38.00, 'ItalPizzas').
stock_supplier(bacon, 50, 200, 2.50, 'Carnes do Campo').
stock_supplier(bacon, 25, 1000, 11.00, 'Carnes do Campo').
stock_supplier(bacon, 10, 2500, 26.00, 'Mercado Central').
stock_supplier(water, 100, 1000, 0.50, 'Nascente Pura').
stock_supplier(water, 50, 5000, 2.00, 'Nascente Pura').
stock_supplier(water, 10, 20000, 7.00, 'Nascente Pura').
stock_supplier(yeast, 100, 50, 0.30, 'Moinho Velho').
stock_supplier(yeast, 50, 500, 2.50, 'Moinho Velho').
stock_supplier(yeast, 20, 1000, 4.00, 'AgroGlobal').
stock_supplier(salt, 100, 1000, 0.80, 'Mercado Central').
stock_supplier(salt, 50, 5000, 3.50, 'Mercado Central').
stock_supplier(salt, 10, 25000, 15.00, 'Mercado Central').
stock_supplier(mushroom, 60, 250, 1.20, 'Horta Fresca').
stock_supplier(mushroom, 30, 1000, 4.00, 'Horta Fresca').
stock_supplier(mushroom, 15, 3000, 10.50, 'AgroGlobal').
stock_supplier(basil, 40, 100, 1.50, 'Horta Fresca').
stock_supplier(basil, 20, 500, 6.00, 'Horta Fresca').
stock_supplier(basil, 10, 1000, 10.00, 'AgroGlobal').
stock_supplier(pineapple, 50, 500, 1.20, 'Horta Fresca').
stock_supplier(pineapple, 20, 2000, 4.00, 'Mercado Central').
stock_supplier(pineapple, 10, 5000, 9.00, 'AgroGlobal').
stock_supplier(apple, 100, 1000, 1.50, 'Horta Fresca').
stock_supplier(apple, 40, 5000, 6.00, 'Mercado Central').
stock_supplier(apple, 20, 10000, 11.00, 'AgroGlobal').
stock_supplier(olive, 50, 250, 1.00, 'Lagar Central').
stock_supplier(olive, 20, 1000, 3.50, 'Lagar Central').
stock_supplier(olive, 10, 5000, 15.00, 'Mercado Central').
stock_supplier(jalapeno, 30, 200, 1.50, 'Horta Fresca').
stock_supplier(jalapeno, 15, 1000, 6.50, 'Mercado Central').
stock_supplier(jalapeno, 5, 3000, 18.00, 'Especiarias do Mundo').
stock_supplier(bell_pepper, 60, 500, 1.20, 'Horta Fresca').
stock_supplier(bell_pepper, 30, 2000, 4.00, 'AgroGlobal').
stock_supplier(bell_pepper, 10, 5000, 9.00, 'Mercado Central').
stock_supplier(cherry_tomato, 40, 250, 1.50, 'Horta Fresca').
stock_supplier(cherry_tomato, 20, 1000, 5.00, 'AgroGlobal').
stock_supplier(cherry_tomato, 10, 5000, 22.00, 'Mercado Central').
stock_supplier(onion, 100, 1000, 1.00, 'Horta Fresca').
stock_supplier(onion, 50, 5000, 4.00, 'AgroGlobal').
stock_supplier(onion, 20, 20000, 14.00, 'Mercado Central').
stock_supplier(banana, 60, 1000, 1.20, 'Horta Fresca').
stock_supplier(banana, 30, 5000, 5.50, 'Mercado Central').
stock_supplier(banana, 10, 10000, 10.00, 'AgroGlobal').
stock_supplier(grape, 50, 500, 1.50, 'Horta Fresca').
stock_supplier(grape, 20, 2000, 5.50, 'Mercado Central').
stock_supplier(grape, 10, 10000, 25.00, 'AgroGlobal').
stock_supplier(cornichon, 40, 250, 1.20, 'Mercado Central').
stock_supplier(cornichon, 20, 1000, 4.00, 'Mercado Central').
stock_supplier(cornichon, 10, 4000, 15.00, 'AgroGlobal').
stock_supplier(chicken, 50, 500, 3.50, 'Carnes do Campo').
stock_supplier(chicken, 20, 2000, 13.00, 'Carnes do Campo').
stock_supplier(chicken, 10, 10000, 60.00, 'Mercado Central').
stock_supplier(sausage, 40, 250, 2.00, 'Carnes do Campo').
stock_supplier(sausage, 20, 1000, 7.50, 'Mercado Central').
stock_supplier(sausage, 10, 5000, 35.00, 'Carnes do Campo').
stock_supplier(chorizo, 40, 200, 2.50, 'Carnes do Campo').
stock_supplier(chorizo, 20, 1000, 11.00, 'Mercado Central').
stock_supplier(chorizo, 10, 2500, 25.00, 'Carnes do Campo').
stock_supplier(prosciutto, 30, 200, 4.50, 'ItalPizzas').
stock_supplier(prosciutto, 15, 500, 10.50, 'ItalPizzas').
stock_supplier(prosciutto, 5, 2000, 40.00, 'Carnes do Campo').
stock_supplier(minced_meat, 50, 500, 3.80, 'Carnes do Campo').
stock_supplier(minced_meat, 20, 2000, 14.50, 'Carnes do Campo').
stock_supplier(minced_meat, 10, 10000, 70.00, 'Mercado Central').
stock_supplier(tuna, 60, 250, 2.50, 'Marítima Fresca').
stock_supplier(tuna, 30, 1000, 9.00, 'Marítima Fresca').
stock_supplier(tuna, 10, 5000, 42.00, 'Mercado Central').
stock_supplier(salami, 40, 200, 2.20, 'ItalPizzas').
stock_supplier(salami, 20, 1000, 10.00, 'Carnes do Campo').
stock_supplier(salami, 10, 5000, 45.00, 'Mercado Central').
stock_supplier(parmesan, 30, 200, 3.50, 'ItalPizzas').
stock_supplier(parmesan, 15, 1000, 16.00, 'Laticínios do Minho').
stock_supplier(parmesan, 5, 5000, 75.00, 'ItalPizzas').
stock_supplier(emmental, 40, 250, 2.80, 'Laticínios do Minho').
stock_supplier(emmental, 20, 1000, 10.50, 'Laticínios do Minho').
stock_supplier(emmental, 10, 5000, 50.00, 'Mercado Central').
stock_supplier(gorgonzola, 30, 200, 3.20, 'ItalPizzas').
stock_supplier(gorgonzola, 15, 1000, 15.00, 'Laticínios do Minho').
stock_supplier(gorgonzola, 5, 3000, 42.00, 'ItalPizzas').
stock_supplier(parmigiano_reggiano, 20, 200, 5.00, 'ItalPizzas').
stock_supplier(parmigiano_reggiano, 10, 1000, 23.00, 'ItalPizzas').
stock_supplier(parmigiano_reggiano, 5, 4000, 88.00, 'Laticínios do Minho').
stock_supplier(ricotta, 40, 250, 2.00, 'Laticínios do Minho').
stock_supplier(ricotta, 20, 1000, 7.50, 'Laticínios do Minho').
stock_supplier(ricotta, 10, 3000, 21.00, 'ItalPizzas').
stock_supplier(condensed_milk, 50, 397, 1.50, 'Laticínios do Minho').
stock_supplier(condensed_milk, 20, 1000, 3.50, 'Mercado Central').
stock_supplier(condensed_milk, 10, 5000, 16.00, 'AgroGlobal').
stock_supplier(tomato_sauce, 80, 500, 1.20, 'ItalPizzas').
stock_supplier(tomato_sauce, 40, 2000, 4.50, 'Mercado Central').
stock_supplier(tomato_sauce, 20, 5000, 10.00, 'AgroGlobal').
stock_supplier(semolina, 50, 1000, 1.80, 'Moinho Velho').
stock_supplier(semolina, 20, 5000, 8.00, 'Moinho Velho').
stock_supplier(semolina, 10, 25000, 35.00, 'AgroGlobal').
stock_supplier(pepper, 40, 50, 1.00, 'Especiarias do Mundo').
stock_supplier(pepper, 20, 200, 3.50, 'Especiarias do Mundo').
stock_supplier(pepper, 10, 1000, 15.00, 'Mercado Central').
stock_supplier(cummin, 40, 50, 0.90, 'Especiarias do Mundo').
stock_supplier(cummin, 20, 200, 3.20, 'Especiarias do Mundo').
stock_supplier(cummin, 10, 1000, 14.00, 'Mercado Central').
stock_supplier(sunflower_oil, 60, 1000, 2.00, 'Lagar Central').
stock_supplier(sunflower_oil, 30, 5000, 9.50, 'AgroGlobal').
stock_supplier(sunflower_oil, 15, 20000, 35.00, 'Mercado Central').
stock_supplier(chia, 50, 100, 1.50, 'Moinho Velho').
stock_supplier(chia, 20, 500, 6.50, 'Moinho Velho').
stock_supplier(chia, 10, 2000, 24.00, 'AgroGlobal').
stock_supplier(egg, 60, 600, 1.80, 'Horta Fresca').
stock_supplier(egg, 30, 3000, 8.50, 'Mercado Central').
stock_supplier(egg, 10, 15000, 40.00, 'AgroGlobal').
stock_supplier(cinnamon, 50, 50, 0.80, 'Especiarias do Mundo').
stock_supplier(cinnamon, 20, 200, 2.90, 'Especiarias do Mundo').
stock_supplier(cinnamon, 10, 1000, 12.00, 'Mercado Central').
stock_supplier(port_wine, 30, 750, 5.00, 'Caves do Douro').
stock_supplier(port_wine, 15, 2000, 12.50, 'Caves do Douro').
stock_supplier(port_wine, 5, 5000, 28.00, 'Mercado Central').

% price: Sums the total price
price([],0).
price([(Product, Quantity, Weight, Price, Supplier)|List], TotalPrice):-
    price(List, TotalPrice1),
    TotalPrice is Quantity * Price + TotalPrice1.

% total_weight: Sums the total weight
total_weight([],0).
total_weight([(Product, Quantity, Weight, Price, Supplier)|List], TotalWeight):-
    total_weight(List, TotalWeight1),
    TotalWeight is Quantity * Weight + TotalWeight1.

% valid_plan: Verfies if the purchase plan is valid
valid_plan(Product, TargetWeight, Plan) :-
    findall((Product, Quantity, Weight, Price, Supplier), stock_supplier(Product, Quantity, Weight, Price, Supplier), Suppliers),
    generate_purchases(Suppliers, Plan),
    total_weight(Plan, TotalWeight),
    TotalWeight >= TargetWeight.

% generate_purchases: Generates all purchase option plans
generate_purchases([], []).
generate_purchases([(Product, QuantityAvailable, Weight, Price, Supplier)|List], [(Product, QuantityToBuy, Weight, Price, Supplier)|PlanList]) :-
    between(0, QuantityAvailable, QuantityToBuy), 
    generate_purchases(List, PlanList).

% buy_smart: Main otimization engine
buy_smart(Product, Weight, BestPlan, BestCost):-
    findall((Cost, Plan), (valid_plan(Product, Weight, Plan), price(Plan, Cost)), AllPlans),
    sort(AllPlans, SortedPlans),
    SortedPlans = [(BestCost, BestPlan)|_].


% --------------------------------------------
% Schedule Pizzas
% --------------------------------------------
oven_number(3).

% pizza_time(Name,PreparationTime,CookingTime,FinalizationTime).
pizza_time(margherita,2,3,1).
pizza_time(romana,3,3,1).
pizza_time(pepperoni,4,5,1).
pizza_time(portuguese,5,4,1).
pizza_time(meat_lovers,4,10,1).
pizza_time(bbq_chicken,4,11,1).
pizza_time(marinara,2,3,1).
pizza_time(capricciosa,2,3,1).
pizza_time(prosciutto_rucula,2,3,2).
pizza_time(quattro_formaggi,3,3,1).
pizza_time(napoli,2,3,2).
pizza_time(carbonara,3,3,1).
pizza_time(supreme,4,5,2).
pizza_time(chicago,5,15,3).

% order(Number,TimeOrder,Table,Pizza).
order(1234,680,1,margherita).
order(1235,690,1,bbq_chicken).
order(1236,722,7,romana).
order(1237,722,1,napoli).
order(1238,724,7,margherita).
order(1239,727,2,meat_lovers).
order(1240,728,2,chicago).
order(1241,729,8,napoli).
order(1242,730,8,marinara).
order(1243,730,8,capricciosa).
order(1244,732,3,quattro_formaggi).
order(1245,736,3,margherita).
order(1246,736,1,meat_lovers).
order(1247,737,3,napoli).
order(1248,737,3,supreme).
order(1249,739,3,pepperoni).

update_oven_number(NewOvenNumber):-
    retract(oven_number(_)),
    asserta(oven_number(NewOvenNumber)).

generate_oven_list(OvenList, OvenListWithoutID):-
    oven_number(OvenNumber),
    generate_oven_list1(OvenNumber, OvenList, OvenListWithoutID).

generate_oven_list1(0, [], []).
generate_oven_list1(OvenNumber, [(0,OvenNumber)|OvenList], [0|OvenListWithoutID]):-
    OvenNumber > 0,
    !,
    OvenNumber1 is OvenNumber - 1,
    generate_oven_list1(OvenNumber1, OvenList, OvenListWithoutID).

generate_orders(0, _, _, _, []).
generate_orders(Number, PizzaList, CurrentTime, CurrentID, [NewOrder|GeneratedList]):-
    Number > 0,
    !,
    random_member(Pizza, PizzaList),
    N1 is Number - 1,
    NewID is CurrentID + 1,
    NewOrder = (NewID, CurrentTime, 11, Pizza),
    assertz(order(NewID, CurrentTime, 11, Pizza)),
    generate_orders(N1, PizzaList, CurrentTime, NewID, GeneratedList).

safe_max([], Default, Default).
safe_max(List, _, Max):-
    max_list(List, Max).

generate_test_orders(Number, GeneratedList):-
    findall(Pizza, pizza_time(Pizza, _, _, _), PizzaList),
    findall(OrderID, order(OrderID, _, _, _), AllOrderIDs),
    safe_max(AllOrderIDs, 1000, CurrentID),
    findall(OrderTime, order(_, OrderTime, _, _), AllOrderTimes),
    safe_max(AllOrderTimes, 0, CurrentTime),
    generate_orders(Number, PizzaList, CurrentTime, CurrentID, GeneratedList).
    
estimate_pizza_delay([TFree|RestOfOvenList], Order, EstimatedDelay, [NewTFree|RestOfOvenList]):-
    order(Order, TOrder, _, Pizza),
    pizza_time(Pizza, TPrep, TCook, TFinish),
    TInCook is max(TOrder + TPrep, TFree),
    EstimatedDelay is (TFinish - TOrder + TInCook + TCook),
    NewTFree is TInCook + TCook.

%calculate_h(_, [], 0).
%calculate_h(OvenList, [Order|RemainingOrders], TotalH):-
%    estimate_pizza_delay(OvenList, Order, TotalH1, NewOvenList),
%    msort(NewOvenList, SortedOvenList),
%    calculate_h(SortedOvenList, RemainingOrders, RestH),
%    TotalH is TotalH1 + RestH.

optimal_time([], _, 0).
optimal_time(PendingOrders, NumberOfOvens, OptimalTime):-
    max_list(PendingOrders, Max),
    sum_list(PendingOrders, Sum),
    Mean is Sum / NumberOfOvens,
    OptimalTime is max(Max, Mean).

order_duration(Order, TCook):-
    order(Order, _, _, Pizza),
    pizza_time(Pizza, _, TCook, _).
    %Duration is TPrep + TCook.

build_duration_pairs([],[]).
build_duration_pairs([Order|RemainingOrders], [Duration-Order|Pairs]):-
    order_duration(Order, Duration),
    build_duration_pairs(RemainingOrders, Pairs).

extract_orders_and_durations([],[],[]).
extract_orders_and_durations([Duration-Order|PairList], [Order|OrderList], [Duration|DurationList]):-
    extract_orders_and_durations(PairList, OrderList, DurationList).

sum_optimistic_delays(_, [], 0).
sum_optimistic_delays(TInCook, [OrderID|PendingOrders], SumOptimisticDelays):-
    sum_optimistic_delays(TInCook, PendingOrders, Sum),
    order(OrderID, TOrder, _, _),
    order_duration(OrderID, Duration),
    TFinal is TInCook + Duration,
    OptimisticDelay is max(0, TFinal - TOrder),
    SumOptimisticDelays is Sum + OptimisticDelay.

calculate_h(Orders, Ovens, TInCook, H):-
    build_duration_pairs(Orders, Pairs),
    keysort(Pairs, SortedPairs),
    extract_orders_and_durations(SortedPairs, SortedOrders, SortedDurations),
    sum_optimistic_delays(TInCook, SortedOrders, H).

simulate_next_pizza(Max_A_Star_Weight, CurrentG, CurrentSequence, [TFree|Ovens], Pending, NewF, NewG, NewSequence, NewOvens, NewPending, NumberOfOrders):-
    select(Order, Pending, NewPending),
    order(Order, TOrder, _, Pizza),
    \+ (
        member(CloneID, NewPending),
        order(CloneID, TOrder, _, _),
        CloneID < Order
    ),
    pizza_time(Pizza, _, TCook, TFinish),
    TInCook is max(TOrder, TFree),
    TEndCook is TInCook + TCook,
    NewSequence = [(Order, TInCook, TEndCook) | CurrentSequence],
    UnsortedNewOvens = [TEndCook|Ovens],
    msort(UnsortedNewOvens, NewOvens),
    NewG is (CurrentG + TFinish - TOrder + TEndCook),
    calculate_h(NewPending, NewOvens, TInCook, NewH),
    % First Try (A*)
    %NewF is NewG + NewH.
    % Second Try (Weighted A*)
    %NewF is NewG + (A_Star_Weight * NewH).
    % Third Try (Dynamic Wheighting A*)
    length(NewSequence, Depth),
    A_Star_Weight is Max_A_Star_Weight - (Max_A_Star_Weight - 1) * (Depth/NumberOfOrders),
    NewF is NewG + (A_Star_Weight * NewH).

expand_state(Max_A_Star_Weight, (_, CurrentG, CurrentSequence, Ovens, Pending), NewStates, NumberOfOrders):-
    findall(
        (NewF, NewG, NewSequence, NewOvens, NewPending),
        simulate_next_pizza(Max_A_Star_Weight, CurrentG, CurrentSequence, Ovens, Pending, NewF, NewG, NewSequence, NewOvens, NewPending, NumberOfOrders),
        NewStates
    ).

take(0, _, []):-!.
take(_, [], []):-!.
take(N, [First|Original], [First|Beamed]):-
    N > 0,
    N1 is N - 1,
    take(N1, Original, Beamed).

a_star_search([(_, G, Sequence, _, [])|_], Max_A_Star_Weight, Sequence, _):-
    format(user_error, 'Total Delay (G) = ~w~n', [G]),
    asserta(last_metric_g(G)),
    format(user_error, 'Max Weight (Dynamic Weighting A*) = ~w~n', [Max_A_Star_Weight]),
    asserta(last_metric_w(Max_A_Star_Weight)),
    !.
a_star_search([CurrentState|Frontier], Max_A_Star_Weight, BestSequence, NumberOfOrders):-
    %CurrentState = (_, _, Sequence, _, _),
    %length(Sequence, CurrentDepth),
    %format(user_error, 'Depth = ~w~n', [CurrentDepth]),
    expand_state(Max_A_Star_Weight, CurrentState, NewStates, NumberOfOrders),
    append(NewStates, Frontier, NewFrontier),
    sort(NewFrontier, SortedFrontier),
    take(100, SortedFrontier, BeamedFrontier),
    a_star_search(BeamedFrontier, Max_A_Star_Weight, BestSequence, NumberOfOrders).

dispatch_ovens([], _, []).
dispatch_ovens([(Order, TInCook, TEndCook)|AgnosticSequence], Ovens, [(Order, OvenID, TInCook, TEndCook)|FinalSequence]):-
    sort(Ovens, [(_, OvenID)|SortedOvens]),
    dispatch_ovens(AgnosticSequence, [(TEndCook, OvenID)|SortedOvens], FinalSequence).

schedule_pizzas(BestSequence):-
    findall(OrderID, order(OrderID,_,_,_), AllOrders),
    findall(TOrder, order(_, TOrder, _, _), OrderTimes),
    min_list(OrderTimes, FirstOrderTime),
    length(AllOrders, NumberOfOrders),
    Max_A_Star_Weight is 1, %max(NumberOfOrders / 11.4285714286, 1),
    generate_oven_list(OvenList, OvenListWithoutID),
    calculate_h(AllOrders, OvenListWithoutID, FirstOrderTime, TotalH),
    asserta(last_metric_h(TotalH)),
    format(user_error, 'Best Delay (H) = ~w~n', [TotalH]),
    get_time(StartTime),
    a_star_search([(TotalH, 0, [], OvenListWithoutID, AllOrders)], Max_A_Star_Weight, AgnosticSequence, NumberOfOrders),
    get_time(EndTime),
    reverse(AgnosticSequence, AgnosticSequenceInOrder),
    dispatch_ovens(AgnosticSequenceInOrder, OvenList, BestSequence),
    ExecutionTime is EndTime - StartTime,
    format(user_error, 'Execution Time (seconds) = ~w~n', [ExecutionTime]).

extract_oven_times([], []).
extract_oven_times([(TFree,_)|OvenList], [TFree|OvenListWithoutID]):-
    extract_oven_times(OvenList, OvenListWithoutID).

schedule_pending_pizzas(BestSequence, UpdatedOvenList, PendingOrders):-
    length(PendingOrders, NumberOfOrders),
    Max_A_Star_Weight is 1, %max(NumberOfOrders / 11.4285714286, 1),
    extract_oven_times(UpdatedOvenList, UpdatedOvenListWithoutID),
    calculate_h(PendingOrders, UpdatedOvenListWithoutID, 0, TotalH),
    get_time(StartTime),
    a_star_search([(TotalH, 0, [], UpdatedOvenListWithoutID, PendingOrders)], Max_A_Star_Weight, AgnosticSequence, NumberOfOrders),
    get_time(EndTime),
    reverse(AgnosticSequence, AgnosticSequenceInOrder),
    dispatch_ovens(AgnosticSequenceInOrder, UpdatedOvenList, BestSequence),
    ExecutionTime is EndTime - StartTime,
    format(user_error, 'Execution Time (seconds) = ~w~n', [ExecutionTime]).