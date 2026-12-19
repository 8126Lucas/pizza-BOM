:- encoding(utf8).

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_parameters)).
:- ensure_loaded('pizza-BOM.pl').

:- http_handler('/api/vegetarian_pizzas', handle_vegetarian_pizzas, []).
:- http_handler('/api/simple_pizzas', handle_simple_pizzas, []).
:- http_handler('/api/dietary_restriction', handle_dietary_restriction, []).
:- http_handler('/api/manage_stock', handle_manage_stock, []).
:- http_handler('/api/update_oven_number', handle_oven_number, []).
:- http_handler('/api/schedule_pizzas', handle_schedule_pizzas, []).
:- http_handler('/api/schedule_pending_pizzas', handle_schedule_pending_pizzas, []).

server(Port):-
    http_server(http_dispatch, [port(Port)]).

handle_vegetarian_pizzas(Request):-
    vegetarian_pizza_list(VegetarianPizzaList),
    reply_json(VegetarianPizzaList).

handle_simple_pizzas(Request):-
    simple_pizzas_list(SimplePizzaList),
    reply_json(SimplePizzaList).

handle_dietary_restriction(Request):-
    http_parameters(Request, [ingredient(Ing,[])]),
    dietary_restriction([Ing], SafePizzaList),
    reply_json(SafePizzaList).

convert_to_json([], []).
convert_to_json([(Order, OvenID, TInCook, TEndCook)|Rest], [json{order: Order, oven_id: OvenID, time_in_cook: TInCook, time_end_cook: TEndCook}|ConvertedRest]):-
    convert_to_json(Rest, ConvertedRest).
convert_to_json([(Quantity, Name)|Rest], [json{quantity: Quantity, ingredient: Name}|ConvertedRest]) :-
    convert_to_json(Rest, ConvertedRest).

handle_manage_stock(Request):-
    http_parameters(Request, [pizza(Pizza,[]), quantity(Quantity,[integer])]),
    manage_stock(Quantity, Pizza, List_Withdraw_Stock, List_Order_Stock, TotalCost),
    convert_to_json(List_Withdraw_Stock, LWS_JSON),
    convert_to_json(List_Order_Stock, LOS_JSON),
    reply_json(json{list_withdraw_stock: LWS_JSON, list_order_stock: LOS_JSON, total_cost: TotalCost}). 

handle_oven_number(Request):-
    http_parameters(Request, [oven_number(NewOvenNumber,[integer])]),
    update_oven_number(NewOvenNumber),
    reply_json(json{new_oven_number: NewOvenNumber}).

handle_schedule_pizzas(_):-
    schedule_pizzas(BestSequence),
    convert_to_json(BestSequence, BestSequence_JSON),
    reply_json(BestSequence_JSON).

convert_to_json_ovens([], []).
convert_to_json_ovens([_{time_free: TFree, oven_id: OvenID}|Rest], [(TFree, OvenID)|ConvertedRest]) :-
    convert_to_json_ovens(Rest, ConvertedRest).

handle_schedule_pending_pizzas(Request):-
    http_read_json_dict(Request, Dict),
    convert_to_json_ovens(Dict.oven_list, UpdatedOvenList),
    PendingOrders = Dict.pending_orders,
    schedule_pending_pizzas(BestSequence, UpdatedOvenList, PendingOrders),
    convert_to_json(BestSequence, BestSequence_JSON),
    reply_json(BestSequence_JSON).